# Google Trends API

Google Trends API for interest over time, interest by region, related queries and trending searches as JSON. 1 credit per call.

This repo has runnable Python, JavaScript and cURL examples for every Google Trends endpoint, MCP setup for AI agents, and real responses recorded from the API in [`samples/`](samples). The API is [Perceptlayer](https://perceptlayer.com/apis/google-trends?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api): one key for 650+ websites and 3,500+ endpoints, structured JSON, and you pay only for calls that return data.

## Quick start

1. [Sign up](https://perceptlayer.com/signup?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api) with your email. New accounts get 100 free credits, no card.
2. Create a key in the [dashboard](https://perceptlayer.com/dashboard/keys?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api) and export it: `export API_KEY=sk_live_...`
3. Run an example:

```bash
curl -s "https://api.perceptlayer.com/v1/google-trends/interest?q=tesla&geo=US&time_range=1y" -H "X-API-Key: $API_KEY"
```

Response, shortened from [`samples/interest.json`](samples/interest.json):

```json
{
  "search_parameters": {
    "keyword": "tesla",
    "geo": "US",
    "time_range": "today+12-m",
    "hl": "en",
    "search_type": "web"
  },
  "timeline_data": [
    {
      "timestamp": 1760832000,
      "date": "Oct 19 – 25, 2025",
      "value": 40
    },
    {
      "timestamp": 1761436800,
      "date": "Oct 26 – Nov 1, 2025",
      "value": 39
    },
    {
      "timestamp": 1762041600,
      "date": "Nov 2 – 8, 2025",
      "value": 45
    }
  ],
  "interest_over_time": {
    "average": 49.13,
    "max_value": 100,
    "min_value": 39,
    "data_points": [
      {
        "timestamp": 1760832000,
        "date": "Oct 19 – 25, 2025",
        "value": 40
      },
      {
        "timestamp": 1761436800,
        "date": "Oct 26 – Nov 1, 2025",
        "value": 39
      },
  ...
```

## Endpoints

5 endpoints. Every successful call costs 1 credit.

| Endpoint | Request | Required parameters | Recorded response |
| --- | --- | --- | --- |
| [Autocomplete](https://docs.perceptlayer.com/api-reference/google-trends/autocomplete?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api) | `GET /v1/google-trends/autocomplete` | `q` | [sample](samples/autocomplete.json) |
| [Interest](https://docs.perceptlayer.com/api-reference/google-trends/interest?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api) | `GET /v1/google-trends/interest` | `q` | [sample](samples/interest.json) |
| [Interest By Region](https://docs.perceptlayer.com/api-reference/google-trends/interest-by-region?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api) | `GET /v1/google-trends/interest-by-region` | `q` | [sample](samples/interest-by-region.json) |
| [Related](https://docs.perceptlayer.com/api-reference/google-trends/related?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api) | `GET /v1/google-trends/related` | `q` | [sample](samples/related.json) |
| [Trending Now](https://docs.perceptlayer.com/api-reference/google-trends/trending-now?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api) | `GET /v1/google-trends/trending-now` | `geo` | [sample](samples/trending-now.json) |

Full parameter reference: [docs.perceptlayer.com](https://docs.perceptlayer.com/api-reference/google-trends/interest?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api). OpenAPI: [`https://perceptlayer.com/openapi.json`](https://perceptlayer.com/openapi.json).

## What you can get

The Google Trends API returns Google Trends data as JSON through 5 endpoints. Most take a query in `q` and a `geo`.

- **Interest over time:** `interest` with a `time_range` (1h, 4h, 1d, 7d, 30d, 90d, 1y, 5y and longer) and `search_type` (web, images, news, youtube or shopping). The recorded call for "tesla" in the US over a year returns `timeline_data` (each point with `date` and `value`) and `interest_over_time` with `average`, `max_value` and `min_value`.
- **By region:** `interest-by-region` with `region` (REGION or COUNTRY), `date`, `cat` and `gprop`.
- **Related:** `related` for queries related to `q`, with the same `time_range` and `search_type`.
- **Trending now:** `trending-now` by `geo`, with `hours` (4, 24, 48 or 168), `sort` (relevance, title, search_volume or recency), `category_id` and `only_active`.
- **Autocomplete:** `autocomplete` for a partial `q`.

## Examples

### Python

[`examples/python/interest.py`](examples/python/interest.py)

```python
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
```

### JavaScript (Node.js 18+)

[`examples/javascript/interest.mjs`](examples/javascript/interest.mjs)

```js
const url = new URL("https://api.perceptlayer.com/v1/google-trends/interest");
url.searchParams.set("q", "tesla");
url.searchParams.set("geo", "US");
url.searchParams.set("time_range", "1y");

const response = await fetch(url, {
  headers: { "X-API-Key": process.env.API_KEY },
  signal: AbortSignal.timeout(60_000),
});
const body = await response.json();
if (!response.ok) throw new Error(body.error.message);

console.log("credits used:", response.headers.get("X-Credits-Used"));
console.log(JSON.stringify(body, null, 2).slice(0, 4000));
```

### cURL

[`examples/curl.sh`](examples/curl.sh) calls every endpoint with example parameters.

## Use from AI agents (MCP)

Perceptlayer runs a remote MCP server at `https://api.perceptlayer.com/mcp`. An agent finds the Google Trends endpoints with `search_endpoints`, reads their parameters with `get_endpoint` and calls them with `call_endpoint`.

Claude Code:

```bash
claude mcp add --transport http perceptlayer https://api.perceptlayer.com/mcp --header "X-API-Key: $API_KEY"
```

Cursor: [`examples/mcp/cursor.json`](examples/mcp/cursor.json). VS Code: [`examples/mcp/vscode.json`](examples/mcp/vscode.json). Claude and ChatGPT connectors can sign in with OAuth instead of a key. Setup for other clients: [docs.perceptlayer.com/ai-agents](https://docs.perceptlayer.com/ai-agents?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api).

## Use cases

- Track demand for a product or topic week over week
- Compare interest in competing brands by region
- Find rising related searches for content planning
- Alert on what's trending now in a country

## Pricing

- 1 credit per successful call. Invalid parameters, empty results, rate limits and source outages cost nothing; the `X-Credits-Used` header reports each call's cost.
- 100 free credits on signup, no card.
- Prepaid packs, no subscription: from $15 for 10,000 credits ($1.50 per 1,000 calls) down to $0.60 per 1,000. Credits last 12 months. [Pricing](https://perceptlayer.com/pricing?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api).

## FAQ

#### Do I need Google access to use it?

No. You call this Google Trends API with your Perceptlayer key in the `X-API-Key` header, with no Google account or project to set up.

#### How much does the Google Trends API cost?

Each successful call costs one credit. New accounts get free credits to start, and credit packs bring the price down as you scale.

#### What format are responses in?

Every endpoint returns JSON, with no HTML parsing on your side.

## More website APIs

Same key, same JSON conventions: [AliExpress](https://github.com/pratik-dani/aliexpress-api) · [Amazon](https://github.com/pratik-dani/amazon-api) · [Zillow](https://github.com/pratik-dani/zillow-api) · [Google Maps](https://github.com/pratik-dani/google-maps-api) · [Google Flights](https://github.com/pratik-dani/google-flights-api) · [Booking.com](https://github.com/pratik-dani/booking-api) · [Airbnb](https://github.com/pratik-dani/airbnb-api) · [Indeed](https://github.com/pratik-dani/indeed-api) · [Walmart](https://github.com/pratik-dani/walmart-api) · [Trustpilot](https://github.com/pratik-dani/trustpilot-api) · [Google Finance](https://github.com/pratik-dani/google-finance-api) · [Trainline](https://github.com/pratik-dani/trainline-api). All 650+ websites and 3,500+ endpoints: [perceptlayer.com/apis](https://perceptlayer.com/apis?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api).

## License

The examples in this repo are MIT licensed. Calls go to the Perceptlayer API under its [terms](https://perceptlayer.com/legal/terms?utm_source=github&utm_medium=referral&utm_campaign=google-trends-api).
