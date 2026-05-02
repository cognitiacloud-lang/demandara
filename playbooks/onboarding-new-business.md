# Onboarding a New Business into Demandra

> Step-by-step guide for taking a brand-new business from zero to autonomous daily marketing pipeline. Target time: 60 minutes.

## Phase 1 — Profile capture (10 min)

### 1.1 Copy the template
```bash
cp templates/business-profile.template.json examples/<business-id>/business-profile.json
```

### 1.2 Fill it in
Open the new file and complete every field. Sections:
- **Identity** — `business_id` (kebab-case, no spaces), legal name, display name, industry
- **Geography** — primary city, service area cities, country, timezone
- **Website** — domain + key URLs (calculator, quote, about, blog)
- **Brand** — thesis (one sentence), wedge, anchor data point, colors, fonts
- **Pricing facts** — only the truly true numbers (these end up in captions)
- **Banned words** — words you NEVER want in any caption
- **Characters** — Higgsfield soul IDs OR `[]` if using founder/stock footage
- **Publishers** — for each channel: `auto`, `operator`, or `disabled`
- **UTM convention** — campaign format, source per platform
- **Viral strategy** — preferred hooks, anti-AI tells, model preferences
- **SEO targets** — primary keywords, snapshot URLs, drift threshold
- **Performance targets** — Day 30 / Day 90 numbers
- **Budget** — Higgsfield credit cap, Zapier task cap

### 1.3 The brand-thesis test
Before moving on, the thesis must pass:
- ✅ One sentence
- ✅ Mentions the *honest concrete behavior* the business does (not "trusted" / "premium" / "professional")
- ✅ A skeptic could verify it ("the mover that gives you the bill before the move" → verifiable; "the most caring movers" → not)

If the thesis fails → keep iterating before scheduling agents. A bad thesis poisons every subsequent post.

## Phase 2 — Brand-lock generation (5 min)

Hydrate `brand-lock.template.md` with values from the profile. Save as:
```
examples/<business-id>/brand-lock.md
```

This file is read by every agent before producing output.

## Phase 3 — Connector probe (5 min)

For each platform marked `auto` in the profile, verify Zapier MCP tool availability:

| Platform | Tool to probe |
|---|---|
| YouTube | `mcp__2feed740-...__youtube_upload_video` |
| Facebook Page | `mcp__2feed740-...__facebook_pages_create_page_video` |
| Instagram Business | `mcp__2feed740-...__instagram_for_business_publish_video` |

If any tool is missing:
- Run `mcp__mcp-registry__search_mcp_registry(["zapier", "<platform>"])`
- If a connector exists → run `mcp__mcp-registry__suggest_connectors`
- If no connector → degrade that platform to `operator` mode in the profile

For platforms set to `operator`, no probe is needed — the fallback always works.

## Phase 4 — File structure setup (2 min)

Create the per-business directories:
```bash
mkdir -p "daily-content/<business-id>"
mkdir -p "seo-daily/<business-id>"
touch "daily-content/<business-id>/insights-rolling.md"
touch "URGENT-SEO-ALERTS-<business-id>.md"
touch "URGENT-WIN-ALERTS-<business-id>.md"
```

## Phase 5 — Agent scheduling (10 min)

Use `mcp__scheduled-tasks__create_scheduled_task` 6 times. Use this naming convention:

```
demandra-<business-id>-01-seo-sentinel        06:00 PT
demandra-<business-id>-02-content-strategist  07:00 PT
demandra-<business-id>-03-visual-producer     08:00 PT
demandra-<business-id>-04-video-producer      09:00 PT
demandra-<business-id>-05-publisher           10:00 PT
demandra-<business-id>-06-performance-analyst 20:00 PT
```

Each task's prompt should include:
1. The agent file content (`agents/0X-<name>.md`)
2. The path to the business profile
3. Today's date (the cron auto-injects)

Example task creation:
```
Run agent agents/01-seo-sentinel.md against examples/<business-id>/business-profile.json for today's date.
```

## Phase 6 — Pre-flight (15 min)

Click "Run now" on each agent in the scheduled-tasks UI. This grants tool permissions for future scheduled runs (otherwise they prompt and stall).

Order matters because of inter-agent file dependencies — but for pre-flight, it's fine to run them on a "test" date so they don't pollute today's pipeline.

Pre-flight verification:
- [ ] SEO Sentinel writes a snapshot file
- [ ] Content Strategist writes a strategy file
- [ ] Visual Producer writes an image file + appends VISUAL_URL
- [ ] Video Producer writes a video file + appends VIDEO_URL
- [ ] Publisher writes published.md + creates operator folders
- [ ] Performance Analyst writes metrics.md (will be empty until 24h after first publish)

## Phase 7 — Reference example linkage (3 min)

Update `examples/<business-id>/README.md` describing the live state:

```markdown
# <Business Display Name> — Live Demandra Instance

**Status:** ACTIVE since YYYY-MM-DD
**Time zone:** America/Los_Angeles
**Daily cycle:** 06:00 → 07:00 → 08:00 → 09:00 → 10:00 → 20:00 PT
**Auto-publish channels:** YouTube, Facebook, Instagram
**Operator-folder channels:** TikTok, LinkedIn

## Key brand parameters
[summarize from profile]

## Where to look
- Today's strategy: `daily-content/<business-id>/YYYY-MM-DD-strategy.md`
- SEO snapshot: `seo-daily/<business-id>/YYYY-MM-DD.md`
- Wins: `URGENT-WIN-ALERTS-<business-id>.md`
```

## Phase 8 — Founder enablement (10 min)

Brief the operator on the manual responsibilities they own:
1. **Comment replies within 4h** on auto-published posts (founder voice)
2. **Operator-folder posting** for TikTok/LinkedIn each morning after Publisher runs
3. **Weekly review** (30 min, Mondays) of `insights-rolling.md`
4. **Higgsfield credit top-up** when low-warning fires
5. **YouTube Studio Made-For-Kids fix** if Zapier defaults wrong

## Done criteria

- [ ] All 6 cron tasks scheduled and ENABLED
- [ ] All 6 pre-flight runs successful
- [ ] business-profile.json validated (no nulls in required fields)
- [ ] brand-lock.md hydrated and saved
- [ ] Operator briefed on the 5 manual responsibilities
- [ ] First scheduled run kicks off tomorrow at 06:00 PT
