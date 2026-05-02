# SEO Checklist (used by SEO Sentinel agent every 06:00 PT)

> The SEO Sentinel hits these checks against `{{seo_targets.snapshot_urls}}` from the business profile and writes `seo-daily/<business>/YYYY-MM-DD.md`.

## Daily checks (full run)

### 1. Crawlability
- [ ] `robots.txt` reachable, no `Disallow: /` blocking core paths
- [ ] `sitemap.xml` exists and lists all snapshot URLs
- [ ] All snapshot URLs return 200 (not 301/404)
- [ ] No `<meta name="robots" content="noindex">` on indexable pages
- [ ] No CSP regression blocking embedded forms/JS (e.g., Web3Forms, hCaptcha, Stripe)

### 2. Schema.org
- [ ] `Organization` schema present on `/`
- [ ] Industry-specific schema present (e.g., `MovingCompany`, `LocalBusiness`, `MedicalBusiness`)
- [ ] `WebSite` `@graph` with `SearchAction` on `/`
- [ ] `BreadcrumbList` on every non-root URL
- [ ] No JSON-LD parse errors

### 3. Meta + OG
- [ ] Title tag 50-60 chars on every snapshot URL
- [ ] Meta description 140-160 chars, contains primary keyword + geo
- [ ] OG image present, dimensions 1200×630
- [ ] Twitter card present
- [ ] Canonical URL points to itself, no chains

### 4. Performance
- [ ] LCP < 2.5s (mobile)
- [ ] CLS < 0.1
- [ ] TBT < 200ms
- [ ] No render-blocking resources > 1s
- [ ] Image dimensions explicit in HTML (no layout shift)

### 5. Content quality
- [ ] H1 present, contains primary keyword
- [ ] Internal links to /quote, /tools/calculator, /about (or business-equivalents)
- [ ] No "lorem ipsum", placeholder, or "TODO" content
- [ ] No broken outbound links (HTTP 404 on `<a href>`)

### 6. Local SEO (if business has geography)
- [ ] NAP (Name, Address, Phone) consistent across `/`, `/about`, `/contact`
- [ ] Service-area pages exist for each city in `geography.service_area`
- [ ] Google Business Profile linked from website footer

### 7. AI / GEO optimization (2026 ranking factors)
- [ ] `llms.txt` present in domain root
- [ ] Anchor data point (e.g., "$485 = real bill last week...") appears at least once on `/`
- [ ] FAQ schema with 5+ Q&A on the calculator/quote page
- [ ] Author/business attribution on blog posts

### 8. Drift compare vs yesterday
- [ ] Pull yesterday's score per URL from `seo-daily/<business>/YYYY-MM-DD-1.md`
- [ ] Today's score per URL
- [ ] Δ score per URL — if any URL drops > `seo_targets.drift_alert_threshold_score` points, write `URGENT-SEO-ALERTS-<business>.md`

## Output format

`seo-daily/<business>/YYYY-MM-DD.md`:

```markdown
# SEO Snapshot — <Business> — YYYY-MM-DD

**Aggregate score:** <0-100>/100  (Δ <+/-N> vs yesterday)

## Per-URL scores
| URL | Score | Δ | Issues |
|---|---|---|---|
| / | 78 | +0 | none |
| /quote | 32 | -28 | 🔴 CSP blocks Web3Forms |
| /tools/calculator | 81 | +1 | none |

## Critical issues
- 🔴 /quote: CSP regression introduced commit 128599f (2026-04-30 13:42 PT). Form submissions silently fail.

## Recommended fixes (ranked by impact)
1. Ship `seo-fixes/vercel.json` to restore CSP allow-list (P0 — blocks conversions)
2. ...

## Notes
- llms.txt present ✓
- Anchor data point on / ✓
- All schema valid ✓
```

## When to escalate

| Issue | Severity | Action |
|---|---|---|
| Aggregate Δ < -5 | 🔴 critical | Write URGENT-SEO-ALERTS-<business>.md, mention in next strategist brief |
| Conversion-path URL Δ < -10 | 🔴 critical | URGENT + recommend rollback commit |
| robots.txt blocks indexing | 🔴 critical | URGENT immediately |
| Schema parse error | 🟡 warning | Note in daily, fix within 7 days |
| LCP > 4s | 🟡 warning | Note, recommend image audit |
| Single broken outbound link | 🟢 info | Note only |
