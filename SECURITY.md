# SECURITY.md - Security Policy

## Supported Versions

| Version | Supported          |
| ------- | ------------------ |
| 1.x     | :white_check_mark: |
| < 1.0   | :x:                |

## Reporting a Vulnerability

We take security seriously. If you discover a security vulnerability, please report it responsibly.

### How to Report

1. **Do NOT** open a public issue
2. Email: security@georgepricop.com
3. Include:
   - Description of the vulnerability
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if available)

### Response Timeline

- **Acknowledgment**: Within 48 hours
- **Initial Assessment**: Within 5 business days
- **Fix Development**: Depends on severity
- **Disclosure**: After fix is released

### Security Best Practices

When using PyAutokit:

1. **API Keys**: Never hardcode API keys. Use environment variables or `.env` files.
2. **Encryption**: Use strong passwords for `SecurityUtils.encrypt_file()`
3. **Email**: Never commit email credentials. Use `EMAIL_PASSWORD` env var.
4. **GitHub Token**: Store `GITHUB_TOKEN` securely, never in code.
5. **Web Scraping**: Respect `robots.txt` and rate limits.

### Known Security Considerations

- `SecurityUtils` uses Fernet encryption (AES-128) - use strong passwords
- `PlaywrightUtils` can execute JavaScript - be careful with untrusted URLs
- `EmailClient` sends emails via SMTP - validate recipient addresses
- `GitHubClient` requires token with minimal required permissions

### Dependencies

We use Dependabot to monitor dependencies for security updates.
Run `pip-audit` to check for known vulnerabilities:

```bash
pip install pip-audit
pip-audit
```

## Security Resources

- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [Python Security Best Practices](https://python.readthedocs.io/en/stable/library/security_warnings.html)
- [PyPI Security](https://pypi.org/security/)