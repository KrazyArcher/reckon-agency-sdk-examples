#!/usr/bin/env bash
# Reckon All-in-One Suite (krazyarcher/reckon-all-in-one-suite) - cURL example (synchronous run, returns dataset items).
# Run: APIFY_TOKEN=... bash all_in_one_suite.sh
# The synchronous endpoint waits up to 300 seconds; use the async run API for larger batches.
set -euo pipefail
: "${APIFY_TOKEN:?Set APIFY_TOKEN to your Apify API token}"

curl -sS -X POST \
  "https://api.apify.com/v2/acts/krazyarcher~reckon-all-in-one-suite/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
  "urls": [
    "https://example-plumbing.com"
  ],
  "brandName": "Your Agency Name",
  "businessType": "Plumber",
  "maxPagesPerSite": 5,
  "onlyQualified": false,
  "generateReports": true,
  "generateGeoKit": true
}'
