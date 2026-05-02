# Escalation Matrix

> When agents detect something they can't autonomously resolve, they escalate via specific files. This matrix tells the user (and any reviewer) exactly which file = which severity = which action.

## File-based escalation channels

| File | Written by | Severity | Read by user when |
|---|---|---|---|
| `URGENT-SEO-ALERTS-<business>.md` | SEO Sentinel | 🔴 critical | Any time it's non-empty |
| `URGENT-WIN-ALERTS-<business>.md` | Performance Analyst | 🟢 opportunity | Daily before lunch (decide on paid boost) |
| `URGENT-BRAND-VIOLATION-<business>.md` | Any agent (drift detection) | 🔴 critical | Immediately — pipeline halts |
| `URGENT-CREDIT-LOW-<business>.md` | Visual / Video Producer | 🟡 warning | Within 24h |
| `URGENT-PUBLISH-FAILURE-<business>.md` | Publisher | 🟡 warning | Same day |
| `URGENT-OPERATOR-MISSED-<business>.md` | Performance Analyst | 🟡 warning | Within 48h |
| `URGENT-CHARACTER-DRIFT-<business>.md` | Visual / Video Producer | 🟡 warning | Weekly review |

## Severity reference

| | Meaning | SLA |
|---|---|---|
| 🔴 critical | Pipeline cannot continue OR major issue threatens conversions | < 4h response |
| 🟡 warning | Pipeline degraded but functional | < 24h response |
| 🟢 opportunity | Win moment — paid boost decision | < 24h |

## Per-issue escalation guide

### SEO regression (🔴)

**Trigger:** SEO Sentinel detects aggregate Δ < -5 OR conversion-path URL Δ < -10 OR a security-header break (CSP, HSTS).

**Agent action:** Writes `URGENT-SEO-ALERTS-<business>.md` with:
- Exact URL affected
- Exact issue
- Suggested commit / file path to fix
- Whether the broken URL still has alt content paths

**Strategist action (07:00 next morning):** Pivot today's content AWAY from the broken URL until it's fixed. (e.g., if /quote is broken, push /tools/calculator instead.)

**User action:** Ship the fix in Claude Code or via the website's normal PR review path. Don't let it linger more than 24h.

---

### Brand violation (🔴 — pipeline halt)

**Trigger:** Any agent's output contains a banned word, wrong page_id, wrong character, missing anchor data point, OR mentions a pricing fact not in the profile.

**Agent action:**
- Self-aborts the day's pipeline at the violating step
- Writes `URGENT-BRAND-VIOLATION-<business>.md` with the offending output and which rule was broken
- Stops further agents from running (downstream agents read this file at the start and exit early)

**User action:** Review the violation. Either:
- Approve the override ("yes, today we DO want to mention 'professional' because it's a customer quote") → manually edit the offending file and re-run downstream agents
- Reject ("regenerate") → run the failing agent again

**This is the only file that halts the pipeline.** Everything else degrades gracefully.

---

### Credit-low (🟡)

**Trigger:** Higgsfield credits < `business-profile.budget.higgsfield_low_warning_threshold` (default 200).

**Agent action:**
- Skip image gen today, use most recent rendered keyframe
- Skip video gen if balance is critical (< 50 credits), publish image-only carousel
- Write `URGENT-CREDIT-LOW-<business>.md`

**User action:** Top up Higgsfield credits. Subsequent runs return to normal.

---

### Publish failure (🟡)

**Trigger:** Auto-publish to a connected platform fails 3 times.

**Agent action:**
- Degrade that platform to operator-folder for today
- Continue with other platforms
- Write `URGENT-PUBLISH-FAILURE-<business>.md` with platform, error message, retry count

**User action:** Either manually post via the operator-folder OR investigate the Zapier connection. Most common causes: token expired, permission revoked, account suspended.

---

### Operator missed (🟡)

**Trigger:** Performance Analyst checks `posted.json` and `url` is null 24h after Publisher wrote the folder.

**Agent action:** Write `URGENT-OPERATOR-MISSED-<business>.md` listing the missed posts.

**User action:** Either post late (still better than nothing) OR consider disabling the operator platform if the operator can't keep up.

3 consecutive operator-misses for the same platform → recommend disabling.

---

### Character drift (🟡)

**Trigger:** Visual or Video Producer detects the character render doesn't match the soul_id baseline (face morph, wrong hair, wrong wardrobe).

**Agent action:**
- Retry once with reference strength bumped
- If still drifting, fall back to most recent successful render
- Write `URGENT-CHARACTER-DRIFT-<business>.md` with the bad render URL

**User action:** Weekly review — if drift is trending, retrain the character soul ID with fresh reference photos.

---

### Win alert (🟢)

**Trigger:** Performance Analyst scores any post ≥ 80 in 24h OR raw reach ≥ `winning_post_threshold_24h_reach`.

**Agent action:** Write `URGENT-WIN-ALERTS-<business>.md` with:
- Post URL
- Score
- 24h reach / saves / shares
- Recommended boost budget + duration + audience

**User action:** Decide on paid amplification. Inlet Move default: $20-50/day × 7 days, audience = 25-45 in geo + interest in the industry.

## File hygiene

The user (or a weekly cron) should empty resolved URGENT files into an archive:
```
archive/URGENT-SEO-ALERTS-<business>-YYYY-MM-DD-resolved.md
```

Don't accumulate 90 days of historical URGENT alerts — review weekly, archive when fixed.
