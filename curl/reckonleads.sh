#!/usr/bin/env bash
# ReckonLeads (krazyarcher/maps-broken-leads) - cURL example (synchronous run, returns dataset items).
# Run: APIFY_TOKEN=... bash reckonleads.sh
# The synchronous endpoint waits up to 300 seconds; use the async run API for larger batches.
set -euo pipefail
: "${APIFY_TOKEN:?Set APIFY_TOKEN to your Apify API token}"

curl -sS -X POST \
  "https://api.apify.com/v2/acts/krazyarcher~maps-broken-leads/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
  "leads": [
    {
      "title": "Example Plumbing Co",
      "website": "",
      "phone": "",
      "city": "Austin",
      "state": "TX",
      "categoryName": "Plumber"
    },
    {
      "title": "Example Fence Co",
      "website": "https://www.facebook.com/example-fence",
      "phone": "",
      "city": "Dallas",
      "state": "TX",
      "categoryName": "Fence contractor"
    }
  ],
  "onlyQualified": true,
  "maxItems": 100
}'
