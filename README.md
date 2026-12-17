# Stofscout MCP Server & Public Data

[![techbybuild/stofscout-mcp MCP server](https://glama.ai/mcp/servers/techbybuild/stofscout-mcp/badges/score.svg)](https://glama.ai/mcp/servers/techbybuild/stofscout-mcp)
[![Stofscout MCP connector](https://img.shields.io/badge/Glama-MCP%20connector-blue)](https://glama.ai/mcp/connectors/io.github.techbybuild/stofscout-mcp)

Live Dutch robot and stick vacuum price comparison across Dutch web shops, with daily price history, sourced specs, verified compatible spare parts, and daily deals — accessible via a **free, public, read-only remote MCP server** with zero authentication required.

- **Website:** https://stofscout.nl
- **Remote MCP Server (Streamable HTTP):** `https://stofscout.nl/mcp`
- **MCP Server Card:** https://stofscout.nl/.well-known/mcp/server-card.json
- [Stofscout API documentation and sandbox](https://stofscout.nl/developers)
- [Stofscout MCP setup](https://stofscout.nl/developers/mcp)
- [Stofscout CLI documentation](https://stofscout.nl/developers/cli)
- **OpenAPI 3.1 Spec:** https://stofscout.nl/openapi.json
- **LLM Guide (`llms.txt`):** https://stofscout.nl/llms.txt
- **Dutch Robot Vacuum Market Index (CSV, CC BY 4.0):** https://stofscout.nl/cijfers/csv (mirrored monthly in [`data/robotstofzuiger-marktcijfers.csv`](data/robotstofzuiger-marktcijfers.csv))
- **RSS Feed (Blog & Kennisbank):** https://stofscout.nl/rss.xml

Built and maintained by [Tech by Build](https://techbybuild.com) (Amsterdam, Netherlands). Sister project of [Vinylscout](https://github.com/techbybuild/vinylscout-mcp).

---

## Stofscout REST API and CLI

Use the read-only REST API under `/api/v1` with no API key. The sandbox at `/api/v1/sandbox` uses fixed example data.

```sh
curl -fsS 'https://stofscout.nl/api/v1/sandbox/model?slug=voorbeeld-a'
```

Install the official CLI from the [Stofscout Homebrew tap](https://github.com/techbybuild/homebrew-stofscout) and try the sandbox.

```sh
brew install techbybuild/stofscout/stofscout
stofscout --sandbox model slug=voorbeeld-a
```

The CLI is also available on npm. See the [CLI guide](https://stofscout.nl/developers/cli) for setup details.

```sh
npx -y @stofscout/cli --sandbox model slug=voorbeeld-a
npx -y @stofscout/cli steelstofzuigers merk=dyson min_accuduur_min=60
```

## Connect the Remote MCP Server

No API key or OAuth setup is required. All tools are read-only (`readOnlyHint: true`, `idempotentHint: true`).

### Claude.ai / Claude Desktop (Custom Connector)
Add a remote MCP connector pointing to:
```text
https://stofscout.nl/mcp
```

### Cursor / Windsurf / VS Code / Antigravity (`mcp.json`)
```json
{
  "mcpServers": {
    "stofscout": {
      "url": "https://stofscout.nl/mcp"
    }
  }
}
```

### Local stdio via npm

For clients that launch a local MCP command, use the [Stofscout stdio bridge](https://www.npmjs.com/package/@stofscout/mcp). It requires Node.js 22 or later.

```json
{
  "mcpServers": {
    "stofscout": {
      "command": "npx",
      "args": ["-y", "@stofscout/mcp"]
    }
  }
}
```

### Quick Test (`curl`)
```bash
curl -s -X POST https://stofscout.nl/mcp \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
```

```bash
# Find robot vacuums under 8 cm high and under € 500
curl -s -X POST https://stofscout.nl/mcp \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"zoek_robotstofzuigers","arguments":{"max_hoogte_cm":8,"max_prijs":500,"limiet":5}}}'
```

---

## Available MCP Tools

| Tool | Description |
| :--- | :--- |
| `zoek_robotstofzuigers` | Search and filter robot vacuums sold in the Netherlands by brand, max price (EUR incl. shipping), suction (Pa), max height (cm), threshold climbing (mm), noise (dB), runtime (min), or checked features (self-emptying, mopping, mop washing/drying, LiDAR, water connection). |
| `zoek_steelstofzuigers` | Search stick vacuums by model, brand, EAN, price, runtime, air watts, weight, mopping or HEPA filtration. |
| `model_details` | Get current prices including shipping, delivery estimates, sourced specifications, compatible parts count, and a 90-day deal summary for one known model. |
| `haal_prijsverloop` | Get the lowest recorded item price per day for one model, excluding shipping. Defaults to 90 days and supports up to 365. |
| `vergelijk_modellen` | Compare two models in the same category by cheapest current total price, number of shops with stock, and differences in verified specifications. |
| `zoek_onderdelen` | Find verified compatible replacement parts (dust bags, filters, main brushes, side brushes, mop pads, maintenance kits) with per-piece pricing for one model. |
| `aanbiedingen` | Find verified offers and price drops across models, with optional brand and price filters. |
| `marktcijfers` | Get the live Dutch robot vacuum market index (model count, min/median/max price, price bands, checked feature medians, suction distribution, and cross-shop price spread; CC BY 4.0). |

Use the slug returned by search, including the `steel-` prefix. For stick deals and statistics, pass `{"soort":"steelstofzuiger"}`. The default is robot vacuums. The downloadable market CSV covers robots.

Every HTML page on `stofscout.nl` also returns clean Markdown when requested with `Accept: text/markdown`.

---

## Open Dataset: Dutch Robot Vacuum Market Index (`data/robotstofzuiger-marktcijfers.csv`)

[`data/robotstofzuiger-marktcijfers.csv`](data/robotstofzuiger-marktcijfers.csv) is mirrored automatically from https://stofscout.nl/cijfers/csv and tracks the Dutch robot vacuum market across hundreds of in-stock models.

- **Live figures & methodology:** https://stofscout.nl/cijfers
- **How prices & specs are verified:** https://stofscout.nl/hoe-we-prijzen-vergelijken
- **License for dataset:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — free to use and cite with attribution to **Stofscout.nl** (`https://stofscout.nl/cijfers`).

---

## Usage Guidelines for AI Assistants

- Prices are in EUR including stated Dutch shipping and are refreshed daily — always mention the date and note that the shop's own checkout price is authoritative.
- Unchecked specifications are intentionally left empty rather than guessed; do not extrapolate missing values.
- Stofscout writes no editorial reviews and gives no subjective ratings; link users to the canonical `https://stofscout.nl/robotstofzuiger/{slug}` or `https://stofscout.nl/vergelijk/{a}-vs-{b}` URLs returned by the tools.

## License

Documentation, examples, configuration, and scripts are covered by the [MIT license](./LICENSE). The Dutch robot vacuum market index is available under [CC BY 4.0](./data/LICENSE.md).
