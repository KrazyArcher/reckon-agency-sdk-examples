#!/usr/bin/env bash
# ReckonSEO Auditor (krazyarcher/reckonseo-auditor) - cURL example (synchronous run, returns dataset items).
# Run: APIFY_TOKEN=... bash reckonseo_auditor.sh
# The synchronous endpoint waits up to 300 seconds; use the async run API for larger batches.
set -euo pipefail
: "${APIFY_TOKEN:?Set APIFY_TOKEN to your Apify API token}"

curl -sS -X POST \
  "https://api.apify.com/v2/acts/krazyarcher~reckonseo-auditor/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
  "urls": [
    "https://example-roofing.com"
  ],
  "brandName": "Your Agency Name",
  "maxPagesPerSite": 5,
  "generateReports": true
}'
