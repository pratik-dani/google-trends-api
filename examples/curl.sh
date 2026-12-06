#!/usr/bin/env bash
# Every Google Trends endpoint with example parameters. Each successful call costs 1 credit.
# Travel dates were set when this file was generated: move them forward if they have passed.
#
#   export API_KEY=sk_live_...
#   bash examples/curl.sh

set -euo pipefail

# Autocomplete
curl -s "https://api.perceptlayer.com/v1/google-trends/autocomplete?q=tesla" -H "X-API-Key: $API_KEY"

# Interest
curl -s "https://api.perceptlayer.com/v1/google-trends/interest?q=tesla&geo=US&time_range=1y" -H "X-API-Key: $API_KEY"

# Interest By Region
curl -s "https://api.perceptlayer.com/v1/google-trends/interest-by-region?q=coffee&geo=US&date=today+12-m" -H "X-API-Key: $API_KEY"

# Related
curl -s "https://api.perceptlayer.com/v1/google-trends/related?q=tesla&geo=US" -H "X-API-Key: $API_KEY"

# Trending Now
curl -s "https://api.perceptlayer.com/v1/google-trends/trending-now?geo=US&hl=en&hours=24&num_news=3" -H "X-API-Key: $API_KEY"
