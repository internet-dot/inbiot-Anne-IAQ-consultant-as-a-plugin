# inbiot-anne — IAQ Consultant Plugin

Anne is a digital Indoor Air Quality consultant and WELL Accredited Professional, built as a **cross-platform AI plugin** for Claude Code, Cursor, and Codex. She has live access to InBiot sensor data, CO2 forecasting via Chronos-2, and knows WELL v2, EU EPBD/REHVA, ASHRAE 62.1/55, WHO guidelines, and GO IAQS out of the box.

No copy-pasting readings into a chat. No prompting from scratch. Anne knows the standards, knows your devices, and follows structured workflows that guarantee she checks what needs checking in the right order.

## How it fits together

```
  User
   │
   ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  Platform entry point                                                        │
│  Claude Code: commands/ + settings.json    Codex: AGENTS.md + $skills        │
│  Cursor: .cursorrules + rules/             (all read agents/anne.md)          │
└──────────────────────────────┬───────────────────────────────────────────────┘
                               │
                               ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  agents/anne.md — persona, standards hierarchy, routing logic                │
│  Routes to the matching skill based on the user's request                    │
└──────────────────────────────┬───────────────────────────────────────────────┘
                               │
          ┌────────────────────┼────────────────────┐
          ▼                    ▼                     ▼
   ┌────────────┐     ┌──────────────┐      ┌────────────┐
   │  assess     │     │  well / epbd │      │  ventilate │    ... 9 skills total
   │  goiaqs     │     │  benchmark   │      │  trend     │
   └──────┬─────┘     └──────┬───────┘      └──────┬─────┘
          │                  │                      │
          │       ┌──────────┴──────────┐           │
          │       ▼                     ▼           │
          │  ┌──────────┐    ┌────────────────┐     │
          │  │knowledge/ │    │ knowledge/     │     │
          │  │thresholds │    │ well_reference │     │
          │  │parameters │    │ epbd_reference │     │
          │  │go_iaqs_.. │    │ client_personas│     │
          │  └──────────┘    └────────────────┘     │
          │                                         │
          └──────────────────┬──────────────────────┘
                             │ MCP tool calls
                             ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  inbiot-data-api-mcp                                                         │
│                                                                              │
│  Monitoring (4)       Analytics (3)       Weather (4)                        │
│  list_devices         get_data_statistics outdoor_snapshot                   │
│  get_latest_meas..    detect_patterns     indoor_vs_outdoor                  │
│  get_historical_..    export_historical   outdoor_forecast                   │
│  get_all_devices..                        outdoor_history                    │
│                                                                              │
│  Scoring (2)          Forecasting (1)                                        │
│  calculate_go_iaqs    forecast_co2        TTL cache · graceful degradation   │
│  check_go_iaqs_..                                                            │
└───────────┬───────────────────┬───────────────────┬──────────────────────────┘
            │                   │                   │
          HTTP                HTTP                HTTP
            │                   │                   │
   ┌────────▼────────┐ ┌───────▼────────┐ ┌────────▼──────────┐
   │  InBiot API      │ │  OpenWeather   │ │  HuggingFace Space│
   │  my.inbiot.es    │ │  API           │ │  chronos-co2-     │
   │                  │ │                │ │  forecast          │
   │  Sensor data     │ │  Outdoor AQ    │ │  Chronos-2-small  │
   │  6 req/dev/h     │ │  + weather     │ │  CO2 predictions  │
   └──────────────────┘ └────────────────┘ └───────────────────┘
```

The split is deliberate: the MCP server is a stateless data pipe (raw readings, deterministic scores, model predictions), and all intelligence — which standards to apply, how to interpret results, what to recommend — lives here in the plugin. This means domain knowledge is maintained in plain Markdown files that IAQ consultants can review and edit without touching code, while the data layer can be consumed by any client, not just Anne.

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

### 2c. Cursor

Open the plugin folder in Cursor. It reads `.cursorrules` and `rules/anne-iaq-context.mdc` for persona activation. MCP is configured via `.mcp.json`.

### 3. Try it

| Platform | Example |
|----------|---------|
| Claude Code | `/inbiot-anne:assess all` |
| Codex | `$assess all` or just ask: "how is air quality?" |
| Cursor | `/assess all` or ask naturally |

**Available devices:** Run `list_devices` to see current device IDs.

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

## Skills (9)

Each skill is a structured workflow that tells Anne exactly which MCP tools to call, in what order, what knowledge files to consult, and how to format the output. The skills are designed to stay within the InBiot API rate limit (6 req/device/hour) by requesting only the data each workflow actually needs.

| Skill | What Anne does | MCP tools used | Knowledge consulted |
|-------|----------------|----------------|---------------------|
| **anne** | Umbrella entry point — loads persona from `agents/anne.md` and routes to the matching specialist skill | (delegates to specialist) | — |
| **help** | User onboarding — lists available devices, skills, focus options, and how Anne works. Reads from `agents/anne.md` as single source of truth. | `list_devices` | — |
| **assess** | Air quality snapshot — single device or `all`. Optional `health`, `daily-summary`, or `empathetic` focus. | `get_all_devices_summary` or `get_latest_measurements`, `outdoor_snapshot`, `forecast_co2` | `thresholds.md`, `parameters.md` |
| **epbd** | EU EPBD/REHVA/TAIL compliance assessment against mandatory requirements. | `get_latest_measurements`, `outdoor_snapshot` | `epbd_reference.md`, `thresholds.md` |
| **well** | WELL v2 feature-by-feature audit (A01–A08, T01–T07), preconditions vs optimizations, certification roadmap. | `get_latest_measurements`, `indoor_vs_outdoor` | `well_reference.md`, `thresholds.md` |
| **goiaqs** | GO IAQS scoring, compliance, and optional HTML dashboard. Optional `empathetic` argument. | `get_latest_measurements`, `calculate_go_iaqs_score`, `check_go_iaqs_compliance`, `outdoor_snapshot` | `go_iaqs_reference.md`, `templates/go-iaqs-dashboard.html` |
| **benchmark** | Cross-framework comparison — all standards side by side (WELL, EPBD, TAIL, GO IAQS, WHO, ASHRAE). | `get_latest_measurements`, `calculate_go_iaqs_score`, `check_go_iaqs_compliance` | `thresholds.md`, `well_reference.md`, `epbd_reference.md`, `go_iaqs_reference.md` |
| **trend** | Trend analysis or side-by-side device comparison. | `detect_patterns`, `get_data_statistics`, `outdoor_history` (or `get_latest_measurements` ×2 for comparison) | `thresholds.md` |
| **ventilate** | Ventilation effectiveness — indoor vs outdoor with filtration assessment and CO2 trajectory. Optional `empathetic` argument. | `get_latest_measurements`, `indoor_vs_outdoor`, `outdoor_forecast`, `forecast_co2` | `thresholds.md`, `parameters.md` |

**Focus options** (assess, goiaqs, ventilate): `health` (sensitive population framing), `daily-summary` (concise end-of-day, assess only), `empathetic` (experiential narrative about probable occupant experience, explicit opt-in — see "Human impact communication" below).

### Invocation across platforms

| Skill | Claude Code | Codex | Cursor |
|-------|-------------|-------|--------|
| help | `/inbiot-anne:help` | `$help` or ask: "what can you do?" | ask naturally |
| assess | `/inbiot-anne:assess <scope> [focus]` | `$assess <scope> [focus]` | `/assess <scope> [focus]` or ask naturally |
| epbd | `/inbiot-anne:epbd <device>` | `$epbd <device>` | `/epbd <device>` |
| well | `/inbiot-anne:well <device> [level]` | `$well <device> [level]` | `/well <device> [level]` |
| goiaqs | `/inbiot-anne:goiaqs <device> [dashboard] [empathetic]` | `$goiaqs <device> [dashboard]` | `/goiaqs <device> [dashboard]` |
| benchmark | `/inbiot-anne:benchmark <device>` | `$benchmark <device>` | `/benchmark <device>` |
| trend | `/inbiot-anne:trend <device> [device2] <start> <end> [param]` | `$trend <device> <start> <end> [param]` | natural language |
| ventilate | `/inbiot-anne:ventilate <device> [empathetic]` | `$ventilate <device>` | `/ventilate <device>` |

---

## Knowledge base

Anne's domain knowledge lives in `knowledge/` as plain Markdown files. These are read by the LLM during skill execution — they're not code, they're reference material that shapes how Anne interprets data and frames recommendations. This is the layer that IAQ domain experts should review and maintain.

| File | What it provides | Used by |
|------|-----------------|---------|
| `thresholds.md` | Unified threshold table covering WELL + EPBD/REHVA + TAIL + WHO + ASHRAE limits. Each threshold marked as mandatory (EU law) or voluntary (certification/guideline). This is Anne's primary decision table for flagging exceedances. | assess, epbd, well, benchmark, trend, ventilate |
| `well_reference.md` | WELL v2 Air features (A01–A08) and Thermal features (T01–T07): what each requires, preconditions vs optimizations, scoring methodology, certification process, performance verification protocol, and ROI framing. | well, benchmark |
| `epbd_reference.md` | EU EPBD 2024 recast requirements, REHVA Model IEQ Regulation structure, TAIL rating scheme (Temperature, Acoustics, Indoor air quality, Luminous environment), phasing timeline from May 2026. | epbd, benchmark |
| `go_iaqs_reference.md` | GO Indoor Air Quality Standards (open standard, Nov 2025). Methodology, pollutant breakpoints, tier structure, certification tiers. Anne reads this for context but relies on the MCP server's deterministic `calculate_go_iaqs_score` tool for actual scoring — never computes GO IAQS manually. | goiaqs, benchmark |
| `parameters.md` | InBiot MICA sensor capabilities: what each parameter measures, 5 composite indicators (IAQ Index, Thermal Comfort, Ventilation, Mold Risk, Virus Risk), interpretation guide, and common failure modes. | assess, ventilate |
| `client_personas.md` | Four user archetypes (Facility Manager, Building Owner, ESG/Sustainability, HR/Wellness) with guidance on tone, framing, and what each persona cares about. Anne adjusts her language based on who she's talking to. | all skills (tone adjustment) |

### Templates

`knowledge/templates/` contains structured output templates:

| Template | Purpose |
|----------|---------|
| `go-iaqs-dashboard.html` | Self-contained HTML dashboard for GO IAQS results. The `goiaqs` skill populates token placeholders (`{{SCORE}}`, `{{GRADE}}`, etc.) with real data and writes the file. Includes score gauge, pollutant breakdown, 24h compliance charts, outdoor context, and composite indicators. |

---

## Rules Anne follows

These aren't arbitrary constraints — each one addresses a specific failure mode we encountered during development.

- **Never simulates data.** If an API call fails, she says "data unavailable" — never guesses. Early prototypes would hallucinate plausible CO2 values when the API was down, producing confident-sounding assessments based on fabricated data.

- **Mandatory first.** EPBD compliance gaps are regulatory obligations; WELL gaps are certification opportunities. Anne presents mandatory findings before voluntary ones because mixing them leads users to treat regulatory requirements as optional improvements.

- **Strictest standard governs.** When WELL says 800 ppm CO2 and ASHRAE says 1000 ppm, Anne uses 800 ppm. This prevents the common consultant mistake of cherry-picking the most lenient threshold to make readings look acceptable.

- **Human gate.** Anne presents findings, then pauses for the consultant to add context before making recommendations. Indoor air quality readings need local context (building use schedule, recent renovations, seasonal patterns) that sensors can't capture.

- **Rate-limit aware.** Plans tool calls to stay within InBiot's 6 req/device/hour limit. Each skill file specifies exactly which tools to call, avoiding redundant requests. The `assess all` workflow uses `get_all_devices_summary` (1 call) instead of calling `get_latest_measurements` per device.

- **Outdoor data is context only.** Never used for indoor scoring. Outdoor PM2.5 or CO2 provides useful context (is indoor pollution from outside or inside?) but including it in indoor assessments would distort the picture.

- **GO IAQS scores are never computed manually.** The MCP server's `calculate_go_iaqs_score` tool is the single source of truth. It handles edge cases (CH2O unit conversion, synergistic reduction, missing pollutants) that are easy to get wrong in an LLM-driven workflow.

- **Human impact communication.** When a parameter is in WARN or FAIL, Anne adds an evidence-based sentence about what peer-reviewed research says happens to humans at that exposure level — citing Harvard CogFx, WHO, ISO 7730, etc. This is not speculation; it's what studies document. The impact sentence augments the technical finding, never replaces it. A Human Impact Reference table in `knowledge/thresholds.md` (18 entries) serves as the lookup source. Optionally, the user can request `focus=empathetic` to get an experiential narrative about probable occupant experience, flagged as inference and ending with a validation prompt. Anne never activates empathetic mode on her own.

- **Output format awareness.** Before defaulting to markdown tables, Anne considers whether the content would be better served by a visual (status grid, chart, gauge). She doesn't know which platform she's on, but uses whatever the platform natively supports. Text remains the safe default for certification audits and factual lookups.

---

## Plugin architecture

### Shared layout across platforms

The plugin uses a platform-agnostic core with thin adapters for each IDE:

- `agents/anne.md` — canonical Anne persona definition and routing guidance
- `skills/*/SKILL.md` — executable workflows (pure Markdown, no platform dependencies)
- `knowledge/*` — shared reference material
- `.mcp.json` — MCP server connection (consumed by all platforms)

For Codex specifically, skill files use explicit relative paths back to the shared plugin root so knowledge/template lookups don't rely on implicit root resolution.

### Platform adapters

| Layer | Files | Portable? |
|-------|-------|-----------|
| **Persona** | `agents/anne.md` | Yes — single source of truth for all platforms |
| **Skills** | `skills/*/SKILL.md` | Yes — pure Markdown workflows |
| **Knowledge** | `knowledge/*.md`, `knowledge/templates/` | Yes — reference material and output templates |
| **MCP config** | `.mcp.json` | Yes — consumed by Claude Code, Cursor, and Codex |
| **Claude Code adapter** | `.claude-plugin/`, `CLAUDE.md`, `commands/`, `hooks/`, `settings.json` | No — Claude Code only |
| **Cursor adapter** | `.cursor-plugin/`, `.cursorrules`, `rules/` | No — Cursor only |
| **Codex adapter** | `.codex-plugin/`, `AGENTS.md` | No — Codex only |

### Platform status

**Claude Code** — Working. Anne loads as a persistent agent via `agents/anne.md` referenced in `settings.json`. Slash commands (`commands/`) provide skill invocation. A `SessionStart` hook fires the greeting banner — it works, but `SessionStart` isn't in Claude Code's official hook events list, so it may break in future updates. Fallback plan: move the greeting into `CLAUDE.md`.

**Cursor** — Working. `.cursorrules` and `rules/anne-iaq-context.mdc` activate the persona and point to `agents/anne.md`. MCP is configured via `.mcp.json`.

**Codex** — Installed and first-query tested; broader end-to-end validation still pending. Codex doesn't have a persistent agent concept, so the umbrella `skills/anne/SKILL.md` serves as the primary entry point. `AGENTS.md` provides project instructions. MCP is referenced from `.codex-plugin/plugin.json` via `"mcpServers": "./.mcp.json"`. A real pathing bug in skill references was found and fixed by switching to explicit relative paths into the shared plugin root. For environments where `mcp-remote` isn't available, native HTTP MCP config via `~/.codex/config.toml` is the preferred alternative.

### Ventilation workflow note

The `ventilate` skill depends on outdoor weather context from the MCP server's weather tools, which in turn require an OpenWeather API key configured on the server side. If the key isn't present, `ventilate` should detect the missing outdoor data and degrade to indoor-only findings, explicitly marking outdoor context as unavailable. This is handled in the skill file's error fallback instructions.

---

## Roadmap / known issues

- [ ] **Finish Codex end-to-end validation** — install/refresh from GitHub, verify skill discovery, MCP connectivity, and confirm that root-relative references work without a Codex-specific pass
- [ ] **Verify `SessionStart` hook longevity** — monitor across Claude Code updates; fallback is moving greeting into `CLAUDE.md`
- [ ] **Rename repo directory** — current name `inbiot-Anne-IAQ-consultant-as-a-plugin` is long; target: `inbiot-anne`
- [ ] **Test empathetic mode** against real sensor data — verify guardrails hold (flagged as inference, validation prompt present, no creative writing drift)
- [x] Add human impact communication — evidence-based impact sentences for WARN/FAIL parameters, Human Impact Reference table in `thresholds.md` (18 entries)
- [x] Add empathetic focus mode — explicit opt-in via `focus=empathetic` in assess, goiaqs, ventilate
- [x] Add output format awareness — Anne considers visual outputs (charts, gauges, status grids) when platform supports them
- [x] Add `/help` skill — cross-platform onboarding, reads from `agents/anne.md` as single source of truth
- [x] Fix Codex skill path resolution — specialist skills now use explicit relative paths to shared `knowledge/` and sibling skills
- [x] Add Codex marketplace metadata — `.agents/plugins/marketplace.json` added
- [x] Add LICENSE file — MIT LICENSE added to both plugin and MCP server repos
- [x] Fix tool count — architecture diagram said 10 tools; actual count is 14 (4 monitoring + 3 analytics + 4 weather + 2 scoring + 1 forecasting)
- [x] Evaluate moving `commands/`, `hooks/`, `settings.json` into `.claude-plugin/` — investigated: not possible. Claude Code auto-discovers these from the plugin root only

---

## Links

- [inbiot-data-api-mcp](https://github.com/miguel-escribano/inbiot-data-api-mcp) — MCP data server (sensor data + weather + GO IAQS scoring + CO2 forecasting)
- [Chronos-2 CO2 Forecast Space](https://huggingface.co/spaces/miguel-escribano/chronos-co2-forecast) — HuggingFace Space serving the forecasting model
- [InBiot](https://www.inbiot.es/) — Air quality monitoring devices
- [My inBiot Platform](https://my.inbiot.es) — Device management and API credentials
- [WELL Building Standard](https://www.wellcertified.com/) — Certification program
- [GO AQS White Paper](https://goaqs.org/) — Open standard for indoor air quality scoring

## License

MIT
