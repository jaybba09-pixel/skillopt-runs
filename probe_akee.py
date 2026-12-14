import os, sys
from openai import OpenAI
base = os.environ["OPENAI_COMPATIBLE_BASE_URL"]
key = os.environ["OPENAI_COMPATIBLE_API_KEY"]
models = ["free/gemini-4-hydrogen", "free/qwen-3.8-max", "free/glm-5.3", "free/deepseek-v4-pro-0813", "free/gpt-6-luna", "free/muse-spark-1.3"]
client = OpenAI(base_url=base, api_key=key, timeout=60)
for m in models:
    try:
        r = client.chat.completions.create(model=m, messages=[{"role": "user", "content": "What is 2+3? Answer with just the number."}], max_tokens=20)
        print(f"PASS {m}: {r.choices[0].message.content!r}", flush=True)
    except Exception as e:
        print(f"FAIL {m}: {type(e).__name__} {str(e)[:120]}", flush=True)
