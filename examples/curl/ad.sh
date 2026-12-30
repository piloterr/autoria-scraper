#!/usr/bin/env bash
# AUTO.RIA Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/autoria/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://auto.ria.com/uk/auto_skoda_octavia_40598356.html
