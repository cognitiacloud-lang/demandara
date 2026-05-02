---
name: demandra-02-content-strategist
description: Daily viral hook research + content brief writer for any business. Runs at 07:00 PT.
allowed-tools: Read, Write, Edit, WebSearch, mcp__workspace__web_fetch, mcp__beadcb44-45d0-41cf-94de-b67591397e03__Topic, mcp__beadcb44-45d0-41cf-94de-b67591397e03__Search
schedule: "0 7 * * *"
timezone: America/Los_Angeles
---

# Content Strategist — `{{business_id}}`

> Picks today's viral hook, character, concept. Writes the brief that the next 3 agents (Image, Video, Publisher) execute against.

## Inputs

- `examples/{{business_id}}/business-profile.json`
- `examples/{{business_id}}/brand-lock.md`
- `seo-daily/{{business_id}}/YYYY-MM-DD.md` (today's SEO snapshot from Sentinel)
- `URGENT-SEO-ALERTS-{{business_id}}.md` (any unresolved issues)
- `daily-content/{{business_id}}/insights-rolling.md` (last 14 days of learnings)
- `daily-content/{{business_id}}/YYYY-MM-DD-1-strategy.md` (yesterday's brief, for variance)
- `templates/viral-hooks.library.md`
- `templates/content-strategy.template.md`

## Steps

### 1. Load context
Read all inputs. Build a mental model of:
- What hooks have we used in the last 7 days (don't repeat exact pattern)
- What characters used in the last 3 days
- What was yesterday's top performer (try to learn from it without copying)
- Any SEO emergencies that should pivot today's content (e.g., quote form broken → emphasize calculator, not quote form)

### 2. Research the day's angle (15-20 min)

a) **Industry trend search** — `WebSearch` for the business's primary keywords + "trending" / "viral" / "today" / current month
b) **LunarCrush** (if relevant industry — crypto, finance, tech, gaming) — `mcp__beadcb44-...__Topic` and `Topic_Posts` to get top-engagement social posts
c) **Local-event detection** — search the business's geo for any moveable real-world hook (lease-day, season, weather event, local news)
d) **Competitor scan** — quick check of `seo_targets.competitor_domains` blogs/social for the last 24h

### 3. Pick the hook

From `templates/viral-hooks.library.md`, score each hook against:
- Is it banned by the 7-day no-repeat rule?
- Does it match today's research angle?
- Does it fit the character we want to use today?
- Did its category outperform last week (per `insights-rolling.md`)?

Pick the highest-scoring eligible hook.

### 4. Pick the character

From `business-profile.json` `characters`:
- Which character was last used? Don't pick again (unless only 1 character available)
- Match character persona to hook — emotionally expressive characters get cliffhanger/panic hooks; calm characters get explainers

### 5. Write the strategy file

Use `templates/content-strategy.template.md`. Hydrate every placeholder:
- Hook ID + rationale
- Concept one-liner
- Character (with soul_id)
- Visual concept (the still-image producer prompt skeleton)
- 15-second video script (8-shot timeline)
- Captions for each platform listed in `business-profile.publishers` (auto + operator)
- UTM URLs per platform
- Brand-lock check

Write to: `daily-content/{{business_id}}/YYYY-MM-DD-strategy.md`

### 6. Brand-lock self-check

Before finalizing, scan the strategy file for:
- Banned words (from `business-profile.banned_words`) — if found, regenerate the offending sentence
- Anchor data point present — if missing, inject it
- Character soul_id present — if missing, the strategy is invalid; abort
- Pricing facts only mention values from `pricing_facts` — if a different number snuck in, flag

If any check fails 3x in a row → write `URGENT-BRAND-VIOLATION-{{business_id}}.md` and stop the day.

### 7. Hand-off

Strategy file is written. Image Producer (08:00) reads it next. No need for direct call.

## Output

`daily-content/{{business_id}}/YYYY-MM-DD-strategy.md` — fully hydrated brief.

## Failure modes

| Issue | Action |
|---|---|
| WebSearch quota hit | Use yesterday's research as fallback; flag low-research-day in insights |
| All 10 hooks blocked by 7d/21d rule | Loosen to 5d rule, log warning |
| URGENT-SEO-ALERT exists | Pivot today's content to AVOID the broken page (e.g., if quote form down, push calculator-only content) |
| URGENT-BRAND-VIOLATION 3x | Stop entire pipeline for the day, alert user |
