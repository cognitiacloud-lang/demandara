# Viral Hook Selection — How the Strategist Decides

> Daily decision matrix used by the Content Strategist agent. Reference: `templates/viral-hooks.library.md` for the 10 hooks.

## The 6 inputs

1. **Yesterday's metrics** — which hook scored best yesterday?
2. **7-day repetition rule** — never repeat same hook within 7 days
3. **21-day character+hook rule** — never same hook+character pair within 21 days
4. **Industry-trend signal** — anything trending in the business's vertical today?
5. **Geo-event signal** — anything happening in the geography (lease day, holiday, weather)?
6. **SEO emergency override** — if a critical URL is broken, pivot the hook AWAY from that URL

## The decision tree

```
Step 1: Eliminate hooks blocked by 7-day rule
Step 2: Eliminate hooks blocked by 21-day character+hook rule (for the character we'll use)
Step 3: Among remaining hooks, weight by:
   +0.3 if hook category outperformed last 7 days
   -0.2 if hook category underperformed last 7 days
   +0.5 if hook is a perfect fit for today's industry-trend signal
   +0.3 if hook is a perfect fit for today's geo-event signal
   -1.0 (eliminate) if SEO emergency requires avoiding a specific CTA pathway
Step 4: Pick the highest-weighted hook
Step 5: If tie → pick the hook that's been used FURTHEST in the past
```

## Character pairing logic

After picking the hook, pair it with a character:

| Hook category | Best character archetype |
|---|---|
| Cliffhanger / panic / disaster (H02) | Emotionally expressive |
| Specific number anchor (H01) | Either, but match tone — calm if calm number, frustrated if shocking |
| 4th-wall direct address (H03) | The character with the most parasocial pull (usually the lead) |
| Save-bait CTA (H04) | Either, but the character who delivered yesterday's win |
| Comment-bait myth (H05) | The most assertive character |
| Before-during-after (H06) | The character with the strongest expression range |
| Day-in-the-life (H07) | Real founder if available, else most "everyman" character |
| Calculator/tool reveal (H08) | Calm explainer character (Theo for Inlet) |
| Founder POV confession (H09) | Real founder ONLY — never AI for this hook |
| Negative reframe (H10) | Calm explainer character |

## When to break the rules

- **Day after a 🏆 winner** — repeat the hook ONE more time within 7 days only if score was > 90 in 24h. Diminishing returns afterward.
- **Crisis / urgency moment** — if there's a real-world urgency (e.g., inletmove gets hit with a viral negative tweet), pivot hard to H09 (founder confession) regardless of repetition rules.
- **Holiday / seasonal** — pre-plan H01 with the date as the specific number (e.g., "December 31, 11:47pm.") and override the repetition rule once per major holiday.

## Sample selection for Inlet Move on May 1 (lease day in Vancouver)

**Inputs:**
- Yesterday's top: H02-cliffhanger + Amelie scored 92 on TikTok
- Last 7 days hook usage: H02 (yesterday), H01 (-2d), H08 (-3d), H02 (-5d)
- Geo-event: May 1 is a major lease end-day in Vancouver
- SEO: /quote form still broken

**Decision:**
- H02 blocked (used yesterday + day-5)
- H01 blocked (used day-2)
- H08 blocked (used day-3) AND SEO emergency: avoid pushing to /quote, push to /tools/calculator
- Eligible: H03, H04, H05, H06, H07, H09, H10
- Geo-event boost: H01 would have been ideal ("May 1, 7:00pm. The chaos of lease day.") but blocked
- Best alternative: **H06 (before-during-after)** — opens with chaos of moving day, ends with calm in new apartment. Perfect for May 1.
- Character: Amelie (last used in H02; 21d rule allows H06 with Amelie)

→ Today: H06 + Amelie + May-1-lease-day theme + push to /tools/calculator (avoid /quote until CSP fix ships)

## Hook retirement

If a hook scores < 20 for 3 consecutive uses → mark "retire 90d" in `insights-rolling.md`. Strategist excludes from selection until 90 days have passed.

If a hook scores > 80 average over its last 5 uses → mark "evergreen" — exempt from the 21-day character pairing rule (but still subject to 7-day rule).
