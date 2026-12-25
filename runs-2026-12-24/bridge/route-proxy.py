#!/usr/bin/env python3
"""Model-routing proxy for SkillOpt-Sleep mixed backend (Akee, 2026-12-07).

Sleep's azure_openai compat backend uses ONE endpoint + ONE key for both
roles. This proxy gives it one endpoint and routes by model name:
  - model startswith "auto:"  -> FreeLLMAPI (student, e.g. auto:smartest)
  - model startswith "gemini-" -> gemini-web2api 127.0.0.1:8081 (optimizer,
    Gemini Neon via Pro cookie; key in ROUTE_PROXY_GEMINI_KEY)
  - anything else             -> NVIDIA NIM (optimizer, Kimi K3.1 Pro)

Optimizer calls round-robin across all NVIDIA keys supplied in
ROUTE_PROXY_NVIDIA_KEYS (comma-separated surrogates; falls back to the
single ROUTE_PROXY_NVIDIA_KEY). On a 429/503 from one key, the call is
retried once per remaining key in rotation order before giving up.

Keys arrive via environment only, never written to disk or logs. Logs
carry route/model/key-index/status only. Binds 127.0.0.1 only.
"""
import hashlib
import itertools
import json
import os
import sys
import threading
import time
import urllib.request
import urllib.error
from datetime import datetime, timezone, timedelta
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

NVIDIA_URL = "https://integrate.api.nvidia.com/v1/chat/completions"
FREELLM_URL = "http://127.0.0.1:3001/v1/chat/completions"
OPENROUTER_URL = "https://openrouter.ai/api/v1/chat/completions"
OPENCODE_URL = "https://opencode.ai/zen/v1/chat/completions"
GEMINI_URL = "http://127.0.0.1:8081/v1/chat/completions"
student-provider_URL = "https://api.student-provider.bond/v1/chat/completions"  # free/* student (Spark 1.3), key ROUTE_PROXY_student-provider_KEY surrogate
PORT = int(os.environ.get("ROUTE_PROXY_PORT","18910"))
CACHE_FILE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "answer-cache.jsonl")
_cache_lock = threading.Lock()
def _cache_key(raw):
    return hashlib.sha256(raw).hexdigest()
def _cache_get(raw):
    if os.environ.get("ROUTE_PROXY_CACHE") != "1": return None
    k=_cache_key(raw)
    try:
        for line in open(CACHE_FILE, encoding="utf-8"):
            d=json.loads(line)
            if d.get("k")==k: return d["body"].encode()
    except Exception: pass
    return None
def _cache_put(raw, body):
    if os.environ.get("ROUTE_PROXY_CACHE") != "1": return
    with _cache_lock:
        with open(CACHE_FILE,"a",encoding="utf-8") as f:
            f.write(json.dumps({"k":_cache_key(raw),"body":body.decode(errors="replace")})+"\n")
IST = timezone(timedelta(hours=5, minutes=30))
# Own usage tracker (Akee, 2026-12-08): NVIDIA gives no usage data, so the
# proxy records every attempt itself, OpenRouter-style. Key INDEX only,
# never key material.
USAGE_LOG = os.path.join(os.path.dirname(os.path.abspath(__file__)), "nvidia-usage.jsonl")
_usage_lock = threading.Lock()


def _log_usage(route, key_index, model, status, latency_ms, body):
    usage = {}
    try:
        usage = json.loads(body).get("usage") or {}
    except Exception:
        pass
    row = {
        "ts_ist": datetime.now(IST).isoformat(timespec="seconds"),
        "route": route,
        "key_index": key_index,
        "model": model,
        "status": status,
        "latency_ms": round(latency_ms),
        "prompt_tokens": usage.get("prompt_tokens"),
        "completion_tokens": usage.get("completion_tokens"),
        "total_tokens": usage.get("total_tokens"),
    }
    with _usage_lock:
        with open(USAGE_LOG, "a", encoding="utf-8") as f:
            f.write(json.dumps(row) + "\n")


def _nvidia_keys():
    multi = os.environ.get("ROUTE_PROXY_NVIDIA_KEYS", "")
    keys = [k.strip() for k in multi.split(",") if k.strip()]
    if not keys:
        single = os.environ.get("ROUTE_PROXY_NVIDIA_KEY", "")
        keys = [single] if single else []
    return keys


NVIDIA_KEYS = _nvidia_keys()
OPENROUTER_KEYS = [k.strip() for k in os.environ.get("ROUTE_PROXY_OPENROUTER_KEYS", "").split(",") if k.strip()]
_counter = itertools.count()
_or_counter = itertools.count()
_lock = threading.Lock()


def _next_key_index():
    with _lock:
        return next(_counter) % max(len(NVIDIA_KEYS), 1)


def _call(url, key, raw):
    if not key.isascii():
        print("[route-proxy] key error: non-ASCII characters in key (paste corruption?)", flush=True)
        body = json.dumps({"error": {"message": "proxy key error: key contains non-ASCII characters — re-enter the key cleanly, no extra formatting",
                                      "type": "proxy_error"}}).encode()
        return 502, body
    req = urllib.request.Request(
        url, data=raw, method="POST",
        headers={"Content-Type": "application/json",
                 "Authorization": f"Bearer {key}"},
    )
    try:
        with urllib.request.urlopen(req, timeout=300) as resp:
            return resp.status, resp.read()
    except urllib.error.HTTPError as e:
        return e.code, e.read()
    except Exception as e:
        body = json.dumps({"error": {"message": f"proxy upstream error: {e}",
                                      "type": "proxy_error"}}).encode()
        return 502, body


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass

    def _send(self, status, body, ctype="application/json"):
        self.send_response(status)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):
        if self.path.rstrip("/").endswith("/models"):
            body = json.dumps({"object": "list", "data": [
                {"id": "moonshotai/kimi-k3.1-pro", "object": "model"},
                {"id": "gemini-3.1-pro@think=0", "object": "model"},
                {"id": "auto:smartest", "object": "model"},
            ]}).encode()
            self._send(200, body)
        else:
            self._send(404, b'{"error":"not found"}')

    def do_POST(self):
        if not self.path.rstrip("/").endswith("/chat/completions"):
            self._send(404, b'{"error":"not found"}')
            return
        length = int(self.headers.get("Content-Length") or 0)
        raw = self.rfile.read(length)
        cached = _cache_get(raw)
        if cached is not None:
            print("[route-proxy] cache hit", flush=True)
            self._send(200, cached); return
        try:
            model = json.loads(raw).get("model", "")
        except Exception:
            model = ""
        if model.startswith("meta/"):
            # Student: Ember via OpenRouter, round-robin keys, fail over on 429.
            with _lock:
                start = next(_or_counter) % max(len(OPENROUTER_KEYS), 1)
            status, body = 502, b'{"error":"no openrouter keys"}'
            for attempt in range(len(OPENROUTER_KEYS)):
                idx = (start + attempt) % len(OPENROUTER_KEYS)
                t0 = time.time()
                status, body = _call(OPENROUTER_URL, OPENROUTER_KEYS[idx], raw)
                _log_usage("openrouter-student", idx, model, status,
                           (time.time() - t0) * 1000, body)
                print(f"[route-proxy] openrouter-student model={model} key={idx} status={status}", flush=True)
                if status != 429:
                    break
            if status == 429 and os.environ.get("ROUTE_PROXY_OPENCODE_KEY"):
                # 5th failover: OpenCode Zen Ember free (user decision 2026-12-09).
                oc = json.loads(raw); oc["model"] = "muse-ember-1.1-free"
                t0 = time.time()
                status, body = _call(OPENCODE_URL, os.environ["ROUTE_PROXY_OPENCODE_KEY"], json.dumps(oc).encode())
                _log_usage("opencode-student", 0, model, status, (time.time() - t0) * 1000, body)
                print(f"[route-proxy] opencode-student model={model} status={status}", flush=True)
            if status == 200: _cache_put(raw, body)
            self._send(status, body)
            return
        if model.startswith("free/"):
            # Student: student-provider free models (free/muse-spark-1.3), surrogate key
            # swapped at egress for api.student-provider.bond only. No failover.
            key = os.environ.get("ROUTE_PROXY_student-provider_KEY", "")
            t0 = time.time()
            status, body = _call(student-provider_URL, key, raw)
            _log_usage("student-provider-student", None, model, status,
                       (time.time() - t0) * 1000, body)
            print(f"[route-proxy] student-provider-student model={model} status={status}", flush=True)
            if status == 200: _cache_put(raw, body)
            self._send(status, body)
            return
        if model.startswith("auto:"):
            key = os.environ.get("ROUTE_PROXY_FREELLM_KEY", "")
            t0 = time.time()
            status, body = _call(FREELLM_URL, key, raw)
            _log_usage("freellmapi-student", None, model, status,
                       (time.time() - t0) * 1000, body)
            print(f"[route-proxy] freellmapi-student model={model} status={status}", flush=True)
            if status == 200: _cache_put(raw, body)
            self._send(status, body)
            return
        if model.startswith("gemini-"):
            # Optimizer: Gemini Neon via local gemini-web2api (Pro cookie).
            # No failover — single account; a silent Flash fallback upstream
            # is the known risk, probed before each cycle, not handled here.
            key = os.environ.get("ROUTE_PROXY_GEMINI_KEY", "")
            t0 = time.time()
            status, body = _call(GEMINI_URL, key, raw)
            _log_usage("gemini-optimizer", None, model, status,
                       (time.time() - t0) * 1000, body)
            print(f"[route-proxy] gemini-optimizer model={model} status={status}", flush=True)
            if status == 200: _cache_put(raw, body)
            self._send(status, body)
            return
        # Optimizer: round-robin across NVIDIA keys, fail over on 429/503.
        start = _next_key_index()
        status, body = 502, b'{"error":"no nvidia keys"}'
        for attempt in range(len(NVIDIA_KEYS)):
            idx = (start + attempt) % len(NVIDIA_KEYS)
            t0 = time.time()
            status, body = _call(NVIDIA_URL, NVIDIA_KEYS[idx], raw)
            _log_usage("nvidia-optimizer", idx, model, status,
                       (time.time() - t0) * 1000, body)
            print(f"[route-proxy] nvidia-optimizer model={model} key={idx} status={status}", flush=True)
            if status not in (429, 503):
                break
        if status == 200: _cache_put(raw, body)
        self._send(status, body)


if __name__ == "__main__":
    # FREELLM_KEY is only needed for auto:* routing (line ~180); it must not
    # block startup for meta:* (OpenRouter) / optimizer (NVIDIA) runs, which
    # never touch FreeLLMAPI. Fixed 2026-12-14: the gate killed the proxy on
    # GitHub Actions (no FreeLLMAPI there) and the runner scored 0.000
    # against a dead proxy for 25 min.
    if not NVIDIA_KEYS and not os.environ.get("ROUTE_PROXY_GEMINI_KEY"):
        sys.exit("route-proxy: missing key env vars")
    print(f"[route-proxy] starting with {len(NVIDIA_KEYS)} nvidia key(s), round-robin"
          f"{', gemini route on' if os.environ.get('ROUTE_PROXY_GEMINI_KEY') else ''}", flush=True)
    ThreadingHTTPServer(("127.0.0.1", PORT), Handler).serve_forever()
