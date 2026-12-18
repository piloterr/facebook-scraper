#!/usr/bin/env bash
# Facebook Marketplace Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./marketplace_search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/facebook/marketplace/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=velo
