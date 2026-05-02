# Brand Lock — `{{display_name}}`

> Hydrated from `business-profile.json` during onboarding. **Every agent reads this before producing output.** Any output that violates the lock self-aborts and writes `URGENT-BRAND-VIOLATION-{{business_id}}.md`.

## Identity

| | |
|---|---|
| Business | `{{business_legal_name}}` |
| Display name | `{{display_name}}` |
| Industry | `{{industry}}` |
| Founded | `{{founded}}` |
| Domain | `{{website.domain}}` |

## Account locks (NEVER publish to wrong account)

| Channel | ID / Handle |
|---|---|
| Facebook Page | `{{publishers.facebook_page.page_id}}` ({{publishers.facebook_page.page_name}}) |
| Instagram Business | `{{publishers.instagram_business.ig_user_id}}` ({{publishers.instagram_business.handle}}) |
| YouTube channel | `{{publishers.youtube_shorts.channel_id}}` |
| TikTok handle | {{publishers.tiktok.handle}} (operator-folder mode) |

## Character locks (Higgsfield reference IDs)

| Character | ID | Persona | Wardrobe |
|---|---|---|---|
{{#each characters}}| {{name}} | `{{soul_id}}` | {{persona}} | {{wardrobe}} |
{{/each}}

## The thesis (every post must reinforce this)

> **{{brand.thesis}}**

Wedge: {{brand.wedge}}

## The anchor data point (use it. don't drift from it.)

> **{{brand.anchor_data_point}}**

This number repeats. Every viewer who scrolls past us 30 days in a row should remember this number. Don't replace it with a similar number for variety — that defeats the compounding.

## Pricing facts (only these are true)

- `${{pricing_facts.hourly_rate_cad}}/hr` ({{pricing_facts.team_size}})
- `${{pricing_facts.minimum_charge_cad}}` minimum
- Target overage cap: under `{{pricing_facts.overage_cap_target_pct}}%`

## Service area (geo-fence for SEO + content)

{{#each geography.service_area}}{{this}}, {{/each}}

## Visual identity

| | |
|---|---|
| Primary color | `{{brand.primary_color}}` |
| Background / cream | `{{brand.secondary_color}}` |
| Serif | {{brand.type_serif}} |
| Sans | {{brand.type_sans}} |
| Wordmark | {{brand.wordmark_treatment}} |

## Voice attributes

{{#each brand.voice_attributes}}- {{this}}
{{/each}}

## Banned words (REJECTED if any agent's output contains these)

{{#each banned_words}}- ~~{{this}}~~
{{/each}}

## Anti-AI tells (visual producer enforces)

{{#each viral_strategy.anti_ai_tells}}- {{this}}
{{/each}}

## UTM convention (publisher enforces)

`utm_campaign={{utm_convention.campaign_format}}`

| Source | Value |
|---|---|
{{#each utm_convention.source_per_platform}}| {{@key}} | `{{this}}` |
{{/each}}

Default landing URL: `{{utm_convention.default_landing_url}}`

---

**Enforcement:** Every agent that produces text-or-visual output runs a final
brand-lock check before writing files. Violations are not "fixed silently"; they
are flagged so the founder can see the drift attempt.
