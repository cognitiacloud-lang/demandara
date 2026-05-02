# OpenClause Integration (planned, not yet wired)

> Auto-publishes the business's Privacy Policy, Terms of Service, and AI-Disclosure pages to the website, kept in sync with policy templates.

## What it does

Most small businesses have copy-pasted or AI-generated legal pages that get stale fast. OpenClause:
- Generates the 3 standard policy pages from the business profile
- Tracks regulatory changes (GDPR, CCPA, AI disclosure rules) and auto-revises
- Pushes updates to the website via deploy hook
- Logs every revision in a versioned audit trail

## Why it complements Demandra

Demandra is producing AI-generated content daily. AI-disclosure compliance is now
mandatory (FTC, EU AI Act). OpenClause keeps the disclosure page accurate as the
content pipeline evolves — adding new platforms, new character IDs, new
generation models.

## The 3 pages OpenClause produces

1. **Privacy Policy** — pulls from website data collection (forms, cookies, analytics)
2. **Terms of Service** — service-specific (moving company ToS differs from SaaS ToS)
3. **AI Disclosure Page** — lists every AI tool used (Higgsfield, Synthesia, Anthropic), every character (Amelie, Theo), each platform's AI labels

## Trigger points to wire it up

- Business is publishing AI-generated content publicly (Demandra IS doing this)
- Business is in a jurisdiction with active AI disclosure law (EU, California, increasingly more)
- Business has a website with deploy automation

For Inlet Move: should be wired up before scaling content volume.

## Sketch of the wiring

1. **Add to `business-profile.json`:**
   ```json
   "future_integrations": {
     "openclause": {
       "enabled": true,
       "jurisdiction": ["BC-CA", "EU", "CA-US"],
       "deploy_hook": "https://vercel.com/...",
       "ai_tools_used": ["higgsfield-soul-2.0", "higgsfield-veo-3.1-lite", "anthropic-claude"],
       "audit_log_path": "policies/audit-log.md"
     }
   }
   ```

2. **New agent: `agents/08-openclause.md`**
   - Cron: weekly (Sunday 03:00 PT)
   - Pulls latest policy templates
   - Hydrates with business profile + AI tools list
   - Diff against current website pages
   - If changed: deploy + log

3. **Reference brand-lock:**
   - Voice still applies — policies are dry by nature, but they should match brand
     "honest, specific" voice (no legalese padding)

## Required tools (when wiring)

- OpenClause API access
- Website deploy hook
- Versioned policy storage (Git or equivalent)

## Stub status

Not implemented. Recommended priority: HIGH for any business publishing AI content
publicly. Don't expand this stub unless the user explicitly requests it.
