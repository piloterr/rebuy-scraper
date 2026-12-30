#!/usr/bin/env bash
# Rebuy Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/rebuy/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.rebuy.de/i,15184338/handy/apple-iphone-15-128gb-schwarz
