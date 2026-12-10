"""ReckonSEO Auditor (krazyarcher/reckonseo-auditor) - Python example.

Setup:  pip install apify-client
Run:    APIFY_TOKEN=... python reckonseo_auditor.py   (PowerShell: $env:APIFY_TOKEN="...")
"""
import json
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run_input = {   'urls': ['https://example-roofing.com'],
    'brandName': 'Your Agency Name',
    'maxPagesPerSite': 5,
    'generateReports': True}

run = client.actor("krazyarcher/reckonseo-auditor").call(run_input=run_input)

items = list(client.dataset(run["defaultDatasetId"]).iterate_items())
print(f"{len(items)} result(s)")
print(json.dumps(items[:1], indent=2, ensure_ascii=False))
