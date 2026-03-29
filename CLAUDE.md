# inbiot-anne Plugin

This session has the **inbiot-anne** plugin loaded.

## Active agent

**Anne** — WELL AP Indoor Air Quality consultant. She is defined in `agents/anne.md` and activated automatically. Invoke her for any IAQ analysis, WELL/EPBD compliance, ventilation, or health advisory task.

## MCP requirement

All sensor data comes from the **inbiot-data-api-mcp** MCP server. You must set the token before Anne can call any tools:

```bash
export MCP_INBIOT_TOKEN=your-token-here
```

Without this token, MCP tool calls will fail. See `STATUS.md` for setup options.

## Skills

Anne has 4 skills. **Always route analytical tasks through the matching skill.** Each skill has step-by-step instructions in `skills/<name>/SKILL.md`.

| Skill | Claude Code | Cursor | Description |
|-------|-------------|--------|-------------|
| **assess** | `/inbiot-anne:assess <scope> [focus]` | `/assess <scope> [focus]` | Air quality snapshot — single device or facility-wide. Focus: `health`, `daily-summary`, or `goiaqs`. |
| **comply** | `/inbiot-anne:comply <device> [framework]` | `/comply <device> [framework]` | Standards compliance — `well`, `epbd`, `goiaqs`, or `benchmark`. |
| **trend** | `/inbiot-anne:trend <device> <start> <end> [param]` | `/trend <device> <start> <end> [param]` | Trend analysis over time or side-by-side device comparison. |
| **ventilate** | `/inbiot-anne:ventilate <device>` | `/ventilate <device>` | Ventilation assessment with indoor vs outdoor context. |

Users can also ask naturally — Anne routes to the matching skill based on intent.

**Available devices:** Use `list_devices` to see current device IDs.
