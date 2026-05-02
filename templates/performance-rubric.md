# Performance Rubric (used by Performance Analyst at 20:00 PT)

## What gets pulled

For each post published in the last 24h (auto channels), the Analyst pulls via Zapier:

| Platform | Tool | Key metrics |
|---|---|---|
| YouTube | `youtube_get_report` | views, watch_time_min, ctr, avg_view_duration, subs_gained, likes, comments, shares |
| Facebook Page | `facebook_pages_page_post_insights` | reach, impressions, video_views, engagement_rate, post_clicks |
| Instagram | `make_api_get_request` to `/insights` endpoint | reach, plays, saves, shares, profile_visits, follows |

For operator-folder platforms, the operator pastes counts into `posted.json` (or
the agent uses a scraper if connected).

## Scoring per post (0-100)

```
score = (
  0.25 * normalized(reach) +
  0.30 * normalized(saves + shares) +     # save/share is the highest-weight signal
  0.15 * normalized(comments) +
  0.10 * normalized(profile_visits OR ctr) +
  0.10 * normalized(watch_completion_rate) +
  0.10 * normalized(utm_attributed_clicks)
)
```

Normalization: per-business rolling 30-day average for that platform = 50.

## Thresholds

| Score | Label | Action |
|---|---|---|
| 80-100 | 🏆 Winner | Write to `URGENT-WIN-ALERTS-<business>.md`, recommend $20-50/day boost × 7d |
| 50-79 | ✅ Healthy | Note pattern in `insights-rolling-<business>.md` |
| 20-49 | 🟡 Underperformer | Note pattern as "weak" in insights |
| 0-19 | 🔴 Flop | Mark hook + character combo as "retire 90d" in insights |

## Output format — `daily-content/<business>/YYYY-MM-DD-metrics.md`

```markdown
# Performance Pull — <Business> — YYYY-MM-DD (yesterday)

## Yesterday's posts

| Platform | Post URL | Reach | Saves | Comments | Score | Label |
|---|---|---|---|---|---|---|
| YouTube | https://youtu.be/... | 4,210 | n/a | 12 | 67 | ✅ |
| Facebook | https://fb.com/... | 1,820 | 9 | 3 | 51 | ✅ |
| Instagram | https://ig.com/... | 6,400 | 47 | 22 | 84 | 🏆 |
| TikTok (operator) | https://tiktok.com/... | 12,000 | 88 | 41 | 92 | 🏆 |

## Today's posts (10h early read)

| Platform | Post URL | Reach (10h) | Trajectory |
|---|---|---|---|
| ... |

## Wins to amplify

🏆 **IG post 18051104465753962** — Hook H02 (cliffhanger) + Amelie. Score 84.
   → Recommend $30/day boost for 5 days.

🏆 **TikTok post (operator)** — Same concept on TikTok scored 92.
   → Don't change anything; let it run organic 48h more before considering paid.

## Patterns this week

- H02 (cliffhanger) outperforms H01 (specific-number) 1.6× across all platforms
- Amelie outperforms Theo on emotional hooks; Theo outperforms Amelie on calm explainers
- Posts at 10:00 PT publish out-perform 14:00 PT publish by 22% reach

## Recommendations for tomorrow's strategist

1. Continue H02 cliffhanger this week; alternate Amelie / Theo
2. Test H03 (4th-wall direct address) on Friday
3. Avoid H04 save-bait CTA this week (pattern fatigue from 2x last week)
```

## Insights-rolling pattern

Append to `insights-rolling-<business>.md`:

```markdown
## YYYY-MM-DD

**Top performer:** TikTok — H02 cliffhanger + Amelie — score 92
**Bottom performer:** FB — H08 calculator-reveal — score 38
**Hypothesis:** Calculator-reveal works better on YT (search intent) than FB (passive feed). Test by moving H08 to YT-only next week.
**Action:** Strategist should weight H02 +0.3 for next 7 days; weight H08 -0.2 on FB only.
```

The Strategist reads the last 14 days of `insights-rolling-<business>.md`
each morning and adjusts hook/character weights accordingly.
