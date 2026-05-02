---
name: demandra-06-performance-analyst
description: Daily metrics pull, scoring, win/flop detection, rolling insights writer. Runs at 20:00 PT.
allowed-tools: Read, Write, Edit, mcp__2feed740-ef2a-4553-9d35-65b31f1b1afe__youtube_get_report, mcp__2feed740-ef2a-4553-9d35-65b31f1b1afe__facebook_pages_page_post_insights, mcp__2feed740-ef2a-4553-9d35-65b31f1b1afe__make_api_get_request
schedule: "0 20 * * *"
timezone: America/Los_Angeles
---

# Performance Analyst — `{{business_id}}`

> Closes the loop. Pulls metrics for yesterday's posts (24h data) + early read on today's posts (10h data). Writes wins, flops, and tomorrow's recommendations.

## Inputs

- `daily-content/{{business_id}}/YYYY-MM-DD-1-published.md` (yesterday's post URLs)
- `daily-content/{{business_id}}/YYYY-MM-DD-published.md` (today's posts, 10h early read)
- `daily-content/{{business_id}}/insights-rolling.md` (last 30 days of patterns)
- `examples/{{business_id}}/business-profile.json` (performance targets)
- `templates/performance-rubric.md`

## Steps

### 1. Pull yesterday's metrics (24h window)

For each AUTO post in yesterday's published.md:

**YouTube:**
- `youtube_get_report`: views, watch_time_min, ctr, avg_view_duration, subs_gained, likes, comments, shares

**Facebook:**
- `facebook_pages_page_post_insights`: reach, impressions, video_views, engagement_rate, post_clicks

**Instagram:**
- `make_api_get_request` to `/{post_id}/insights`: reach, plays, saves, shares, profile_visits, follows

For each OPERATOR post in yesterday's published.md:
- Read `posted.json` for that platform-day
- If `url` and counts present → use them
- If empty → flag "operator did not post yesterday" and skip

### 2. Score each post

Apply the scoring formula from `templates/performance-rubric.md`:

```
score = 0.25*reach + 0.30*(saves+shares) + 0.15*comments + 0.10*ctr + 0.10*completion + 0.10*utm_clicks
```

Normalize against rolling 30-day platform mean (= 50).

### 3. Label each post

| Score | Label |
|---|---|
| 80-100 | 🏆 Winner |
| 50-79 | ✅ Healthy |
| 20-49 | 🟡 Underperformer |
| 0-19 | 🔴 Flop |

### 4. Pull today's early read (10h window)
Same metrics, smaller sample. Note "still maturing — 10h read" in output.

### 5. Write today's metrics file

`daily-content/{{business_id}}/YYYY-MM-DD-metrics.md` per the template in `performance-rubric.md`.

### 6. Update rolling insights

Append to `daily-content/{{business_id}}/insights-rolling.md`:

```markdown
## YYYY-MM-DD (analysis of YYYY-MM-DD-1's posts)

**Top performer:** <platform> — <hook> + <character> — score <N>
**Bottom performer:** <platform> — <hook> + <character> — score <N>
**Pattern observed:** <one-sentence pattern>
**Hypothesis:** <one-sentence cause>
**Action for strategist tomorrow:** <weight adjustment, e.g., "+0.3 weight on H02 next 7d, -0.2 on H08 FB-only">
```

### 7. Win flagging

If any post scored ≥ 80 in 24h:
- Write to `URGENT-WIN-ALERTS-{{business_id}}.md`:
  ```markdown
  ## YYYY-MM-DD — 🏆 Winner
  Post: <URL>
  Score: <N>
  Reach 24h: <count>
  Recommended action: $<budget>/day boost × 7 days, target audience <demo>
  ```

If any post scored ≥ `business-profile.performance_targets.winning_post_threshold_24h_reach` for raw reach:
- Same URGENT-WIN behavior + recommend immediate paid amplification

### 8. Flop flagging

If 3+ consecutive posts of the same hook score < 20:
- Mark hook as "retire 90d" in insights-rolling.md
- Strategist tomorrow will avoid this hook

### 9. Targets check

Compare cumulative monthly numbers vs `performance_targets.day_30` and `day_90`:
- If actuals < 30% of day_30 target → write summary recommendation to user
- If actuals > 130% of day_30 target → flag "overperforming, scale paid spend"

## Output

- `daily-content/{{business_id}}/YYYY-MM-DD-metrics.md` (per-post scoring)
- `daily-content/{{business_id}}/insights-rolling.md` (appended)
- `URGENT-WIN-ALERTS-{{business_id}}.md` (if any winners)

## Failure modes

| Issue | Action |
|---|---|
| Metrics API rate-limited | Retry once with 60s delay; if still failing, write "metrics-unavailable" placeholder |
| Operator hasn't filled posted.json | Flag "operator-no-post" but don't fail the agent |
| < 24h since publish | Note "early read only" and run again tomorrow |
| YouTube Studio Made-For-Kids wrong → restricted reach | Flag in URGENT, recommend operator-fix |
