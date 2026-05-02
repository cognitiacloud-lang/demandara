# Chatbot Integration (planned, not yet wired)

> Connect the website chatbot to the Demandra brand-lock so it speaks in brand voice with the same anchor data points.

## What it does

Most small-business website chatbots are out-of-the-box ChatGPT wrappers. They:
- Use generic marketing voice
- Don't know the business's actual pricing
- Make up answers when asked specifics
- Drift from the brand thesis daily

A Demandra-aware chatbot:
- Loads `business-profile.json` and `brand-lock.md` at session start
- Refuses to answer outside the service area (geo-fence)
- Always cites the anchor data point ("$485 last week...") when discussing price
- Uses the banned-words list as a hard filter
- Routes to the calculator URL or quote URL based on intent (not "click here", but a contextual recommendation)
- Responds in the configured voice attributes (honest, specific, calm, anti-marketing-speak)

## Why it complements Demandra

Demandra creates traffic via daily content. The chatbot converts that traffic. If
the chatbot voice diverges from the social voice, the visitor's bond breaks. Same
brand-lock end-to-end = continuous trust accumulation.

## Trigger points to wire it up

- Business gets > 100 website visits/day from Demandra content
- Business wants to capture leads outside business hours
- Business has clear FAQ patterns (price, area, timeline) that get asked repeatedly

## Sketch of the wiring

1. **Add to `business-profile.json`:**
   ```json
   "future_integrations": {
     "chatbot": {
       "enabled": true,
       "platform": "voiceflow | crisp | intercom | custom",
       "lead_capture_endpoint": "https://api.inletmove.ca/leads",
       "after_hours_routing": "calendly_slot",
       "off-topic_handling": "decline-politely-redirect-to-calculator"
     }
   }
   ```

2. **System prompt template (chatbot reads this at session start):**
   ```
   You are the assistant for {{display_name}}.

   Brand thesis: {{brand.thesis}}
   Wedge: {{brand.wedge}}
   Anchor data point: {{brand.anchor_data_point}}
   Voice: {{brand.voice_attributes}}

   Pricing facts (only these are true):
   - {{pricing_facts}}

   Service area:
   - {{geography.service_area}}

   Banned words (NEVER use):
   - {{banned_words}}

   When asked about price, always include the anchor data point.
   When asked about service outside {{geography.service_area}}, decline politely.
   When asked off-topic questions, decline and redirect to calculator URL.

   Lead capture: when user is ready, capture name + email + estimated move size + date,
   POST to lead_capture_endpoint.
   ```

3. **No new agent required** — the chatbot pulls the same files Demandra agents read.

4. **Daily sync:** when Performance Analyst runs, append "trending FAQ" patterns
   from the chatbot's transcript log to `insights-rolling.md`. Strategist
   incorporates these into next day's content.

## Required tools (when wiring)

- Chatbot platform with API for system-prompt injection
- Lead capture endpoint on the website (CRM or DB)
- Transcript export for the Performance Analyst's daily insight extraction

## Stub status

Not implemented. Recommended priority: MEDIUM — wire after Demandra has been live
30 days and content volume is producing meaningful traffic. Don't expand this
stub unless the user explicitly requests it.
