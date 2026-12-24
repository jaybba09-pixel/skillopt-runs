import os, sys
os.environ.setdefault("AZURE_OPENAI_AUTH_MODE", "openai_compatible")
os.environ.setdefault("AZURE_OPENAI_ENDPOINT", "http://127.0.0.1:18910/v1")
os.environ.setdefault("AZURE_OPENAI_API_KEY", "route-proxy-local")
from skillopt_sleep.backend import build_backend
from skillopt_sleep.tasks_file import load_tasks_file
from skillopt_sleep.replay import replay_one

tasks, meta = load_tasks_file("akee-bridge/tasks-superpowers.json")
task = [t for t in tasks if t.id == "parallel-research-shared"][0]
skill = open("akee-bridge/superpowers-using-superpowers.SKILL.md", encoding="utf-8").read()
be = build_backend(backend="azure_openai", optimizer_model="moonshotai/kimi-k3.1-pro",
                   target_model="auto:smartest", azure_endpoint="http://127.0.0.1:18910/v1")
N = 10
results = []
for i in range(N):
    r = replay_one(be, task, skill, "", sample_id=1000 + i)
    results.append((r.hard, r.soft))
    print(f"sample {i+1}: hard={r.hard} soft={r.soft:.2f}", flush=True)
passes = sum(1 for h, s in results if h == 1.0)
print(f"RESULT: {passes}/{N} hard pass; soft scores={[round(s,2) for h,s in results]}")
