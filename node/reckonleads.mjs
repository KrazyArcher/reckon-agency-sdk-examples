// ReckonLeads (krazyarcher/maps-broken-leads) - Node.js example.
// Setup: npm install apify-client
// Run:   APIFY_TOKEN=... node reckonleads.mjs   (PowerShell: $env:APIFY_TOKEN="...")
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const input = {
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
};

const run = await client.actor('krazyarcher/maps-broken-leads').call(input);
const { items } = await client.dataset(run.defaultDatasetId).listItems();

console.log(`${items.length} result(s)`);
console.log(JSON.stringify(items.slice(0, 1), null, 2));
