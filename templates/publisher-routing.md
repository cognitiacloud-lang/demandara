# Publisher Routing

> The Publisher agent reads each platform's `status` from `business-profile.json` and routes accordingly.

## Routing decision tree

```
For each platform in business-profile.json publishers:
  IF status == "auto":
    → check Zapier MCP tool availability
    → IF tool present: AUTO-PUBLISH
    → ELSE: degrade to OPERATOR-FOLDER + warn user
  IF status == "operator":
    → OPERATOR-FOLDER
  IF status == "disabled":
    → SKIP (don't generate content)
```

## AUTO-PUBLISH path

| Platform | Zapier tool | Required fields |
|---|---|---|
| YouTube Shorts | `mcp__2feed740-...__youtube_upload_video` | title, description, tags, video_url, made_for_kids, ai_disclosure |
| Facebook Page | `mcp__2feed740-...__facebook_pages_create_page_video` | page_id, caption, video_url, link_url |
| Instagram Business | `mcp__2feed740-...__instagram_for_business_publish_video` | ig_user_id, caption, video_url, cover_frame_url |

Auto-publish flow:
1. Build per-platform payload from strategy file
2. Inject UTM-tagged landing URL
3. Call Zapier tool
4. Capture returned post URL
5. Append to `daily-content/<business>/YYYY-MM-DD-published.md`
6. On failure: retry 3x with 60s backoff, then degrade to OPERATOR-FOLDER + flag

## OPERATOR-FOLDER path

For platforms without Zapier MCP support (TikTok, LinkedIn personal, Threads, X without API), Publisher writes a dated folder for the human operator.

### Folder structure

```
daily-content/<business>/<platform>/YYYY-MM-DD/
├── caption.md              ← formatted caption ready to copy-paste
├── hashtags.txt            ← one hashtag per line, optimized for platform
├── posting-instructions.md ← step-by-step for the operator
├── media-link.md           ← link to the same video used by auto channels
└── posted.json             ← (operator updates this after posting with the live URL)
```

### caption.md template

```markdown
# {{platform}} caption — {{date}}

## Copy & paste this:

> {{platform_optimized_caption}}

## Cover frame: timestamp {{HH:MM}}

## AI disclosure: ON (toggle in composer)

## Link in bio (if Instagram-style):
{{utm_url}}
```

### hashtags.txt format

One hashtag per line. Platform-optimized counts:
- TikTok: 5-10 hashtags
- LinkedIn: 3-5 hashtags
- Threads: 1-3 hashtags
- X: 2-3 hashtags

### posting-instructions.md template

```markdown
# Post to {{platform}} — {{date}}

## When to post
{{best_time_for_platform}} (e.g., TikTok = 8-10pm PT for Vancouver audience)

## Steps
1. Open {{platform}} app or web
2. Tap "+" / "Create"
3. Upload media from media-link.md
4. Paste caption from caption.md
5. Paste hashtags from hashtags.txt at end of caption
6. Set cover frame to {{HH:MM}}
7. Toggle "AI-generated content" ON
8. Geo-tag: {{geo_tag}}
9. Tap "Post"
10. Copy the live URL and paste into posted.json:
    `{ "url": "https://...", "posted_at": "ISO timestamp" }`
```

### Performance Analyst pickup

Performance Analyst at 20:00 PT reads `posted.json` for each operator-folder
and pulls metrics manually (operator pastes view/like/save counts) OR via
platform-specific scrapers if the user has connected one.

## Adding a new platform

To add a new platform (say, Pinterest) when its Zapier tool ships:

1. Add `"pinterest": { "status": "auto", "board_id": "..." }` to business profile
2. Add Zapier tool to `auto-publish path` table in this file
3. The Publisher agent picks it up automatically on next run

## Degradation policy

- **Auto-publish fails 3x** → degrade to operator-folder for that day, write `URGENT-PUBLISH-FAILURE-<business>.md`, continue with other platforms
- **Zapier rate-limit hit** → queue retry to next hour
- **Higgsfield credit < 200** → fall back to existing rendered stills as references (saves ~50% on image gen) and skip video that day; flag to user
