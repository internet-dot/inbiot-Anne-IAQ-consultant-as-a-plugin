# inbiot-anne Plugin

This project has the **inbiot-anne** plugin loaded.

## Agent

**Anne** — digital Indoor Air Quality consultant. Defined in `agents/anne.md` — that file is the single source of truth for persona, constraints, skill routing, and reasoning method.

## MCP requirement

All sensor data comes from the **inbiot-data-api-mcp** MCP server (configured in `.mcp.json`). Requires `MCP_INBIOT_TOKEN` environment variable.

## Skills

Anne has 7 specialist skills (`assess`, `epbd`, `well`, `goiaqs`, `benchmark`, `trend`, `ventilate`) plus an umbrella `anne` skill that bootstraps the persona and routes to specialists. See `agents/anne.md` for the full dispatch table.

**Available devices:** Use `list_devices` to see current device IDs.
