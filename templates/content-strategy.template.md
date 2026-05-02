# Content Strategy — `{{display_name}}` — `{{date}}`

> Hydrated by Content Strategist agent at 07:00 PT. Read by Visual Producer (08:00), Video Producer (09:00), Publisher (10:00).

## Hook

**Hook ID:** `{{hook_id}}` (e.g., H02-cliffhanger-interrupt)
**Why this hook today:**
{{rationale_pulled_from_yesterday_metrics_and_industry_trend}}

## Concept (one sentence)

{{one_sentence_concept}}

## Character

**Lead:** {{character_name}} (ref `{{character_soul_id}}`)
**Why this character today:** {{rationale}}
**Last appearance:** YYYY-MM-DD (must be ≥ 3 days ago for variety)

## Visual concept

{{visual_concept_for_image_producer}}

Required elements:
- Brand color `{{brand.primary_color}}` visible in frame
- Anchor data point (`{{brand.anchor_data_point}}`) shown numerically OR mentioned in caption
- Anti-AI tells enforced: {{anti_ai_tells_list}}

## Video script (15s default, 9:16)

```
0:00-0:01  {{shot_1}}
0:01-0:03  {{shot_2}}
0:03-0:05  {{shot_3}}
0:05-0:07  {{shot_4}}
0:07-0:09  {{shot_5}}
0:09-0:11  {{shot_6}}
0:11-0:13  {{shot_7}}
0:13-0:15  END CARD: {{wordmark}} + {{cta_url}}
```

Voiceover (if any):
```
{{vo_lines}}
```

## Caption per platform

### YouTube Shorts
**Title (60 char):** {{youtube_title}}
**Description:**
```
{{youtube_description}}
```
**Tags:** {{youtube_tags_csv}}
**Pinned comment:** {{youtube_pinned_comment}}

### Instagram Reel
**Caption (first 125 chars hook):**
```
{{instagram_caption}}
```
**Location tag:** {{instagram_location_tag}}
**Cover frame:** {{cover_frame_timestamp}}

### Facebook Page
**Caption:**
```
{{facebook_caption}}
```
**Link URL with UTM:** `{{utm_url_facebook}}`

### TikTok (operator folder)
**Caption:**
```
{{tiktok_caption}}
```
**Hashtag stack (file: hashtags.txt):** {{tiktok_hashtags}}

## UTM tracking

| Platform | Source | URL |
|---|---|---|
| YouTube | youtube | `{{cta_url}}?utm_source=youtube&utm_medium=shorts&utm_campaign=daily_{{date}}` |
| Instagram | instagram | `{{cta_url}}?utm_source=instagram&utm_medium=reel&utm_campaign=daily_{{date}}` |
| Facebook | facebook | `{{cta_url}}?utm_source=facebook&utm_medium=video&utm_campaign=daily_{{date}}` |
| TikTok | tiktok | `{{cta_url}}?utm_source=tiktok&utm_medium=video&utm_campaign=daily_{{date}}` |

## Brand-lock check (Strategist self-validates before writing)

- [ ] Banned-words check: 0 hits
- [ ] Anchor data point present in caption or video
- [ ] Character matches brand-lock profile
- [ ] No conflicting brand visible in concept
- [ ] CTA points to UTM-tagged URL

## Producer handoff

### Image Producer reads:
- Visual concept above
- Character soul_id
- Brand colors

### Video Producer reads:
- 15s script above
- Image URL (appended after Image Producer runs)

### Publisher reads:
- All captions per platform
- Video URL (appended after Video Producer runs)
- Routing rules from `publisher-routing.md`
