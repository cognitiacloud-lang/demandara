# Synthesia Integration (planned, not yet wired)

> Adds a real-spokesperson video to the business website's hero section, generated and refreshed via Synthesia.

## What it does

For businesses where the founder doesn't want to be the AI Amelie/Theo persona but DOES want a face on the homepage:
- Synthesia generates a 30-60 second spokesperson video using a custom avatar trained on the founder
- The video updates monthly with the latest brand thesis + anchor data point
- Embedded on the website hero section
- Same `business-profile.json` brand-lock applies

## Why it complements Demandra

Demandra runs the daily social-media presence. Synthesia runs the always-there
spokesperson on the website. Together: the audience encounters the brand on social
(Amelie/Theo), then lands on the website and sees the founder (Synthesia avatar) —
two-touchpoint trust accumulation.

## Trigger points to wire it up

When to expand this into a working integration:
- Business has a founder willing to do 60-90 min of training video
- Business wants website conversion rate > 3% (spokesperson video lifts it)
- Business has budget for Synthesia subscription (~$30/month)

## Sketch of the wiring

1. **Add to `business-profile.json`:**
   ```json
   "future_integrations": {
     "synthesia": {
       "enabled": true,
       "avatar_id": "<synthesia avatar ID>",
       "voice_id": "<synthesia voice ID>",
       "embed_location": "hero",
       "refresh_cadence": "monthly"
     }
   }
   ```

2. **New agent: `agents/07-synthesia-spokesperson.md`**
   - Cron: monthly (1st of month, 06:00 PT)
   - Generates a 60s script from brand thesis + current anchor data point
   - Calls Synthesia API to render
   - Pushes to website's `/public/hero-video.mp4`
   - Triggers website redeploy (Vercel webhook)

3. **Reference brand-lock:**
   - Same banned-words list applies to script
   - Same anchor data point requirement
   - Same voice attributes

## Required tools (when wiring)

- Synthesia API access
- Website deploy hook (Vercel, Netlify, etc.)
- Storage for the rendered video

## Stub status

Not implemented. Documented here so the wiring path is obvious when the user is
ready. Don't expand this stub unless the user explicitly requests Synthesia
integration.
