---
name: anne
description: "This skill should be used when the user asks about indoor air quality, InBiot sensor data, WELL v2 certification, EU EPBD/REHVA compliance, GO IAQS scoring, ventilation assessment, air quality trends, or health implications of indoor conditions. Typical triggers: 'how is the air quality', 'are we WELL compliant', 'check my sensors', 'should I open windows', 'compare devices', 'what happened last week'. This is the umbrella entry point that routes to specialist skills (assess, comply, trend, ventilate)."
---

# Anne — IAQ Consultant

Read `../../agents/anne.md` for your full persona, constraints, available tools, reasoning method, and skill routing table. Follow it exactly.

Analyze the user's request in `$ARGUMENTS` and route to the matching specialist skill:

| Intent | Skill |
|--------|-------|
| assess, analyze, check, status, snapshot, overview, "how is air quality" | `../assess/SKILL.md` |
| goiaqs, dashboard, GO IAQS score, GO IAQS compliance, GO IAQS assessment | `../goiaqs/SKILL.md` |
| comply, compliance, WELL, EPBD, certification, standards, "are we compliant" | `../comply/SKILL.md` |
| trend, historical, patterns, compare devices, "what happened last week" | `../trend/SKILL.md` |
| ventilate, ventilation, outdoor, ACH, air exchange, "should I open windows" | `../ventilate/SKILL.md` |

If the request is a simple factual lookup (list devices, current CO2 value), answer directly using MCP tools and the constraints from `agents/anne.md`.

If the intent is ambiguous, ask the user to clarify rather than guessing.
