---
name: demandra-01-seo-sentinel
description: Daily SEO audit, drift compare, regression alerting for any business. Runs at 06:00 PT.
allowed-tools: Bash, Read, Write, Edit, mcp__workspace__bash, mcp__workspace__web_fetch, WebSearch
schedule: "0 6 * * *"
timezone: America/Los_Angeles
---

# SEO Sentinel — `{{business_id}}`

> Daily SEO audit and drift detector. Runs every morning before any content gets created so the Strategist knows what URLs are healthy/broken.

## Inputs

- `examples/{{business_id}}/business-profile.json` (the business config)
- `examples/{{business_id}}/brand-lock.md`
- `seo-daily/{{business_id}}/YYYY-MM-DD-1.md` (yesterday's snapshot, if exists)
- `templates/seo-checklist.md` (what to check)

## Steps

### 1. Load business profile
Read `business-profile.json`. Extract:
- `seo_targets.snapshot_urls` (5-10 URLs to audit)
- `seo_targets.drift_alert_threshold_score` (default 5)
- `seo_targets.primary_keywords`
- `seo_targets.competitor_domains`

### 2. For each snapshot URL:

a) **Fetch the URL** via `mcp__workspace__web_fetch`
b) **Extract structured signals:**
   - HTTP status
   - `<title>` length + content
   - `<meta name="description">` length + content
   - JSON-LD blocks (parse, validate, list types)
   - H1 count + content
   - Canonical
   - OG tags
   - CSP / security headers
   - Inline `<script src>` and `<link href>` for render-blocking analysis
c) **Run the SEO checklist** from `templates/seo-checklist.md`
d) **Score 0-100** per the rubric
e) **Compare vs yesterday's score** for the same URL

### 3. Aggregate score

`aggregate = mean(per-URL scores)`. Compare vs yesterday's aggregate.

### 4. Critical issue detection

For each URL, flag if:
- HTTP status changed from 200 to anything else
- `noindex` newly appeared
- CSP newly blocks an embedded service (Web3Forms, Stripe, hCaptcha, etc.)
- Schema parse error newly appeared
- Δ score < `-{{drift_alert_threshold_score}}`

### 5. Write today's snapshot

`seo-daily/{{business_id}}/YYYY-MM-DD.md` per the format in `templates/seo-checklist.md`.

### 6. Escalate if needed

If any critical issue OR aggregate Δ < -5:
- Append to `URGENT-SEO-ALERTS-{{business_id}}.md` with date, exact issue, and recommended fix (with file path / commit reference if possible)
- Mention in the morning's strategist hand-off so the day's content can address it (e.g., "form is broken — push static-form fallback content today")

### 7. Return summary

Print a short report to stdout for the cron log:
```
SEO Sentinel — {{business_id}} — YYYY-MM-DD
Aggregate: 78/100 (Δ +1)
Critical issues: 0
Snapshot: seo-daily/{{business_id}}/YYYY-MM-DD.md
```

## Brand-lock check

This agent does NOT need to enforce the brand-lock; it only reads HTML, doesn't generate brand content. But it DOES verify:
- The brand thesis appears at least once on `/`
- The anchor data point appears at least once on `/`
- If either is missing → flag as "brand drift" warning (not urgent, but logged)

## Failure modes

| Issue | Action |
|---|---|
| URL times out (>30s) | Retry once; if still failing, mark as "unknown" in snapshot, don't fail the agent |
| Cloudflare challenge | Use User-Agent rotation, retry once, else mark as "blocked-by-cdn" |
| All URLs return 200 + score = 0 | Probable parser failure; write debug log, alert user |

## Why this exists

Without daily SEO drift detection, a single broken commit (CSP change, robots.txt edit, schema break) can kill conversions for weeks before anyone notices. The Sentinel catches it the morning after.
