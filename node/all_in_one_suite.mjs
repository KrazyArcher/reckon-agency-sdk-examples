// Reckon All-in-One Suite (krazyarcher/reckon-all-in-one-suite) - Node.js example.
// Setup: npm install apify-client
// Run:   APIFY_TOKEN=... node all_in_one_suite.mjs   (PowerShell: $env:APIFY_TOKEN="...")
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const input = {
  "urls": [
    "https://example-plumbing.com"
  ],
  "brandName": "Your Agency Name",
  "businessType": "Plumber",
  "maxPagesPerSite": 5,
  "onlyQualified": false,
  "generateReports": true,
  "generateGeoKit": true
};

const run = await client.actor('krazyarcher/reckon-all-in-one-suite').call(input);
const { items } = await client.dataset(run.defaultDatasetId).listItems();

console.log(`${items.length} result(s)`);
console.log(JSON.stringify(items.slice(0, 1), null, 2));
