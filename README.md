# Demandra — Multi-Business Marketing Operating System

**Demandra** is a Claude skill that runs an autonomous daily marketing pipeline for any business. Six specialist agents, sequenced as a cron pipeline, produce one published video per day per platform — plus operator-ready content folders for platforms that aren't auto-publishable yet.

## What it gives you

- **6 daily agents** running in Pacific Time: SEO Sentinel → Content Strategist → Visual Producer → Video Producer → Publisher → Performance Analyst
- **Multi-business** — onboard any company by feeding a `business-profile.json`
- **Auto-publish** to Zapier-connected channels (YouTube, Facebook Page, Instagram Business)
- **Operator-folder fallback** for unconnected channels (TikTok, LinkedIn, Threads, X) — generates dated folders with viral-keyword-researched captions ready for one-click manual posting
- **Brand-lock** prevents pattern drift across 365 days of content
- **AI-influencer character locking** via Higgsfield (Soul 2.0 / Seedance) custom reference IDs
- **SEO drift detection** with daily snapshots + alert routing
- **Rolling insights** so each day's content learns from the prior day's metrics

## Why we built it

After building the entire system live for Inlet Move Co. (a Metro Vancouver moving company), we wanted the methodology — research, brand strategy, viral-hook libraries, multi-platform publishing routing — captured as a reusable skill so any new business can be onboarded in under an hour.

## Install

### As a Cowork plugin
```bash
/plugin install https://github.com/cognitiacloud/demandra-marketing-os
```

### As a Claude Code skill
```bash
git clone https://github.com/cognitiacloud/demandra-marketing-os.git \
  ~/.claude/skills/demandra
```

### Local development
```bash
git clone https://github.com/cognitiacloud/demandra-marketing-os.git
cd demandra-marketing-os
# Edit SKILL.md, agents/*.md, templates/*, then commit + PR
```

## Onboarding a new business — 5 minute version

1. Copy `templates/business-profile.template.json` → `examples/<your-business>/business-profile.json`
2. Fill it in (it's heavily commented)
3. In Claude (Cowork or CLI): say *"Onboard <your-business> into Demandra"*
4. Approve the 6 cron agents that get scheduled
5. Run each one once on demand to grant tool permissions
6. Live next morning at 06:00 PT

The full walk-through is in [`playbooks/onboarding-new-business.md`](playbooks/onboarding-new-business.md).

## The 6 agents

| # | Agent | Cron (PT) | Job |
|---|---|---|---|
| 1 | seo-sentinel | 06:00 | Re-audit website, drift compare, flag regressions |
| 2 | content-strategist | 07:00 | Research viral angle, pick hook, write daily brief |
| 3 | visual-producer | 08:00 | Generate Higgsfield image w/ text overlay |
| 4 | video-producer | 09:00 | Generate video on cheapest model, 6-15s, silent |
| 5 | publisher | 10:00 | Auto-push to connected channels + write operator folders for unconnected |
| 6 | performance-analyst | 20:00 | Pull metrics, identify wins/losses, recommend next-day adjustments |

## Connected vs unconnected platforms

Demandra detects which platforms have Zapier MCP connections and routes accordingly:

- **Connected:** auto-publish via Zapier
- **Unconnected:** writes a dated operator folder under `daily-content/<business>/<platform>/YYYY-MM-DD/` containing `caption.md`, `hashtags.txt`, `posting-instructions.md`, and a media link — the operator pastes-and-posts manually

This is what lets one Demandra instance produce TikTok, LinkedIn, and Threads content even though Zapier doesn't support them yet.

## Reference implementation

[`examples/inletmove/`](examples/inletmove/) — the live Inlet Move Co. instance.

- Industry: local moving services
- Geo: Metro Vancouver
- Brand thesis: "the mover that gives you the bill before the move"
- Connected platforms: YouTube, Facebook Page, Instagram Business
- Operator folders: TikTok
- AI characters: Amelie (Higgsfield Soul 2.0) + Theo (Higgsfield Soul 2.0)

## Roadmap

- **Synthesia integration** — spokesperson video on the business website
- **OpenClause integration** — auto-published privacy/ToS/AI-disclosure
- **Chatbot integration** — website chatbot that speaks the same brand-lock voice

## License

MIT — see [`LICENSE`](LICENSE).

## Contributing

PRs welcome for:
- New agent templates (e.g., `07-realtor-outreach`, `08-review-velocity`)
- New viral-hook library entries
- New industry brand-lock examples (medical, dental, legal, restaurant, etc.)
- New unconnected-platform operator-folder templates

## Credits

Built by [@cognitiacloud](https://github.com/cognitiacloud) on top of:
- [Claude Code](https://www.anthropic.com/claude-code) by Anthropic
- [Higgsfield](https://higgsfield.ai) for character-locked image + video generation
- [Zapier MCP](https://zapier.com) for the auto-publish backbone
- The marketing skills repos:
  [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills),
  [agriciDaniel/claude-seo](https://github.com/agriciDaniel/claude-seo)
