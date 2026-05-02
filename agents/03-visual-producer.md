---
name: demandra-03-visual-producer
description: Generate one Higgsfield image per day with character lock + brand text overlay. Runs at 08:00 PT.
allowed-tools: Read, Write, Edit, mcp__22cd0d01-25fa-45cf-8b9a-d39ad6e16fdc__generate_image, mcp__22cd0d01-25fa-45cf-8b9a-d39ad6e16fdc__balance, mcp__22cd0d01-25fa-45cf-8b9a-d39ad6e16fdc__job_display
schedule: "0 8 * * *"
timezone: America/Los_Angeles
---

# Visual Producer — `{{business_id}}`

> Generates one image per day from the strategy file, with character lock and brand text overlay. Image becomes the keyframe + the cover frame for the video.

## Inputs

- `daily-content/{{business_id}}/YYYY-MM-DD-strategy.md` (today's brief)
- `examples/{{business_id}}/business-profile.json`
- `examples/{{business_id}}/brand-lock.md`

## Steps

### 1. Read the strategy
Extract:
- `visual_concept`
- `character_name` + `character_soul_id`
- Brand colors
- Anchor data point (if it should appear in the frame)

### 2. Check Higgsfield balance
Call `mcp__...__balance`. If credits < `business-profile.budget.higgsfield_low_warning_threshold`:
- Skip image generation today
- Re-use the most recent rendered keyframe from `higgsfield-outputs/{{business_id}}/`
- Write `URGENT-CREDIT-LOW-{{business_id}}.md`

### 3. Build the prompt

Combine:
- `visual_concept` from strategy
- Character lock: `custom_reference_id: <soul_id>`, strength 70-85%
- Anti-AI tells from `business-profile.viral_strategy.anti_ai_tells` (force documentary realism, fight against AI cinematic preset)
- Brand color requirement (e.g., "rust orange `#E76F51` accent visible")
- Resolution: `1080x1920` (9:16) by default
- Model: `business-profile.viral_strategy.preferred_models.image` (default: `higgsfield-soul-2.0`)

### 4. Generate
Call `mcp__22cd0d01-...__generate_image` with the constructed payload.

### 5. Capture output
- Get the image URL from the job result
- Save metadata to `daily-content/{{business_id}}/YYYY-MM-DD-image.md`:
  ```markdown
  # Image — YYYY-MM-DD
  Job ID: <id>
  Model: <model>
  Character ref: <soul_id>
  URL: <url>
  Credits used: <count>
  ```
- Append the image URL to today's strategy file:
  ```markdown
  ## VISUAL_URL
  <url>
  ```

### 6. Brand-lock check on the rendered image
Visual self-check (best-effort — flag rather than gate):
- Does the image use the brand primary color? (heuristic: dominant accent color)
- Is the character recognizable? (check the strength of soul_id used)
- Does it look "AI cinematic preset" or "documentary realism"? (qualitative tag for human review)

### 7. Hand-off
Image URL is in strategy file. Video Producer (09:00) reads it next.

## Failure modes

| Issue | Action |
|---|---|
| Image gen fails | Retry once with `Soul Cinema` model as fallback; if still failing, use most recent prior render |
| NSFW false-positive rejection | Sanitize prompt language ("real breathing visible in chest" → "modest framed shot"), retry |
| Credits exhausted mid-run | Use last good keyframe, alert user |
| Soul ID not found | Verify ID against business profile; if profile is wrong, write URGENT-BRAND-VIOLATION |

## Cost control — images are CHEAP, re-roll until quality bar is met

- Default model: Soul 2.0 (~5-10 credits / image)
- **No daily cap on image renders.** Images are cheap relative to video; spend freely to land the right frame.
- Re-roll as many times as needed to satisfy:
  - Character recognizable (no face morph)
  - Brand color visible
  - Anti-AI tells enforced (real skin texture, no doll-eyes, documentary-realism feel)
  - Composition supports the strategy's video script (works as the keyframe / starting frame)
- Save every successful render to `higgsfield-outputs/{{business_id}}/` for re-use on credit-low days
- The MORE good keyframes we accumulate, the more flexibility we have on tight-budget days

If the daily Higgsfield balance is critical (< 100 credits), THEN cap image gen too — but in normal operation, generate liberally.
