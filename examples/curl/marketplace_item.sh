#!/usr/bin/env bash
# Facebook Marketplace Item API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./marketplace_item.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/facebook/marketplace/item" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.facebook.com/marketplace/item/2883532478713072/
