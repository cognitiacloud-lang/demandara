# Inlet Move — Live Demandra Reference Implementation

**Status:** ACTIVE since 2026-04-30
**Time zone:** America/Los_Angeles (Pacific)
**Daily cycle:** 06:00 → 07:00 → 08:00 → 09:00 → 10:00 → 20:00 PT
**Auto-publish channels:** YouTube Shorts, Facebook Page, Instagram Business
**Operator-folder channels:** TikTok

This is the reference implementation that proves Demandra works. Inlet Move Co. is a real Metro Vancouver moving company; its brand thesis is honesty in pricing.

## Key brand parameters

| | |
|---|---|
| Thesis | The mover that gives you the bill before the move |
| Anchor data point | $485 = real bill last week for 1bd Kits → Burnaby Heights |
| Pricing | $150/hr (2 movers + van) · $300 min · target overage <4.1% |
| Service area | 8 Metro Vancouver cities |
| Characters | Amelie + Theo (Higgsfield Soul 2.0) |
| Brand colors | #E76F51 rust + #FAFAF7 cream |
| Type | Fraunces serif + Plus Jakarta Sans |

## Where to look (live state)

- **Today's strategy:** `daily-content/inletmove/YYYY-MM-DD-strategy.md`
- **SEO snapshot:** `seo-daily/inletmove/YYYY-MM-DD.md`
- **Wins:** `URGENT-WIN-ALERTS-inletmove.md`
- **TikTok operator folder (today):** `daily-content/inletmove/tiktok/YYYY-MM-DD/`
- **Rolling insights:** `daily-content/inletmove/insights-rolling.md`

## Scheduled tasks

In Cowork's `/scheduled-tasks` UI, look for:
- `demandra-01-seo-sentinel` (06:00 PT)
- `demandra-02-content-strategist` (07:00 PT)
- `demandra-03-visual-producer` (08:00 PT)
- `demandra-04-video-producer` (09:00 PT)
- `demandra-05-publisher` (10:00 PT)
- `demandra-06-performance-analyst` (20:00 PT)

## First 24h results (2026-04-30)

9 posts published across YouTube + Facebook + Instagram (3 launch videos × 3 platforms):

| Platform | Posts |
|---|---|
| YouTube | vmRvBdgzFVo, il6XEwmYwoc, nnYkFg3d-vc |
| Facebook (page 1050245698180872) | 939546995376733, 764524353294172, 1675582753785564 |
| Instagram (@inletmove) | 18424363321122397, 17887018533477487, 18051104465753962 |

## Known issues being managed

- **/quote form CSP regression** (commit 128599f, 2026-04-30 13:42 PT) — Web3Forms + hCaptcha blocked by overly strict CSP. Fix queued in `seo-fixes/vercel.json`. Until shipped, Strategist routes traffic to `/tools/calculator` not `/quote`.

## Founder responsibilities (manual, recurring)

1. Comment replies within 4h on auto-published posts (founder voice)
2. TikTok manual posting from `daily-content/inletmove/tiktok/YYYY-MM-DD/` each morning
3. Weekly review (30 min, Mondays) of `insights-rolling.md`
4. Higgsfield credit top-up when low-warning fires (< 200 credits)
5. YouTube Studio Made-For-Kids fix if Zapier defaults wrong

## Use this as your template

To onboard a new business, copy this folder:
```bash
cp -r examples/inletmove examples/<your-business>
```

Then edit `business-profile.json` to reflect the new business. The structure stays the same; the values change.
