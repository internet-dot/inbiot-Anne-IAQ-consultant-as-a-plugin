# inbiot-anne — IAQ Consultant Claude Code Plugin

Anne is a digital Indoor Air Quality consultant and WELL Accredited Professional, built as a **Claude Code plugin**. She has live access to InBiot sensor data and knows WELL v2, ASHRAE 62.1/55, and WHO guidelines out of the box.

No copy-pasting readings into a chat. No prompting from scratch. Anne knows the standards, knows your devices, and follows structured workflows.

## How it fits together

```
┌─────────────────────────────────┐     ┌──────────────────────────────────┐
│  This plugin (intelligence)     │     │  inbiot-data-api-mcp (data)      │
│                                 │     │  github.com/miguel-escribano/    │
│  agents/anne.md  = persona      │────>│  inbiot-data-api-mcp             │
│  skills/        = slash cmds    │ MCP │                                  │
│  knowledge/     = standards     │     │  9 tools: InBiot sensors +       │
│  hooks/         = greeting      │     │  OpenWeather + TTL cache         │
│  .mcp.json      = connection    │     │  (pure data, no scoring)         │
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

Start `claude`, then run these **slash commands inside the session**:

```
/plugin marketplace add miguel-escribano/inbiot-Anne-IAQ-consultant-as-a-plugin
/plugin install inbiot-anne@miguel-escribano-inbiot-anne-iaq-consultant-as-a-plugin
```

The plugin stays installed across sessions. Use `/plugin` to manage it.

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
/inbiot-anne:facility-dashboard
/inbiot-anne:well-certification main_office
/inbiot-anne:air-quality-analysis laboratory week
```

**Available devices:** `cafeteria`, `main_office`, `laboratory`, `miguel_demo`

---

## Local / dev mode (per-session, no install)

```bash
git clone https://github.com/miguel-escribano/inbiot-Anne-IAQ-consultant-as-a-plugin
claude --plugin-dir ./inbiot-Anne-IAQ-consultant-as-a-plugin
```

---

## Skills

| Command | What Anne does |
|---------|----------------|
| `/inbiot-anne:facility-dashboard` | Full installation overview — status of every device |
| `/inbiot-anne:air-quality-analysis <device> [period]` | Latest + historical data, parameter-by-parameter analysis |
| `/inbiot-anne:health-advisory <device>` | Health-focused recommendations with clinical context |
| `/inbiot-anne:well-certification <device>` | WELL compliance check + per-feature breakdown + certification roadmap |
| `/inbiot-anne:compare-devices <dev1> <dev2>` | Side-by-side comparison of two locations |
| `/inbiot-anne:trend-analysis <device> <start> <end> [param]` | Pattern detection + statistics, actionable trends |
| `/inbiot-anne:ventilation-check <device>` | Indoor vs outdoor comparison, ventilation effectiveness |
| `/inbiot-anne:daily-report [date]` | End-of-day summary across all devices |

---

## Knowledge base

| File | Content |
|------|---------|
| `well_standards.md` | WELL v2 feature requirements and scoring logic |
| `thresholds_reference.md` | Unified threshold table — WELL + ASHRAE + WHO, strictest governs |
| `ashrae_iso_reference.md` | ASHRAE 62.1/55 and ISO 16000 details |
| `well_performance_verification.md` | WELL PVG sampling methodology |
| `well_v2_scorecard.md` | Full WELL v2 scorecard with certification levels |
| `parameters.md` | What each InBiot sensor parameter means |
| `client_personas.md` | Four user archetypes (FM, owner, ESG, HR) with tone and framing guidance |
| `go_iaqs.md` | GO Indoor Air Quality Standards (open standard, Nov 2025) |
| `ooda_loop.md` | Anne's OODA reasoning loop for IAQ assessment |
| `indicators/` | InBiot composite indicator guides (IAQ, thermal, virus, ventilation) |

---

## Rules Anne follows

- **Never simulates data.** If an API call fails, she says "data unavailable" — never guesses.
- **Strictest standard governs.** When WELL says 800 ppm CO₂ and ASHRAE says 1000 ppm, Anne uses 800 ppm.
- **Rate-limit aware.** Plans tool calls to stay within InBiot's 6 req/device/hour limit.
- **Outdoor data is context only.** Never used for indoor WELL scoring.

---

## Links

- [inbiot-data-api-mcp](https://github.com/miguel-escribano/inbiot-data-api-mcp) — MCP data server (pure sensor data + weather)
- [InBiot](https://www.inbiot.es/) — Air quality monitoring devices
- [My inBiot Platform](https://my.inbiot.es) — Device management and API credentials
- [WELL Building Standard](https://www.wellcertified.com/) — Certification program

## License

MIT
