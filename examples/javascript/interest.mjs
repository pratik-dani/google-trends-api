// Google Trends API: interest (/v1/google-trends/interest).
// Node.js 18+:  API_KEY=sk_live_... node interest.mjs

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
