"""ReckonLeads (krazyarcher/maps-broken-leads) - Python example.

Setup:  pip install apify-client
Run:    APIFY_TOKEN=... python reckonleads.py   (PowerShell: $env:APIFY_TOKEN="...")
"""
import json
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run_input = {   'leads': [   {   'title': 'Example Plumbing Co',
                     'website': '',
                     'phone': '',
                     'city': 'Austin',
                     'state': 'TX',
                     'categoryName': 'Plumber'},
                 {   'title': 'Example Fence Co',
                     'website': 'https://www.facebook.com/example-fence',
                     'phone': '',
                     'city': 'Dallas',
                     'state': 'TX',
                     'categoryName': 'Fence contractor'}],
    'onlyQualified': True,
    'maxItems': 100}

run = client.actor("krazyarcher/maps-broken-leads").call(run_input=run_input)

items = list(client.dataset(run["defaultDatasetId"]).iterate_items())
print(f"{len(items)} result(s)")
print(json.dumps(items[:1], indent=2, ensure_ascii=False))
