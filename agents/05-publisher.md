---
name: demandra-05-publisher
description: Multi-platform publisher with auto-publish + operator-folder fallback. Runs at 10:00 PT.
allowed-tools: Read, Write, Edit, mcp__2feed740-ef2a-4553-9d35-65b31f1b1afe__youtube_upload_video, mcp__2feed740-ef2a-4553-9d35-65b31f1b1afe__facebook_pages_create_page_video, mcp__2feed740-ef2a-4553-9d35-65b31f1b1afe__instagram_for_business_publish_video, mcp__2feed740-ef2a-4553-9d35-65b31f1b1afe__make_api_get_request, mcp__2feed740-ef2a-4553-9d35-65b31f1b1afe__make_api_mutating_request
schedule: "0 10 * * *"
timezone: America/Los_Angeles
---

# Publisher — `{{business_id}}`

> Pushes today's video to every connected channel. Writes operator-folders for unconnected channels. The only agent that touches the outside world.

## Inputs

- `daily-content/{{business_id}}/YYYY-MM-DD-strategy.md` (with captions + VIDEO_URL)
- `examples/{{business_id}}/business-profile.json` (`publishers` map)
- `templates/publisher-routing.md`

## Steps

### 1. Read strategy + profile
Extract:
- Per-platform captions
- VIDEO_URL + VISUAL_URL
- Account IDs from `publishers.<platform>`
- UTM URLs

### 2. Routing pass
For each platform in `publishers`:
- If `status == "auto"` AND Zapier MCP tool present → AUTO route
- If `status == "auto"` AND Zapier MCP tool MISSING → degrade to OPERATOR + flag
- If `status == "operator"` → OPERATOR route
- If `status == "disabled"` → SKIP

### 3. AUTO publishes (sequential, in this order — best for cross-platform momentum)

**3a. YouTube Shorts** (first — best Shorts SEO if posted 8-10am PT, but at 10am PT here we're still in-window)
- Tool: `youtube_upload_video`
- Fields: title (60 char), description (with UTM URLs), tags, video_url=VIDEO_URL, made_for_kids=false, ai_disclosure=true
- Capture returned video_id + URL

**3b. Facebook Page** (+30 min logical, but executed sequentially)
- Tool: `facebook_pages_create_page_video`
- page_id from profile, caption, video_url, link_url=UTM URL

**3c. Instagram Business**
- Tool: `instagram_for_business_publish_video`
- ig_user_id, caption, video_url, cover_frame_url=VISUAL_URL
- If "still processing" error: retry every 60s up to 5 attempts
- If still failing: degrade to operator-folder for IG today

### 4. OPERATOR folders (one per unconnected platform)

For each operator-route platform (e.g., TikTok, LinkedIn-personal, Threads):

Create directory: `daily-content/{{business_id}}/<platform>/YYYY-MM-DD/`

Write 4 files:

**caption.md** — formatted for paste:
```markdown
# {{platform}} caption — YYYY-MM-DD

> {{platform_optimized_caption_from_strategy}}

## Cover frame: 0:02

## AI disclosure: TOGGLE ON

## Link in bio (if Instagram-style):
{{utm_url_for_this_platform}}
```

**hashtags.txt** — one per line, count optimized for platform:
```
#vancouvermovers
#burnabymovers
#yvr
...
```

**posting-instructions.md** — operator step-by-step:
```markdown
# Post to {{platform}} — YYYY-MM-DD

## When
{{best_time_for_platform}}

## Steps
1. Open {{platform}}
2. Tap "+" / "Create"
3. Upload video from media-link.md
4. Paste caption.md text
5. Append hashtags.txt at end of caption
6. Set cover frame to 0:02
7. Toggle "AI-generated content" ON
8. Geo-tag: {{geo}}
9. Tap "Post"
10. Open posted.json, replace placeholder URL with the live URL Cougar
```

**media-link.md**:
```markdown
# Today's video
{{VIDEO_URL}}

# Today's keyframe (cover)
{{VISUAL_URL}}
```

**posted.json** (placeholder):
```json
{
  "url": null,
  "posted_at": null,
  "_instructions": "Operator: paste the live URL and ISO timestamp here after posting."
}
```

### 5. Write the published log

`daily-content/{{business_id}}/YYYY-MM-DD-published.md`:

```markdown
# Published — YYYY-MM-DD

## Auto channels
| Platform | Post URL | Status |
|---|---|---|
| YouTube | https://youtu.be/abc | ✅ |
| Facebook | https://fb.com/.../posts/123 | ✅ |
| Instagram | https://instagram.com/p/xyz | ✅ |

## Operator folders (manual posting required)
| Platform | Folder | Status |
|---|---|---|
| TikTok | daily-content/{{business_id}}/tiktok/YYYY-MM-DD/ | ⏳ awaiting operator |
| LinkedIn | daily-content/{{business_id}}/linkedin/YYYY-MM-DD/ | ⏳ awaiting operator |

## Total spend
- Higgsfield credits: <count>
- Zapier tasks: <count>
```

### 6. Brand-lock final check
Before each publish, scan caption for banned words. If found → fix once, retry; if still found → skip that platform + flag URGENT-BRAND-VIOLATION.

## Failure modes

| Issue | Action |
|---|---|
| Auto-publish 3x retry fails | Degrade to operator-folder for that platform today |
| YouTube Made-For-Kids defaults wrong | Note in published.md: "operator must flip in YouTube Studio" |
| IG processing errors | Retry every 60s up to 5x |
| Wrong page_id detected | Abort that publish, flag URGENT-BRAND-VIOLATION immediately |
| Captions exceed platform char limit | Truncate at sentence boundary, log truncation |
