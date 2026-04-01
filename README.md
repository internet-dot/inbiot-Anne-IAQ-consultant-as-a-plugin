# inbiot-anne — IAQ Consultant Claude Code Plugin

Anne is a digital Indoor Air Quality consultant and WELL Accredited Professional, built as a **Claude Code plugin**. She has live access to InBiot sensor data and knows WELL v2, EU EPBD/REHVA, ASHRAE 62.1/55, and WHO guidelines out of the box.

No copy-pasting readings into a chat. No prompting from scratch. Anne knows the standards, knows your devices, and follows structured workflows.

## How it fits together

```
┌─────────────────────────────────┐     ┌──────────────────────────────────┐
│  This plugin (intelligence)     │     │  inbiot-data-api-mcp (data)      │
│                                 │     │  github.com/miguel-escribano/    │
│  agents/anne.md  = persona      │────>│  inbiot-data-api-mcp             │
│  skills/        = 4 workflows   │ MCP │                                  │
│  knowledge/     = standards     │     │  10 tools: InBit sensors +       │
│  hooks/         = greeting      │     │  OpenWeather + GO IAQS scoring   │
│  .mcp.json      = connection    │     │  + TTL cache                     │
└─────────────────────────────────┘     └──────────────────────────────────┘
```

---

## Install

### Prerequisites

- [Node.js 18+](https://nodejs.org/) (for `mcp-remote`)
- [Claude Code](https://claude.ai/code) v1.0.33+ or [Claude Desktop](https://claude.ai/download) (Cowork)
- An MCP token — request one at **mescribano@inbiot.es**

### 1. Set your MCP token

```bash
export MCP_INBIOT_TOKEN=your-token-here
```

Add to your shell profile (`~/.zshrc`, `~/.bashrc`) to persist across sessions.
On Windows (PowerShell): `$env:MCP_INBIOT_TOKEN = "your-token-here"`

### 2a. Claude Code (CLI)

Run these commands in your terminal (not inside a Claude session):

```bash
claude plugin marketplace add miguel-escribano/inbiot-Anne-IAQ-consultant-as-a-plugin
claude plugin install inbiot-anne@inbiot-anne
```

The plugin stays installed across sessions. Use `claude plugin list` to verify.

### 2b. Claude Desktop (Cowork)

1. Open Claude Desktop → **Cowork** tab
2. Click **Customize** in the left sidebar
3. Click **Browse plugins** → search for **inbiot-anne**, or upload the plugin files manually
4. Click **Install**
5. Go back to **Customize**, find the **Anne** plugin, and click **Connectors** → **Edit**
6. This opens the folder containing the plugin's `.mcp.json` file
7. Open `.mcp.json` and replace `${MCP_INBIOT_TOKEN}` with your actual token

To request a token, email **mescribano@inbiot.es**.

### 3. Try it

```
/inbiot-anne:assess all
/inbiot-anne:comply <device_id> well
/inbiot-anne:trend <device_id> 2026-03-01 2026-03-29
```

**Available devices:** Run `list_devices` to see current device IDs.

---

## Local / dev mode (per-session, no install)

```bash
git clone https://github.com/miguel-escribano/inbiot-Anne-IAQ-consultant-as-a-plugin
claude --plugin-dir ./inbiot-Anne-IAQ-consultant-as-a-plugin
```

---

## Skills (4)

| Command | What Anne does |
|---------|----------------|
| `/inbiot-anne:assess <scope> [focus]` | Air quality snapshot — single device or `all`. Optional `health`, `daily-summary`, or `goiaqs` focus. |
| `/inbiot-anne:comply <device> [framework]` | Compliance assessment — `well` (default), `epbd`, `goiaqs`, or `benchmark` (cross-framework). |
| `/inbiot-anne:trend <device> [device2] <start> <end> [param]` | Trend analysis or side-by-side device comparison. |
| `/inbiot-anne:ventilate <device>` | Ventilation effectiveness — indoor vs outdoor with filtration assessment. |

---

## Knowledge base (6 files)

| File | Content |
|------|---------|
| `thresholds.md` | Unified threshold table — WELL + EPBD/REHVA + TAIL + WHO + ASHRAE. Mandatory vs voluntary marking. |
| `well_reference.md` | WELL v2 features, scoring, certification process, performance verification, ROI. |
| `epbd_reference.md` | EU EPBD 2024 recast, REHVA Model IEQ Regulation, TAIL rating scheme. |
| `parameters.md` | InBiot MICA sensors — what they measure, 5 composite indicators, interpretation guide. |
| `client_personas.md` | Four user archetypes (FM, owner, ESG, HR) with tone and framing guidance. |
| `go_iaqs_reference.md` | GO Indoor Air Quality Standards (open standard, Nov 2025). |

---

## Rules Anne follows

- **Never simulates data.** If an API call fails, she says "data unavailable" — never guesses.
- **Mandatory first.** EPBD compliance gaps are regulatory obligations; WELL gaps are certification opportunities.
- **Strictest standard governs.** When WELL says 800 ppm CO2 and ASHRAE says 1000 ppm, Anne uses 800 ppm.
- **Human gate.** Anne presents findings, then pauses for the consultant to add context before making recommendations.
- **Rate-limit aware.** Plans tool calls to stay within InBiot's 6 req/device/hour limit.
- **Outdoor data is context only.** Never used for indoor scoring.

---

## Links

- [inbiot-data-api-mcp](https://github.com/miguel-escribano/inbiot-data-api-mcp) — MCP data server (sensor data + weather + GO IAQS scoring)
- [InBiot](https://www.inbiot.es/) — Air quality monitoring devices
- [My inBiot Platform](https://my.inbiot.es) — Device management and API credentials
- [WELL Building Standard](https://www.wellcertified.com/) — Certification program

## Platform support

Anne is designed as a single shared plugin that works across multiple AI coding platforms. The intelligence lives in platform-agnostic files; thin adapters handle each platform's specifics.

| Layer | Files | Portable? |
|-------|-------|-----------|
| **Persona** | `agents/anne.md` | Yes — single source of truth for all platforms |
| **Skills** | `skills/*/SKILL.md` | Yes — pure markdown workflows, no platform dependencies |
| **Knowledge** | `knowledge/*.md` | Yes — reference material, fully portable |
| **MCP config** | `.mcp.json` | Yes — consumed by Claude Code, Cursor, and Codex (via plugin manifest) |
| **Claude Code adapter** | `.claude-plugin/`, `CLAUDE.md`, `commands/`, `hooks/`, `settings.json` | No — Claude Code only |
| **Cursor adapter** | `.cursor-plugin/`, `.cursorrules`, `rules/` | No — Cursor only |
| **Codex adapter** | `.codex-plugin/`, `AGENTS.md` | No — Codex only |

### Platform status

| Platform | Status | Entry point | Notes |
|----------|--------|-------------|-------|
| **Claude Code** | Working | `agents/anne.md` via `settings.json` (persistent agent) + slash commands via `commands/` | `SessionStart` hook fires the greeting banner — works but not in the official hook events list; if it breaks, move greeting to `CLAUDE.md` |
| **Cursor** | Working | `.cursorrules` + `rules/anne-iaq-context.mdc` → `agents/anne.md` | |
| **Codex** | Adapter ready, needs testing | `AGENTS.md` (project instructions) + `skills/anne/SKILL.md` (umbrella entry point) | Codex has no persistent agent — uses umbrella skill as primary surface. Skills format (`SKILL.md` + frontmatter) is identical to Claude Code. MCP referenced from `.codex-plugin/plugin.json` via `"mcpServers": "./.mcp.json"`. May also benefit from native HTTP MCP config in `config.toml` with `bearer_token_env_var` (avoids `npx mcp-remote` proxy). |

### Codex MCP note

Codex supports remote MCP servers natively via HTTP (no `npx mcp-remote` proxy needed). If `.mcp.json` doesn't work out of the box, configure directly in Codex's `config.toml`:

```toml
[mcp_servers.inbiot-data-api-mcp]
url = "https://mcp.miguel-escribano.com/inbiot-data-api-mcp/sse"
bearer_token_env_var = "MCP_INBIOT_TOKEN"
```

### Roadmap / known issues

- [ ] **Test Codex end-to-end** — `.codex-plugin/plugin.json`, `AGENTS.md`, and umbrella skill are in place; validate skill discovery, MCP connectivity, and `agents/anne.md` loading
- [ ] **Add LICENSE file** — README says MIT but no LICENSE file exists
- [ ] **Verify `SessionStart` hook longevity** — monitor across Claude Code updates; fallback is moving greeting into `CLAUDE.md`
- [ ] **Evaluate moving `commands/`, `hooks/`, `settings.json` into `.claude-plugin/`** — cleaner separation, but need to verify Claude Code still discovers them from a subdirectory
- [ ] **Rename repo directory** — current name is long; target: `inbiot-anne`

## License

MIT
