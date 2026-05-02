# Unconnected-Platform Fallback Pattern

> Demandra publishes to channels Zapier supports automatically — but life isn't waiting for Zapier to support every platform. The fallback pattern lets one Demandra instance produce TikTok, LinkedIn, Threads, and X content even when those platforms have no API path, by writing a daily operator-folder.

## Why this matters

**Inlet Move's TikTok account is not Zapier-connected.** Without this pattern, the Publisher agent would simply skip TikTok every day. With this pattern, the operator opens one folder each morning, copy-pastes 4 things, and posts in 60 seconds.

This is also the right path for:
- LinkedIn personal accounts (Zapier supports company pages, not personal)
- Threads (no Zapier yet)
- X without API access
- Any new platform that ships before Zapier catches up

## The folder structure

```
daily-content/<business-id>/<platform>/YYYY-MM-DD/
├── caption.md              ← copy-paste ready
├── hashtags.txt            ← one per line
├── posting-instructions.md ← step-by-step
├── media-link.md           ← URLs to today's video + cover
└── posted.json             ← operator fills after posting
```

## File-by-file

### caption.md

Platform-optimized. NOT just the strategy caption pasted in.

For TikTok:
- Lead with the hook in lowercase, casual register
- Single thought per line
- Conversational, not formal

For LinkedIn:
- Professional but human
- 1-paragraph hook + 3-4 bullet proofs + CTA
- Avoid emojis except 1-2 strategic ones

For Threads:
- Short. 280 chars sweet spot.
- Conversational

For X:
- Strict 280 chars
- One link, max 1 hashtag

### hashtags.txt

One hashtag per line, count tuned per platform:

| Platform | Hashtag count | Strategy |
|---|---|---|
| TikTok | 5-10 | mix of broad + niche + branded |
| LinkedIn | 3-5 | broad professional terms |
| Threads | 1-3 | minimal |
| X | 2-3 | trending + branded |

The Content Strategist generates these per platform during the morning brief.

### posting-instructions.md

This is the operator's checklist. Includes:
- **When** — best time of day per platform for the business's audience
- **Steps** — numbered, tap-by-tap
- **AI disclosure** — required toggle (mandatory in 2026 policy)
- **Geo-tag** — for local SEO
- **Cover frame timestamp** — which second of the video to set as cover
- **Post-post action** — paste live URL into posted.json

### media-link.md

Two URLs:
1. The video URL (from VIDEO_URL in strategy)
2. The keyframe URL (from VISUAL_URL — used as cover frame)

Operator clicks the video URL, downloads, then uploads to TikTok/LinkedIn. (Both platforms reject hot-linked URLs.)

### posted.json

Skeleton:
```json
{
  "url": null,
  "posted_at": null,
  "views_24h": null,
  "likes_24h": null,
  "comments_24h": null,
  "saves_24h": null,
  "_instructions": "Operator: paste live URL after posting. The Performance Analyst at 20:00 PT will fill in metrics if they're visible in your platform analytics."
}
```

## How the Performance Analyst handles operator data

At 20:00 PT, the Analyst reads `posted.json` for each operator-folder.
- If `url` is filled → metrics get included in scoring (operator should also fill in counts they can see in platform analytics)
- If `url` is null → flag "operator did not post YYYY-MM-DD" in `URGENT-OPERATOR-MISSED-{{business_id}}.md`

If the operator misses 3 consecutive days for any platform → recommend disabling that platform OR auto-posting from the operator's own scheduled time.

## Optional: scraper integration

For platforms with scrape-friendly metric pages (TikTok analytics, LinkedIn post views), Demandra can be extended with a scraper that reads the operator's posted URL and pulls counts automatically. This is OUT OF SCOPE for v1 but is the obvious next iteration.

To add a scraper:
1. Create `scrapers/<platform>.md` documenting the approach
2. Wire it into the Performance Analyst's metric-collection step
3. Operator only needs to fill `url` in posted.json — scraper fills the rest

## Don't try to "fake" auto-publish

Do NOT use Claude in Chrome browser automation to log in to TikTok and post on behalf of the user. Reasons:
- TikTok's ToS forbids automation
- Login credentials are sensitive and shouldn't pass through any agent
- The operator-folder pattern is faster (60 seconds) than approving every step of a browser automation
- The pattern scales — one operator can post 4 platforms in 4 minutes

## Result

Inlet Move's TikTok grows daily even though Zapier doesn't connect to it. Same for any future platform that hasn't shipped a Zapier integration yet.
