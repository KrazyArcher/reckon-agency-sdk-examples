#!/usr/bin/env bash
# ReckonGEO Generator (krazyarcher/reckongeo-generator) - cURL example (synchronous run, returns dataset items).
# Run: APIFY_TOKEN=... bash reckongeo_generator.sh
# The synchronous endpoint waits up to 300 seconds; use the async run API for larger batches.
set -euo pipefail
: "${APIFY_TOKEN:?Set APIFY_TOKEN to your Apify API token}"

curl -sS -X POST \
  "https://api.apify.com/v2/acts/krazyarcher~reckongeo-generator/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
  "urls": [
    "https://example-hvac.com"
  ],
  "businessType": "HVACBusiness",
  "maxPagesPerSite": 6
}'
