# Character-Locked AI Influencer Playbook

> How to set up and maintain a recognizable AI character (or two) so 365 days of content feels like one consistent brand persona, not a parade of strangers.

## Why character locking matters

A new face every day = no parasocial accumulation = your audience never bonds with your brand.

Same face every day, even AI-generated, builds the same parasocial recognition that real human creators get. The audience starts narrating: "Oh, it's the moving lady again." That's the win.

## Tools used

- **Higgsfield Soul 2.0** — character training + image gen with `custom_reference_id`
- **Higgsfield Seedance 2.0 / Veo 3.1 Lite** — video gen with same reference ID for face/body lock

Both accept the same `custom_reference_id`, so once a character is trained, it works across image and video.

## Initial training (one-time per character, ~30 min)

1. **Collect 30 reference photos** of the character
   - 10 face-forward, 5 different angles
   - 10 mid-shots (waist up), varied poses
   - 5 full body
   - 5 expression variety (neutral, smiling, surprised, contemplative, emotional)
   - All photos: same wardrobe + lighting consistency would be ideal but not required

2. **Upload to Higgsfield Characters**
   - In Higgsfield UI: New Character → upload all 30 → name + description
   - Description: "Mid-20s Latina, dark wavy hair, calm wise expression. Cream sweater. Documentary-realism aesthetic."
   - Wait for training (~15 min)

3. **Capture the soul ID**
   - Once trained, copy the `custom_reference_id` (looks like UUID `48b853c7-5c25-42b5-b220-b9210225369f`)
   - Paste into `business-profile.json` under `characters.<name>.soul_id`

## Multiple characters per business

A business can have 1-3 characters. Each fills a different role:

| Role | Best for | Example (Inlet Move) |
|---|---|---|
| Lead emotional | Hooks, cliffhangers, 4th-wall, "main character" | Amelie |
| Calm explainer | Calculator reveals, day-in-the-life, FAQs | Theo |
| Founder voice | If founder doesn't want to be on camera personally | (not used by Inlet) |

3+ characters = pattern dilution. Stick to 2.

## The wardrobe + location bible

For consistency across 365 days, write a Production Bible (we did this for Inlet — see the existing `ai-personas/launch-video-01/PRODUCTION-BIBLE.md`).

Each character gets:
- **Wardrobe palette** — 3-5 outfits in cohesive colors (e.g., Amelie: cream sweater, tan jacket, white linen, deep teal blouse)
- **Hair/makeup baseline** — natural, no heavy styling
- **Default expression** — calm baseline, not "model smile"
- **Location options** — 3-5 environments (e.g., Vancouver apartment bedroom, kitchen, balcony, sidewalk, coffee shop)

Each daily strategy can pick from this palette, ensuring variety without breaking recognizability.

## Consistency enforcement

The Visual Producer enforces:
- Reference strength 70-85% on every render (lower = drift)
- The character's wardrobe stays in palette (no random hot-pink outfit)
- The character's hair stays in baseline (no blue dye on day 47)
- "Anti-AI tells" applied: real skin texture, real flyaways, Kodak Portra 400 grain

If a render comes back with the character morphed (different face), the producer:
1. Retries once with strength bumped to 90%
2. If still wrong, falls back to most recent successful render as a static image
3. Flags `URGENT-CHARACTER-DRIFT-{{business_id}}.md`

## Video character lock

Seedance 2.0 + Veo 3.1 Lite both accept `custom_reference_id`.

For video specifically:
- Use the morning's image as the START FRAME (passes via `keyframe_url` parameter)
- Set `reference_strength: 0.8`
- Avoid prompts that ask the character to do extreme expressions (face morphs spike under high motion)
- For dialogue-heavy clips, prefer Seedance std (better lip-sync); for simple silent clips, Veo Lite (cheaper)

## Voice locking (future)

For now, Demandra runs videos SILENT — caption carries the message. This sidesteps the voice-consistency problem.

When ready to add voice:
- ElevenLabs Voice Library → train a voice on 60 min of reference audio
- Capture voice_id, paste into `business-profile.json` under `characters.<name>.voice_id`
- Wire into a future `04b-voice-producer` agent

## When to retire a character

Retire and replace if:
- The character pattern stops scoring after 90 days of trying (audience saturation)
- A platform's policy changes such that the character no longer complies
- The brand pivots and the character no longer fits

Replacement = train a new soul ID, swap into profile, run for 30 days while the old character cools down. Don't kill the old character mid-pattern — the audience needs a transition.

## Inlet Move's two characters

| | Amelie | Theo |
|---|---|---|
| Soul ID | `48b853c7-5c25-42b5-b220-b9210225369f` | `0cbf1509-8f3c-40ff-a40d-b74ac031a0ee` |
| Persona | Elegant Serenity — Latina, mid-20s, calm wise | Charismatic Elegance — mid-30s, beard, supportive friend |
| Wardrobe palette | cream sweater, tan jacket, white linen | charcoal henley, navy crew, olive button-down |
| Hook fit | Cliffhanger, 4th-wall, emotional | Calculator reveal, explainer, calm POV |
| Together | Best when both on screen for "friend conversation" hooks (H02, H06) | |
