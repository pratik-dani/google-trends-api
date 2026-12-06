"""Google Trends API: interest (/v1/google-trends/interest).

    pip install requests
    API_KEY=sk_live_... python interest.py
"""
import json
import os

import requests

params = {
    "q": "tesla",
    "geo": "US",
    "time_range": "1y",
}

response = requests.get(
    "https://api.perceptlayer.com/v1/google-trends/interest",
    params=params,
    headers={"X-API-Key": os.environ["API_KEY"]},
    timeout=60,
)
if not response.ok:
    raise SystemExit(response.json()["error"]["message"])

print("credits used:", response.headers["X-Credits-Used"])
print(json.dumps(response.json(), indent=2)[:4000])
