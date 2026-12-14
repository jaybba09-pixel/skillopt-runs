import sqlite3
from openai import OpenAI
con = sqlite3.connect('/home/hatch/workspace/freellmapi/server/data/freeapi.db')
key = con.execute("SELECT value FROM settings WHERE key='unified_api_key'").fetchone()[0]
client = OpenAI(base_url='http://127.0.0.1:3001/v1', api_key=key, timeout=60)
for m in ["deepseek-v4.1-flashfree", "auto"]:
    try:
        r = client.chat.completions.create(model=m, messages=[{"role": "user", "content": "What is 2+3? Answer with just the number."}], max_tokens=20)
        print(f"PASS {m}: {r.choices[0].message.content!r}", flush=True)
    except Exception as e:
        print(f"FAIL {m}: {type(e).__name__} {str(e)[:150]}", flush=True)
