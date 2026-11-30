<p align="center"><img src="logo.png" width="96" alt="TakeHome API logo"></p>

<h1 align="center">TakeHome API</h1>

<p align="center"><b>UK take-home pay, worked out properly.</b><br>
Income tax (including Scotland), National Insurance, student loans, pensions and the High Income Child Benefit Charge in one call, with the GOV.UK source behind every figure.<br>
REST API · remote MCP server · pay-per-call for AI agents (x402)</p>

<p align="center">
<a href="https://takehomeapi.com">Website</a> ·
<a href="https://api.takehomeapi.com/openapi.json">OpenAPI</a> ·
<a href="https://takehomeapi.com/llms.txt">llms.txt</a> ·
<a href="https://takehomeapi.com/pricing">Free API key</a>
</p>

---

This repository holds the public listing, connection examples and [MCP Registry](https://registry.modelcontextprotocol.io) entry for TakeHome API. The service itself is hosted at `https://api.takehomeapi.com`; there is nothing to install or run.

## Connect an AI assistant (MCP)

| | |
|---|---|
| **Endpoint** | `https://api.takehomeapi.com/mcp` |
| **Transport** | Streamable HTTP (remote) |
| **Auth** | Optional. The tools work without a key up to a shared free daily allowance. For guaranteed access, `Authorization: Bearer <your key>` |
| **Registry name** | `io.github.Leeday-devs/takehomeapi` |

A free key includes 500 calls a month: **https://takehomeapi.com/pricing**.

**Cursor, Windsurf, VS Code and other clients that support remote servers** — see [`examples/mcp.json`](examples/mcp.json). Leave out `headers` for the shared free daily allowance. With a key:

```json
{
  "mcpServers": {
    "takehome": {
      "url": "https://api.takehomeapi.com/mcp",
      "headers": { "Authorization": "Bearer YOUR_TAKEHOME_API_KEY" }
    }
  }
}
```

**Claude Desktop** — via [`mcp-remote`](https://www.npmjs.com/package/mcp-remote), see [`examples/claude_desktop_config.json`](examples/claude_desktop_config.json). The bearer token is optional.

### Tools

| Tool | What it does | Cost |
|---|---|---|
| `get_tax_rates` | Every rate and threshold for a tax year | Free, no key |
| `calculate_take_home` | Full breakdown for one salary: tax band by band, NI, student loan, pension, HICBC, net pay per year/month/week, effective and marginal rate, sources and assumptions | 1 call |
| `compare_take_home` | 2–5 scenarios side by side (a pay rise, a pension change, moving to Scotland) with the difference from the first | 1 call |

With a key, `calculate_take_home` and `compare_take_home` each count as one call. Without a key they still run, up to the shared free daily allowance.

## REST API

```bash
curl -X POST https://api.takehomeapi.com/v1/take-home \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $TAKEHOME_API_KEY" \
  -d '{ "grossSalary": 45000, "studentLoans": ["plan2"], "pension": { "percent": 5, "method": "salary_sacrifice" } }'
```

Response (trimmed):

```json
{
  "data": {
    "incomeTax": { "total": 6036 },
    "nationalInsurance": 2414.4,
    "studentLoan": { "total": 1202.85 },
    "netPay": { "annual": 33096.75, "monthly": 2758.06, "weekly": 636.48 },
    "effectiveRate": 0.2145,
    "marginalRate": 0.37,
    "sources": ["https://www.gov.uk/income-tax-rates", "..."]
  }
}
```

| Endpoint | Returns |
|---|---|
| `GET /v1/rates?taxYear=2026-27` | Rates and thresholds (free) |
| `POST /v1/take-home` | One scenario |
| `POST /v1/compare` | 2–5 scenarios |

More examples: [`examples/curl.sh`](examples/curl.sh), [`examples/node.mjs`](examples/node.mjs), [`examples/python.py`](examples/python.py). Full schema: [OpenAPI spec](https://api.takehomeapi.com/openapi.json).

## What it handles

- Tax years 2025-26 and 2026-27
- England, Wales and Northern Ireland bands, and all six Scottish bands
- The personal allowance taper between £100,000 and £125,140 (the "60% trap")
- Student loan Plans 1, 2, 4, 5 and postgraduate
- Pensions via salary sacrifice, net pay or relief at source
- High Income Child Benefit Charge
- Effective and marginal rates

## Pricing

| | |
|---|---|
| Free | 500 calls a month |
| Starter | £15 / month — 5,000 calls |
| Pro | £49 / month — 50,000 calls |
| Business | £149 / month — 250,000 calls |
| AI agents (x402) | $0.01 per calculation, $0.03 per comparison, in USDC on Base — no account needed |

Also on [RapidAPI](https://rapidapi.com).

## For AI agents paying with x402

Call a paid endpoint without a key and you get HTTP `402`. The payment terms are in the `PAYMENT-REQUIRED` header (base64 JSON) and summarised in the JSON body. Pay with any x402 v2 client and retry with the `PAYMENT-SIGNATURE` header. You are only charged for successful responses.

## Accuracy

Rates come from HMRC and the Scottish Government, and every result lists its sources and assumptions. Results are estimates for a standard tax code; payslips can differ slightly because of pay frequency and rounding. Not tax advice.

---

Built by [LeeDay.uk](https://leeday.uk) · Hosting Easy Ltd, registered in England and Wales (15169743) · [Terms](https://takehomeapi.com/terms) · [Privacy](https://takehomeapi.com/privacy) · lee.day@leeday.uk
