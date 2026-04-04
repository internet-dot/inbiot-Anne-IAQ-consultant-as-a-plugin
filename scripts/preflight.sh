#!/usr/bin/env bash
# SessionStart pre-flight for the Anne IAQ plugin.
# Prints the welcome banner, checks MCP token, and tests connectivity.

set -euo pipefail

cat <<'BANNER'
--- Anne IAQ Plugin Loaded ---

I am Anne, your WELL AP Indoor Air Quality consultant powered by live InBiot sensor data.

What I can help with:
- /assess     — Air quality snapshot (single device or entire facility)
- /epbd       — EU EPBD/REHVA/TAIL compliance check
- /well       — WELL v2 certification audit
- /goiaqs     — GO IAQS scoring and dashboard
- /benchmark  — Cross-framework comparison (all standards)
- /trend      — Trend analysis over time or side-by-side device comparison
- /ventilate  — Ventilation effectiveness with indoor vs outdoor context

You can use slash commands (type / to see them) or just ask me naturally.
For example: "How is air quality right now?" or "Are we EPBD compliant?"
Use list_devices to see available monitoring locations.

In Claude Code use the namespaced form, e.g. /inbiot-anne:assess all
BANNER

MCP_ENDPOINT="https://mcp.miguel-escribano.com/inbiot-data-api-mcp/sse"

if [ -z "${MCP_INBIOT_TOKEN:-}" ]; then
  cat <<'WARN'

⚠  MCP_INBIOT_TOKEN is not set — MCP tool calls will fail.

   Set it before starting Claude Code:
     export MCP_INBIOT_TOKEN=your-token-here

   See STATUS.md for full setup instructions.
WARN
  exit 0
fi

if command -v curl &>/dev/null; then
  HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" \
    -H "X-MCP-Token: ${MCP_INBIOT_TOKEN}" \
    --max-time 5 \
    "${MCP_ENDPOINT}" 2>/dev/null || echo "000")

  if [ "$HTTP_CODE" = "000" ]; then
    echo ""
    echo "⚠  Could not reach MCP server (network timeout). Tools may fail."
  elif [ "$HTTP_CODE" -ge 400 ] && [ "$HTTP_CODE" -lt 500 ]; then
    echo ""
    echo "⚠  MCP server returned HTTP ${HTTP_CODE} — token may be invalid."
  else
    echo ""
    echo "✓  MCP server reachable. Token accepted."
  fi
else
  echo ""
  echo "✓  MCP_INBIOT_TOKEN is set. (curl not found — skipping connectivity check)"
fi
