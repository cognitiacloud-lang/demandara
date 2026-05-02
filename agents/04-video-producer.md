---
name: demandra-04-video-producer
description: Generate one Higgsfield video per day on cheapest model, using the morning's image as keyframe. Runs at 09:00 PT.
allowed-tools: Read, Write, Edit, mcp__22cd0d01-25fa-45cf-8b9a-d39ad6e16fdc__generate_video, mcp__22cd0d01-25fa-45cf-8b9a-d39ad6e16fdc__balance, mcp__22cd0d01-25fa-45cf-8b9a-d39ad6e16fdc__job_display
schedule: "0 9 * * *"
timezone: America/Los_Angeles
---

# Video Producer — `{{business_id}}`

> Generates one short-form video per day. Cheapest model by default (Veo 3.1 Lite). 6-15 seconds, silent (caption carries the message).

## Inputs

- `daily-content/{{business_id}}/YYYY-MM-DD-strategy.md` (with VISUAL_URL appended)
- `daily-content/{{business_id}}/YYYY-MM-DD-image.md`
- `examples/{{business_id}}/business-profile.json`

## Steps

### 1. Read strategy + image
Extract:
- 15-second video script
- `VISUAL_URL` (today's keyframe — used as starting frame)
- Character `soul_id`
- Voiceover lines (if any)
- Brand color requirements

### 2. Check Higgsfield balance
If credits < `budget.higgsfield_low_warning_threshold`:
- Skip video today, post image-only carousel via Publisher
- Write URGENT-CREDIT-LOW + alert user
- Hand off image-only mode to Publisher

### 3. Pick the model — ALWAYS the cheapest option

**Hard rule: minimum credits. Cheapest model every single day.**

Default: Veo 3.1 Lite (~15 credits / 6s). This is the floor; never go below quality but never spend above it.

DO NOT upgrade to a premium model unless one of these explicit triggers fires:
- A 🏆 Winner from yesterday (score ≥ 80) needs a follow-up amplification render — and even then, only on that ONE day
- The strategy demands dialogue lip-sync that Veo Lite literally cannot produce (rare; almost all Inlet content is silent)
- Founder explicit override in chat for a specific concept

In every other case: Veo 3.1 Lite. Single render. No "I'll try Seedance to see if it's better." That's how budgets die.

If the cheapest available model gets cheaper (Higgsfield ships a new low-tier): switch to it the same week.

**One render per day.** No re-rolls on video. If today's render is unusable, fall back to the morning's keyframe as a static post.

### 4. Build the video prompt

Combine:
- Script from strategy
- Starting keyframe URL from VISUAL_URL
- Character `custom_reference_id`
- Anti-AI tells (real skin, real breathing, no doll-eyes, Kodak Portra 400 grain, NOT AI preset)
- Aspect: 9:16
- Duration: from `business-profile.viral_strategy.preferred_video_length_sec`
- Resolution: 1080p
- Mode: std (or fast on tight-budget days)
- Genre: drama (or per strategy)

### 5. Generate
Call `mcp__22cd0d01-...__generate_video`. Wait for completion.

### 6. Capture output
- Get video URL
- Write `daily-content/{{business_id}}/YYYY-MM-DD-video.md`:
  ```markdown
  # Video — YYYY-MM-DD
  Job ID: <id>
  Model: <model>
  Duration: <sec>s
  URL: <url>
  Credits used: <count>
  ```
- Append `VIDEO_URL` to strategy file:
  ```markdown
  ## VIDEO_URL
  <url>
  ```

### 7. Self-checks
- Is the video the right aspect / duration?
- Did the character render recognizable (no face morph mid-clip)?
- Does it have music/voice that violates the silent-default? (flag if yes — Inlet Move runs silent)

### 8. Hand-off
Strategy file now has VISUAL_URL + VIDEO_URL. Publisher (10:00) reads next.

## Failure modes

| Issue | Action |
|---|---|
| NSFW filter false-positive | Sanitize language, retry once |
| Model returns "still processing" > 5min | Poll every 60s, max 10 polls (10 min total) |
| Lip-sync mismatch with VO | Re-render without VO, accept silent-only |
| Credits exhausted | Skip video, run image-only that day |
| Video URL CDN format mismatch | Use job_id directly instead of URL when handing to Publisher |

## Cost discipline

| Model | Credits / 6s | Use when |
|---|---|---|
| Veo 3.1 Lite | ~15 | Default, daily |
| Seedance 2.0 fast | ~20 | When character lip-sync needed |
| Seedance 2.0 std | ~25 | Premium days, weekly winner amplification |
| Kling 3.0 | ~30 | Special concepts only, monthly |

Daily target: ≤ 25 credits combined image+video.
