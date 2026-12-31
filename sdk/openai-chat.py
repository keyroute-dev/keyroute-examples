import os
from openai import OpenAI

# Include /v1 for OpenAI-compatible clients.
client = OpenAI(
    base_url=os.environ.get("OPENAI_BASE_URL", "https://api.keyroute.dev/v1"),
    api_key=os.environ["KEYROUTE_API_KEY"],
)

resp = client.chat.completions.create(
    model="deepseek-v4.1-flash-1214",
    messages=[{"role": "user", "content": "Reply OK"}],
)

print(resp.choices[0].message.content)
print("usage:", resp.usage)
