# inbiot-anne — IAQ Consultant Plugin

Anne is a digital Indoor Air Quality consultant and WELL Accredited Professional, built as a **cross-platform AI plugin** for Claude Code, Cursor, and Codex. She has live access to InBiot sensor data, CO2 forecasting via Chronos-2, and knows WELL v2, EU EPBD/REHVA, ASHRAE 62.1/55, and WHO guidelines out of the box.

No copy-pasting readings into a chat. No prompting from scratch. Anne knows the standards, knows your devices, and follows structured workflows.

## How it fits together

```
┌─────────────────────────────────┐     ┌──────────────────────────────────┐
│  This plugin (intelligence)     │     │  inbiot-data-api-mcp (data)      │
│                                 │     │  github.com/miguel-escribano/    │
│  agents/anne.md  = persona      │────>│  inbiot-data-api-mcp             │
│  skills/        = 8 workflows   │ MCP │                                  │
│  knowledge/     = standards     │     │  14 tools: InBiot sensors +      │
│  .mcp.json      = connection    │     │  OpenWeather + GO IAQS scoring   │
│                                 │     │  + CO2 forecasting + TTL cache   │
└─────────────────────────────────┘     └──────────────────────────────────┘
```

---

## Install

### Prerequisites

- An MCP token — request one at **mescribano@inbiot.es**
- [Node.js 18+](https://nodejs.org/) (for `mcp-remote` — Claude Code and Cursor only; Codex connects natively via HTTP)

### 1. Set your MCP token

```bash
export MCP_INBIOT_TOKEN=your-token-here
```

Add to your shell profile (`~/.zshrc`, `~/.bashrc`) to persist across sessions.
On Windows (PowerShell): `$env:MCP_INBIOT_TOKEN = "your-token-here"`

### 2a. Claude Code (CLI)

```bash
claude plugin marketplace add miguel-escribano/inbiot-Anne-IAQ-consultant-as-a-plugin
claude plugin install inbiot-anne@inbiot-anne
```

The plugin stays installed across sessions. Use `claude plugin list` to verify.

Also works with Claude Desktop (Cowork): **Browse plugins** → search **inbiot-anne** → **Install** → edit `.mcp.json` to add your token.

### 2b. Codex

Install from GitHub in Codex or clone the repo and open it locally. The plugin is discovered via `.codex-plugin/plugin.json`. Codex reads `AGENTS.md` for project instructions and discovers skills from `skills/`.

If Codex doesn't pick up `.mcp.json` automatically, add the MCP server to your `~/.codex/config.toml`:

```toml
[mcp_servers.inbiot-data-api-mcp]
url = "https://mcp.miguel-escribano.com/inbiot-data-api-mcp/sse"
bearer_token_env_var = "MCP_INBIOT_TOKEN"
```

Ventilation workflows depend on outdoor weather context from the backing MCP environment. If `OPENWEATHER_API_KEY` is not configured there, `ventilate` should degrade to indoor-only findings and explicitly mark outdoor context as unavailable.

### 2c. Cursor

Open the plugin folder in Cursor. It reads `.cursorrules` and `rules/anne-iaq-context.mdc` for persona activation. MCP is configured via `.mcp.json`.

### 3. Try it

| Platform | Example |
|----------|---------|
| Claude Code | `/inbiot-anne:assess all` |
| Codex | `$assess all` or just ask: "how is air quality?" |
| Cursor | `/assess all` or ask naturally |

**Available devices:** Run `list_devices` to see current device IDs.

### Shared plugin layout

The plugin uses a shared root layout across platforms:

- `agents/anne.md` — canonical Anne persona and routing guidance
- `skills/*/SKILL.md` — executable workflows
- `knowledge/*` — shared standards, interpretation guides, and templates
- `.mcp.json` — MCP connection for `inbiot-data-api-mcp`

For Codex specifically, the skill files now use explicit relative paths back to the shared plugin root so knowledge/template lookups do not rely on implicit root resolution.

---

## Local / dev mode

```bash
git clone https://github.com/miguel-escribano/inbiot-Anne-IAQ-consultant-as-a-plugin
# Claude Code:
claude --plugin-dir ./inbiot-Anne-IAQ-consultant-as-a-plugin
# Codex: open the cloned folder in Codex
# Cursor: open the cloned folder in Cursor
```

---

## Skills (8)

| Skill | What Anne does | Claude Code | Codex |
|-------|----------------|-------------|-------|
| **anne** | Umbrella entry point — loads persona from `agents/anne.md` and routes to the matching specialist skill | Agent loads automatically; skill exists but not needed | Primary entry point (`$anne` or implicit) |
| **assess** | Air quality snapshot — single device or `all`. Optional `health` or `daily-summary` focus. | `/inbiot-anne:assess <scope> [focus]` | `$assess <scope> [focus]` |
| **epbd** | EU EPBD/REHVA/TAIL compliance assessment against mandatory requirements. | `/inbiot-anne:epbd <device>` | `$epbd <device>` |
| **well** | WELL v2 feature-by-feature audit (A01–A08, T01–T07), preconditions vs optimizations, certification roadmap. | `/inbiot-anne:well <device> [level]` | `$well <device> [level]` |
| **goiaqs** | GO IAQS scoring, compliance, and HTML dashboard generation. | `/inbiot-anne:goiaqs <device> [dashboard]` | `$goiaqs <device> [dashboard]` |
| **benchmark** | Cross-framework comparison — all standards side by side (WELL, EPBD, TAIL, GO IAQS, WHO, ASHRAE). | `/inbiot-anne:benchmark <device>` | `$benchmark <device>` |
| **trend** | Trend analysis or side-by-side device comparison. | `/inbiot-anne:trend <device> [device2] <start> <end> [param]` | `$trend <device> <start> <end> [param]` |
| **ventilate** | Ventilation effectiveness — indoor vs outdoor with filtration assessment. | `/inbiot-anne:ventilate <device>` | `$ventilate <device>` |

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

- [inbiot-data-api-mcp](https://github.com/miguel-escribano/inbiot-data-api-mcp) — MCP data server (sensor data + weather + GO IAQS scoring + CO2 forecasting)
- [Chronos-2 CO2 Forecast Space](https://huggingface.co/spaces/miguel-escribano/chronos-co2-forecast) — HuggingFace Space serving the forecasting model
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
| **Codex** | Installed and first-query tested; broader validation pending | `AGENTS.md` (project instructions) + `skills/anne/SKILL.md` (umbrella entry point) | Codex has no persistent agent — uses umbrella skill as primary surface. Skills format (`SKILL.md` + frontmatter) is identical to Claude Code. MCP referenced from `.codex-plugin/plugin.json` via `"mcpServers": "./.mcp.json"`. A real pathing bug in skill references was fixed by switching skill files to explicit relative paths into the shared plugin root. Native HTTP MCP config in `config.toml` may still be preferable to avoid `mcp-remote` assumptions. |

### Roadmap / known issues

- [ ] **Finish Codex end-to-end validation** — install/refresh from GitHub, verify skill discovery, MCP connectivity, and confirm that `agents/anne.md` root-relative references do not need a second Codex-specific pass
- [x] **Fix Codex skill path resolution** — specialist skills now use explicit relative paths to shared `knowledge/` and the umbrella skill uses explicit relative paths to `agents/anne.md` and sibling skills
- [x] **Add Codex marketplace metadata** — `.agents/plugins/marketplace.json` added so the repo can be installed from GitHub in Codex
- [x] **Add LICENSE file** — MIT LICENSE added to both plugin and MCP server repos
- [x] **Fix tool count** — architecture diagram said 10 tools; actual count is 14 (4 monitoring + 3 analytics + 4 weather + 2 scoring + 1 forecasting)
- [ ] **Verify `SessionStart` hook longevity** — monitor across Claude Code updates; fallback is moving greeting into `CLAUDE.md`
- [x] **Evaluate moving `commands/`, `hooks/`, `settings.json` into `.claude-plugin/`** — investigated: **not possible**. Claude Code auto-discovers commands, hooks, and settings from the plugin root only; `.claude-plugin/` is reserved exclusively for `plugin.json`
- [ ] **Rename repo directory** — current name is long; target: `inbiot-anne`

## License

MIT
