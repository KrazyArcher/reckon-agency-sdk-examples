# Reckon Agency SDK Examples

Copy-paste **Python, Node.js, and cURL** examples for our Pay-Per-Event Apify Actors that agencies use to qualify local business leads, audit websites with white-label PDF reports, and generate AI-search (`llms.txt` + JSON-LD GEO/AEO) deliverables.

This repository contains **only public API usage examples**. No Actor source code, secrets, or private data are included.

## Keep Actors (Recommended)

| Actor | What It Does | Target Rate (Pay-Per-Event) | Python | Node.js | cURL |
|---|---|---|---|---|---|
| **[Local Business Lead Audit, SEO & GEO Pipeline Suite](https://apify.com/krazyarcher/reckon-all-in-one-suite)** (`krazyarcher/reckon-all-in-one-suite`) | Lead qualification + technical SEO/SSL audit + white-label PDF report + `llms.txt`/JSON-LD GEO fix kit in 1 run | `$0.012`/site (~416 sites on $5 free credit) | [py](python/all_in_one_suite.py) | [mjs](node/all_in_one_suite.mjs) | [sh](curl/all_in_one_suite.sh) |
| **[Technical SEO & Website Audit Scraper (ReckonSEO)](https://apify.com/krazyarcher/reckonseo-auditor)** (`krazyarcher/reckonseo-auditor`) | Fast technical SEO, SSL, speed, mobile/form leak & AI-crawler audit with white-label HTML/PDF client reports | `$0.005`/site (~1,000 sites on $5 free credit) | [py](python/reckonseo_auditor.py) | [mjs](node/reckonseo_auditor.mjs) | [sh](curl/reckonseo_auditor.sh) |
| **[llms.txt & JSON-LD Schema Generator (ReckonGEO)](https://apify.com/krazyarcher/reckongeo-generator)** (`krazyarcher/reckongeo-generator`) | Auto-generates `llms.txt`, `LocalBusiness` + `FAQPage` JSON-LD schema & AI-crawler `robots.txt` patches | `$0.008`/site (~625 sites on $5 free credit) | [py](python/reckongeo_generator.py) | [mjs](node/reckongeo_generator.mjs) | [sh](curl/reckongeo_generator.sh) |

*(Legacy standalone filter example also archived in `python/reckonleads.py`, `node/reckonleads.mjs`, `curl/reckonleads.sh`; new projects should use `krazyarcher/reckon-all-in-one-suite`.)*

## Live Workflow & Free Tools

- **Official n8n Workflow Template (#24744 — powered by All-in-One Suite):** https://n8n.io/workflows/24744
- **Free Interactive Agency ROI Calculator & White-Label Report Preview:** https://reckon-landing-page.krazyarcher.workers.dev
- **2-Minute Walkthrough Video (Reckon Automata):** https://youtu.be/xl-2R7_A9b4

## Quick Start

1. Create a free Apify account ($5/month free platform credit included) and copy your API token from **Settings > Integrations**.
2. Export it (never commit tokens): `export APIFY_TOKEN=...` (PowerShell: `$env:APIFY_TOKEN="..."`).
3. Run any example:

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

Swap the demo URL in each script with any public website you want to audit (or test immediately against `https://reckon-landing-page.krazyarcher.workers.dev`).

## Notes

- Billing uses Apify **Pay-Per-Event** pricing; check each Actor's **Pricing** tab for live `FREE` / `BRONZE` / `SILVER` / `GOLD` tier rates.
- `llms.txt` and JSON-LD remove technical blockers for AI search crawlers (`GPTBot`, `ClaudeBot`, `PerplexityBot`) but cannot guarantee citations.
- Actors never auto-send emails; they return structured JSON you can route into reviewable drafts in n8n, Make.com, or Clay.

## License

MIT (examples only). See [LICENSE](LICENSE).
