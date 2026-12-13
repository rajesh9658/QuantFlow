# Contributing to QuantFlow

Thank you for contributing. QuantFlow is a financial research framework, and
every change must preserve paper-trading safety and financial correctness.

## Development setup

- Python 3.12+
- Node.js 20+
- Docker and Docker Compose
- PostgreSQL and Redis for integration tests

Copy `.env.example` to `.env`, keep `APP_ENV=development` or `APP_ENV=test`,
and never use live exchange credentials.

## Workflow

1. Create a focused branch from `main`.
2. Make the smallest coherent change.
3. Add or update focused tests.
4. Run backend and frontend checks.
5. Open a pull request with motivation, behavior changes, and verification.

## Coding conventions

- Python: Ruff formatting/linting and strict mypy typing.
- TypeScript: existing ESLint-free TypeScript/Vite conventions; run `tsc --noEmit`.
- Prefer deterministic, synthetic fixtures.
- Do not add live order submission or weakening risk controls.

## Financial calculation requirements

- Use decimal-safe or explicitly justified arithmetic for financial values.
- Preserve fee, slippage, commission, ledger, and tax-reserve behavior.
- Add regression tests for boundary and rejection cases.
- Do not alter assertions merely to achieve a passing test.
- Never present synthetic or backtest results as profitability evidence.

## Strategy contributions

Strategies must explicitly implement paper-safe behavior, process events
through the existing event bus, respect risk limits, and include deterministic
tests. Strategies must not introduce exchange credentials or live order paths.

## Commit conventions

Use concise conventional-style subjects such as `fix(risk): reject oversize order`
or `docs: add paper trading setup`.

## Pull request requirements

- Describe changed behavior and safety impact.
- Link relevant tests and documentation.
- Include commands and results for verification.
- Do not include credentials, account data, private datasets, or production logs.
