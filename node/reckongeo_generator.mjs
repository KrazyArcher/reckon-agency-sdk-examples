// ReckonGEO Generator (krazyarcher/reckongeo-generator) - Node.js example.
// Setup: npm install apify-client
// Run:   APIFY_TOKEN=... node reckongeo_generator.mjs   (PowerShell: $env:APIFY_TOKEN="...")
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const input = {
  "urls": [
    "https://example-hvac.com"
  ],
  "businessType": "HVACBusiness",
  "maxPagesPerSite": 6
};

const run = await client.actor('krazyarcher/reckongeo-generator').call(input);
const { items } = await client.dataset(run.defaultDatasetId).listItems();

console.log(`${items.length} result(s)`);
console.log(JSON.stringify(items.slice(0, 1), null, 2));
