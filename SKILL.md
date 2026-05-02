---
name: demandra
description: |
  Demandra is a multi-business autonomous marketing operating system. It runs a 6-agent
  daily pipeline (SEO Sentinel → Content Strategist → Visual Producer → Video Producer →
  Publisher → Performance Analyst) for any business profile you feed it. Auto-publishes
  to Zapier-connected platforms; falls back to dated operator-folders for unconnected
  channels (TikTok, LinkedIn, Threads, etc.). Use this skill when a user wants to launch,
  operate, or scale a daily social-media + SEO content engine for ANY business — not just
  Inlet Move. Triggers: "set up daily marketing", "build content engine", "automate posts
  for <business>", "onboard <business> into Demandra", "viral hook for <industry>",
  "daily SEO + content cron", "ai influencer pipeline for <business>".
license: MIT
version: 1.0.0
---

# Demandra — Multi-Business Marketing Operating System

> One skill. Six agents. Any business. Any brand voice. Daily compounding output.

## What this skill does

Demandra is the productization of the Inlet Move daily marketing build. It packages
the entire pipeline — research, brand strategy, content strategy, visual + video
production, multi-platform publishing, performance analysis — into a reusable skill
that adapts to any business profile.

**Core promise:** Hand Demandra a `business-profile.json` and it produces a published
post on every connected channel every day, plus operator-ready content folders for
channels that aren't auto-publishable yet.

## When to invoke

Use this skill whenever the user says any of:

- "Set up daily marketing for <business>"
- "Onboard <business> into Demandra"
- "I want a content engine that runs every day"
- "Build viral hooks for <industry>"
- "Daily SEO + social cron for my company"
- "Automate posts for <brand>"
- "AI-influencer pipeline for <business>"
- "<Business> needs a content strategy"
- "Adapt the Inlet Move system for <other business>"

If the user wants a one-off post (not a recurring system), use `/marketing-skills`
or `/seo-skills` instead — Demandra is the *daily compounding* system.

## Repository layout

```
demandra-skill/
├── SKILL.md                     ← this file
├── README.md                    ← GitHub-facing intro
├── LICENSE                      ← MIT
├── agents/                      ← the 6 cron agents (templated)
│   ├── 01-seo-sentinel.md
│   ├── 02-content-strategist.md
│   ├── 03-visual-producer.md
│   ├── 04-video-producer.md
│   ├── 05-publisher.md
│   └── 06-performance-analyst.md
├── templates/                   ← reusable building blocks
│   ├── business-profile.template.json
│   ├── brand-lock.template.md
│   ├── viral-hooks.library.md
│   ├── seo-checklist.md
│   ├── content-strategy.template.md
│   ├── publisher-routing.md
│   └── performance-rubric.md
├── playbooks/                   ← operational guides
│   ├── onboarding-new-business.md
│   ├── unconnected-platform-fallback.md
│   ├── viral-hook-selection.md
│   ├── character-locked-influencer.md
│   └── escalation-matrix.md
├── examples/
│   └── inletmove/               ← the reference implementation
│       ├── business-profile.json
│       ├── brand-lock.md
│       └── README.md
└── future/                      ← deferred integrations
    ├── synthesia-integration.md
    ├── openclause-integration.md
    └── chatbot-integration.md
```

## How onboarding works

1. **Read the business profile.** When invoked, ask the user for or read a
   `business-profile.json` matching `templates/business-profile.template.json`.
2. **Generate the brand-lock.** Hydrate `templates/brand-lock.template.md` with
   the business's positioning, banned words, anchor data, character refs (if any).
3. **Detect connected publishers.** Probe Zapier MCP availability. For each platform
   listed in the profile, decide: AUTO-PUBLISH or OPERATOR-FOLDER.
4. **Schedule the 6 cron agents.** Use `mcp__scheduled-tasks__create_scheduled_task`
   to register `<business>-01-seo-sentinel` through `<business>-06-performance-analyst`.
5. **Wire the file structure.** Create `daily-content/<business>/`, `seo-daily/<business>/`,
   `URGENT-SEO-ALERTS-<business>.md`, `URGENT-WIN-ALERTS-<business>.md`.
6. **Pre-flight.** Run each agent once on demand to grant tool permissions.
7. **Live.** First scheduled run fires next morning at 06:00 PT.

The full step-by-step is in `playbooks/onboarding-new-business.md`.

## The 6 agents (universal contract)

Every business runs the same 6 agents. The PROFILE varies; the AGENT logic doesn't.

| # | Agent | When | Reads | Writes |
|---|---|---|---|---|
| 1 | SEO Sentinel | 06:00 PT | `business-profile.json`, prior day's snapshot | `seo-daily/<business>/YYYY-MM-DD.md`, `URGENT-SEO-ALERTS-<business>.md` |
| 2 | Content Strategist | 07:00 PT | profile, yesterday's strategy, `insights-rolling-<business>.md`, viral library | `daily-content/<business>/YYYY-MM-DD-strategy.md` |
| 3 | Visual Producer | 08:00 PT | strategy, brand-lock, character refs | image URL appended to strategy, `YYYY-MM-DD-image.md` |
| 4 | Video Producer | 09:00 PT | strategy, image URL | video URL appended to strategy, `YYYY-MM-DD-video.md` |
| 5 | Publisher | 10:00 PT | strategy, image, video, publisher-routing | `YYYY-MM-DD-published.md` (auto channels) + `daily-content/<business>/<unconnected-platform>/YYYY-MM-DD/` (manual folders) |
| 6 | Performance Analyst | 20:00 PT | yesterday's published URLs | `YYYY-MM-DD-metrics.md`, appends `insights-rolling-<business>.md`, `URGENT-WIN-ALERTS-<business>.md` |

## Connected vs unconnected platforms

The Publisher agent routes content via `templates/publisher-routing.md`:

**AUTO-PUBLISH (Zapier MCP available):**
- YouTube → `youtube_upload_video`
- Facebook Page → `facebook_pages_create_page_video`
- Instagram Business → `instagram_for_business_publish_video`
- (others as Zapier expands)

**OPERATOR-FOLDER (no auto path yet):**
- TikTok → `daily-content/<business>/tiktok/YYYY-MM-DD/`
- LinkedIn (personal) → `daily-content/<business>/linkedin/YYYY-MM-DD/`
- Threads → `daily-content/<business>/threads/YYYY-MM-DD/`
- X/Twitter (without API) → `daily-content/<business>/x/YYYY-MM-DD/`

Each operator-folder contains:
- `caption.md` — keyword-researched, hashtag-loaded copy ready to paste
- `hashtags.txt` — platform-optimal hashtag stack
- `posting-instructions.md` — exact steps + cover-frame timestamp + AI-disclosure toggle
- `media-link.md` — link to the same video/image used by auto-publish channels

See `playbooks/unconnected-platform-fallback.md` for the full pattern.

## Brand-lock enforcement

Every agent loads the business's brand-lock and enforces:
- Page IDs / account IDs (never publish to wrong account)
- Character reference IDs (Higgsfield, ElevenLabs, etc.)
- Banned words list
- Required anchor data points (the company's "$485 number" — a concrete, repeatable proof)
- Service-area geo-fence (for SEO)
- UTM campaign convention

If any agent's output violates the brand-lock, it self-aborts and flags
`URGENT-BRAND-VIOLATION-<business>.md`.

## Reference implementation

The Inlet Move Co. instance is the reference. See `examples/inletmove/` for:
- A fully filled `business-profile.json`
- The hydrated brand-lock
- A README with the live state of all 6 agents

## Future integrations (roadmap)

These are documented in `future/` but not yet wired:
- **Synthesia** — for spokesperson video on the business's website (replaces the AI-influencer in cases where the business has a real founder face)
- **OpenClause** — privacy-policy + ToS + AI-disclosure auto-publishing into the website
- **Chatbot** — connect the daily content + brand-lock to the website chatbot so it speaks in brand voice with the same anchor data points

When a user asks for any of those three, expand the relevant doc into a working
integration; they're stubs awaiting product decisions.

## Pushing to GitHub

After the skill folder is built, the user can publish it:

```bash
cd "C:/Users/smrai/claude-cowork manager/demandra-skill"
git init
git add .
git commit -m "Demandra v1.0 — multi-business marketing OS"
gh repo create cognitiacloud/demandra-marketing-os --public --source . --push
```

Or import as a Cowork plugin via `/plugin install <repo-url>`.

## Quick command cheatsheet

| User says | Demandra does |
|---|---|
| "Onboard Acme Plumbing" | Reads `examples/` for similar industry, asks for missing profile fields, generates Acme's `business-profile.json` + brand-lock, schedules 6 agents |
| "Pause demandra for InletMove" | `mcp__scheduled-tasks__update_scheduled_task` to disable all 6 |
| "What's today's content for InletMove?" | Reads `daily-content/inletmove/2026-MM-DD-strategy.md` |
| "Why did yesterday underperform?" | Reads `YYYY-MM-DD-metrics.md` + `insights-rolling-<business>.md` |
| "Give me TikTok content for today" | Reads `daily-content/<business>/tiktok/YYYY-MM-DD/` and presents the caption |

---

**Demandra philosophy:** Don't run a content factory. Run a daily presence engine
that compounds because the brand-lock makes every post reinforce the same thesis.
Optimize for 3-year compounding, not 30-day spikes.
