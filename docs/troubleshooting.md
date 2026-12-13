# Troubleshooting

## Backend will not start

- Confirm Python 3.12 is active: `python --version`
- Copy `.env.example` to `.env`
- Confirm `QUANTFLOW_CONFIG_PATH` points to a real configuration file
- Confirm `APP_ENV` is not `live`; live startup is intentionally refused

## PostgreSQL connection fails

- Confirm PostgreSQL is healthy: `docker compose ps`
- Confirm `.env` uses `POSTGRES_HOST=localhost` for native processes
- Docker services override the host internally to `postgres`
- Do not commit database passwords

## Redis connection fails

Redis-backed event features are optional for local paper use. Confirm
`QUANTFLOW_EVENT_BUS_TYPE=in_memory` if Redis is not running.

## Dashboard cannot reach the API

- Confirm the API responds at `/health`
- Confirm `VITE_API_BASE_URL` matches the local API URL
- Confirm `VITE_WS_URL` uses `ws://` locally or `wss://` over HTTPS

## Backtest returns missing-data errors

The backtest engine requires a timestamped CSV with bid, ask, bid size, ask
size, and last fields. It does not fabricate candle depth. See
[PAPER_RESEARCH.md](PAPER_RESEARCH.md).
