# Security Policy

## Reporting

Do not open a public issue for a vulnerability or secret disclosure. Repository
maintainers have not published a private security contact in this repository.
Until one is available, use GitHub's private vulnerability reporting feature
if enabled for the repository.

## Sensitive information

- Never commit credentials, API keys, private keys, database passwords, JWT
  secrets, account identifiers, or production logs.
- Use `.env.example` placeholders only.
- If a secret is committed, rotate it immediately. Removing it from the current
  branch does not remove it from Git history.
- Redact exchange responses and configuration dumps in reports.

## Supported versions

No released versions or tags are currently published. The `main` branch and
the current `0.1.0` package metadata are the only baseline. Support policy is
established once a public release is created.

## Trading safety

The supported application mode is paper/cash-spot research. Live execution is
explicitly refused, and vulnerability reports must not enable or provide a live
broker/exchange order path.
