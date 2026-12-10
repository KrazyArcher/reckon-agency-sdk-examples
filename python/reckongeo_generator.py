"""ReckonGEO Generator (krazyarcher/reckongeo-generator) - Python example.

Setup:  pip install apify-client
Run:    APIFY_TOKEN=... python reckongeo_generator.py   (PowerShell: $env:APIFY_TOKEN="...")
"""
import json
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run_input = {   'urls': ['https://example-hvac.com'],
    'businessType': 'HVACBusiness',
    'maxPagesPerSite': 6}

run = client.actor("krazyarcher/reckongeo-generator").call(run_input=run_input)

items = list(client.dataset(run["defaultDatasetId"]).iterate_items())
print(f"{len(items)} result(s)")
print(json.dumps(items[:1], indent=2, ensure_ascii=False))
