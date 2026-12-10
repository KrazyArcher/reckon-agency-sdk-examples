// ReckonSEO Auditor (krazyarcher/reckonseo-auditor) - Node.js example.
// Setup: npm install apify-client
// Run:   APIFY_TOKEN=... node reckonseo_auditor.mjs   (PowerShell: $env:APIFY_TOKEN="...")
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const input = {
  "urls": [
    "https://example-roofing.com"
  ],
  "brandName": "Your Agency Name",
  "maxPagesPerSite": 5,
  "generateReports": true
};

const run = await client.actor('krazyarcher/reckonseo-auditor').call(input);
const { items } = await client.dataset(run.defaultDatasetId).listItems();

console.log(`${items.length} result(s)`);
console.log(JSON.stringify(items.slice(0, 1), null, 2));
