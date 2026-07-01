# Security Policy

This project is local-first and handles sensitive personal finance data. Security reports are welcome.

## Supported versions

The project is pre-release. Security fixes should target the main development branch until the first stable release exists.

## Reporting a vulnerability

Please report vulnerabilities privately to the maintainers once a public contact channel is added to the repository.

Do not publish example databases, notification text, screenshots, account identifiers, card numbers, access tokens or any other real user financial data.

## Security principles

- No bank credentials in the app.
- No backend required for the MVP.
- No personal financial analytics by default.
- No sensitive values in logs.
- Prefer local encryption and secure key storage.
- Allow complete local data deletion.
- Review all permissions before requesting them from the user.
