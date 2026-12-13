# QuantFlow

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Python 3.12](https://img.shields.io/badge/python-3.12-blue.svg)](https://www.python.org/)

QuantFlow is an event-driven Python framework for quantitative research,
paper/cash-spot execution, reproducible backtesting, and portfolio analytics.
The React dashboard provides a local view of paper orders, portfolio state,
strategy activity, risk status, and backtest jobs.

> **Safety:** The supported application mode is paper research. Live startup
> is refused, exchange credentials cannot enable live trading, and no real
> broker or exchange order is submitted.

## Development status

This repository is an active development preview (`0.1.0`). Core paper,
backtesting, API, and dashboard components exist, but the project should not
be considered production-ready or evidence of strategy profitability.

| Area | Status |
|---|---|
| Paper/cash-spot execution | Implemented |
| Risk and portfolio accounting | Implemented |
| Historical backtesting | Implemented |
| Synthetic market-data demo | Implemented |
| React dashboard | Implemented |
| PostgreSQL persistence | Implemented |
| Redis event integration | Experimental |
| Live exchange order submission | Unsupported |
| Hosted SaaS deployment | Planned |

## Architecture

```mermaid
flowchart LR
  UI[React dashboard] -->|REST / WebSocket| API[FastAPI]
  API --> PORTFOLIO[Portfolio engine]
  API --> RISK[Risk engine]
  API --> PAPER[Paper execution]
  API --> BACKTEST[Backtest engine]
  DATA[Historical CSV / synthetic ticks] --> MARKET[Market data / replay]
  MARKET --> BUS[Event bus]
  BUS --> STRATEGY[Strategy engine]
  STRATEGY --> RISK
  RISK --> PAPER
  PAPER --> PORTFOLIO
  PORTFOLIO --> PG[(PostgreSQL)]
  BUS --> REDIS[(Redis optional)]
```

The primary application entry point is `quantflow/main.py`. It composes the
paper portfolio, risk engine, paper execution handler, strategies, analytics,
and optional synthetic feed. FastAPI routes are in `quantflow/api/routes.py`.

## Quick start

### Prerequisites

- Python 3.12+
- Node.js 20+
- Docker Desktop or Docker Engine with Compose

### Docker

```bash
cp .env.example .env
docker compose up --build
```

- Dashboard: http://localhost:3000
- API: http://localhost:8000
- Health: http://localhost:8000/health
- API docs: http://localhost:8000/docs

Stop the stack:

```bash
docker compose down
```

### Native backend

Windows PowerShell:

```powershell
python -m venv .venv
.\\.venv\\Scripts\\Activate.ps1
python -m pip install -e ".[dev,exchange]"
$env:QUANTFLOW_CONFIG_PATH = "config/paper.india.yaml"
python -m uvicorn quantflow.main:app --reload
```

Linux/macOS:

```bash
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install -e ".[dev,exchange]"
export QUANTFLOW_CONFIG_PATH=config/paper.india.yaml
python -m uvicorn quantflow.main:app --reload
```

### Native dashboard

```bash
cd dashboard
npm ci
npm run dev
```

## Configuration

Start from `.env.example`. `.env` is ignored and must not contain real secrets.
The default paper configuration is `config/paper.india.yaml`; it uses $200
initial cash, a $20 notional strategy order, explicit risk limits, and no
automatic market feed.

Set `market_data.source: demo` only to enable clearly labeled synthetic ticks.
Set `APP_ENV=live` for testing and startup will fail with live execution
unavailable.

Exchange variables are optional and do not enable live trading in this
application.

## Testing

```bash
python -m pytest -q
```

```bash
cd dashboard
npm test
npm run build
```

Docker test profile:

```bash
docker compose --profile test run --rm test
```

## Backtesting

The backtest runner requires a real, timestamped bid/ask dataset. No historical
profitability is bundled or implied. See the
[backtest API contract](docs/BACKTEST_API_CONTRACT.md) and
[paper research notes](docs/PAPER_RESEARCH.md).

## Repository structure

```text
quantflow/       Python backend and paper trading framework
dashboard/       React and TypeScript dashboard
tests/           Python tests
docs/            Architecture and research documentation
docker/          Container and monitoring configuration
scripts/         Audit and evaluation utilities
config/          Application configuration
```

## Contributing and security

- [Contributing guide](CONTRIBUTING.md)
- [Security policy](SECURITY.md)
- [Support](SUPPORT.md)
- [Code of conduct](CODE_OF_CONDUCT.md)

## License

QuantFlow is licensed under the [MIT License](LICENSE).

## Financial risk disclaimer

QuantFlow is research software. It does not provide investment advice, does not
claim profitable strategies, and does not guarantee availability or execution.
Paper fills and synthetic results are not evidence of real-market performance.
