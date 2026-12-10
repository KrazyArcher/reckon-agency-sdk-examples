# Reckon Agency SDK Examples

Copy-paste **Python, Node.js and cURL** examples for four pay-per-result Apify Actors that agencies use to qualify local business leads, audit websites and generate AI-search (GEO/AEO) files.

This repository contains **only public API usage examples**. No Actor source code, secrets or private data are included.

## Actors

| Actor | What it does | Python | Node.js | cURL |
|---|---|---|---|---|
| [Reckon All-in-One Suite](https://apify.com/krazyarcher/reckon-all-in-one-suite) (`krazyarcher/reckon-all-in-one-suite`) | Lead filter + white-label SEO audit + AI-search (GEO) fix kit in one Actor call | [py](python/all_in_one_suite.py) | [mjs](node/all_in_one_suite.mjs) | [sh](curl/all_in_one_suite.sh) |
| [ReckonSEO Auditor](https://apify.com/krazyarcher/reckonseo-auditor) (`krazyarcher/reckonseo-auditor`) | Broken-site, technical SEO and AI-search (GEO) lead auditor with white-label PDF reports | [py](python/reckonseo_auditor.py) | [mjs](node/reckonseo_auditor.mjs) | [sh](curl/reckonseo_auditor.sh) |
| [ReckonLeads](https://apify.com/krazyarcher/maps-broken-leads) (`krazyarcher/maps-broken-leads`) | Google Maps no-website, social-only and broken-site lead qualifier | [py](python/reckonleads.py) | [mjs](node/reckonleads.mjs) | [sh](curl/reckonleads.sh) |
| [ReckonGEO Generator](https://apify.com/krazyarcher/reckongeo-generator) (`krazyarcher/reckongeo-generator`) | Generate llms.txt, LocalBusiness + FAQPage JSON-LD and AI-crawler robots.txt patches | [py](python/reckongeo_generator.py) | [mjs](node/reckongeo_generator.mjs) | [sh](curl/reckongeo_generator.sh) |

## Quick start

1. Create an Apify account and copy your API token from **Settings > Integrations**.
2. Export it (never commit it): `export APIFY_TOKEN=...` (PowerShell: `$env:APIFY_TOKEN="..."`).
3. Run any example, for example:

```bash
pip install apify-client
python python/all_in_one_suite.py
```

```bash
npm install apify-client
node node/all_in_one_suite.mjs
```

```bash
bash curl/all_in_one_suite.sh
```

All examples use placeholder URLs such as `https://example-plumbing.com`. Replace them with real prospects you are allowed to audit.

## Typical pipeline

`ReckonLeads` (find businesses with no or broken websites) -> `ReckonSEO Auditor` (audit) -> `ReckonGEO Generator` (llms.txt, JSON-LD, robots.txt patch) - or run the **All-in-One Suite** for all three stages in one call.

## Watch the walkthrough

https://youtu.be/xl-2R7_A9b4 - building the full agency pipeline in n8n with LangChain AI agents (Reckon Automata).

## Notes

- Pricing is pay-per-result on Apify; check each Actor's Pricing tab for current rates.
- `llms.txt` and JSON-LD remove technical blockers for AI search but cannot guarantee citations.
- Actors never send emails; they return data you can route into your own workflows.

## License

MIT (examples only). See [LICENSE](LICENSE).
