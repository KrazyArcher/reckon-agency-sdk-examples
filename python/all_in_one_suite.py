"""Reckon All-in-One Suite (krazyarcher/reckon-all-in-one-suite) - Python example.

Setup:  pip install apify-client
Run:    APIFY_TOKEN=... python all_in_one_suite.py   (PowerShell: $env:APIFY_TOKEN="...")
"""
import json
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run_input = {   'urls': ['https://example-plumbing.com'],
    'brandName': 'Your Agency Name',
    'businessType': 'Plumber',
    'maxPagesPerSite': 5,
    'onlyQualified': False,
    'generateReports': True,
    'generateGeoKit': True}

run = client.actor("krazyarcher/reckon-all-in-one-suite").call(run_input=run_input)

items = list(client.dataset(run["defaultDatasetId"]).iterate_items())
print(f"{len(items)} result(s)")
print(json.dumps(items[:1], indent=2, ensure_ascii=False))
