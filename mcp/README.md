# Stofscout MCP

Zero-dependency Model Context Protocol (MCP) stdio bridge for [Stofscout](https://stofscout.nl). Give your MCP client access to Dutch robot vacuum prices including shipping, manufacturer-sourced specifications, compatible parts, and verified deals.

- No API key or sign-up required
- Read-only tools
- Node.js 22 or later for the stdio bridge

## Connect over Streamable HTTP

For clients that support remote MCP servers, connect directly to `https://stofscout.nl/mcp`.

```sh
claude mcp add --transport http stofscout https://stofscout.nl/mcp
```

## Connect over stdio

Add this configuration to your MCP client.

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

## Read-only tools

Use `zoek_robotstofzuigers` to find a model, `model_details` for current shop prices, or `haal_prijsverloop` for daily historical prices excluding shipping.

See the [live MCP documentation](https://stofscout.nl/developers/mcp) for the full tool list and setup examples.

For terminal queries and scripts, use the [Stofscout CLI](https://www.npmjs.com/package/@stofscout/cli).

## Links and open data

- [MCP setup and documentation](https://stofscout.nl/developers/mcp)
- [MCP server card](https://stofscout.nl/.well-known/mcp/server-card.json)
- [Dutch robot vacuum market index](https://stofscout.nl/cijfers) and [CSV download](https://stofscout.nl/cijfers/csv)
- [MCP project and dataset mirror](https://github.com/techbybuild/stofscout-mcp)

## License

The package code is licensed under MIT. The Dutch robot vacuum market index is available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Credit [Stofscout.nl](https://stofscout.nl/cijfers) when reusing the market figures.
