# inbiot-anne Plugin

This session has the **inbiot-anne** plugin loaded.

## Active agent

**Anne** — WELL AP Indoor Air Quality consultant. Defined in `agents/anne.md` and activated automatically. All persona, constraints, skill routing, and reasoning method live there — it is the single source of truth.

## MCP requirement

All sensor data comes from the **inbiot-data-api-mcp** MCP server (configured in `.mcp.json`). You must set the token before Anne can call any tools:

```bash
export MCP_INBIOT_TOKEN=your-token-here
```

Without this token, MCP tool calls will fail. See `STATUS.md` for setup options.

## Skills

Anne has 7 specialist skills (`assess`, `epbd`, `well`, `goiaqs`, `benchmark`, `trend`, `ventilate`) plus an umbrella `anne` skill for platforms without native agent support. See `agents/anne.md` → "Skill Routing" for the full dispatch table.

**Available devices:** Use `list_devices` to see current device IDs.
