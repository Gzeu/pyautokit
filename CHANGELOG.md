# CHANGELOG

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-02-18

### Added
- **File Organizer**: Organize files by extension, date, category, or size
- **Web Scraper**: Ethical web scraping with BeautifulSoup4
- **Email Automation**: SMTP email with templates and bulk sending
- **Backup Manager**: Versioned backups with ZIP/TAR/TAR.GZ compression
- **Log Analyzer**: Parse and analyze log files
- **Data Processor**: CSV/JSON conversion and data transformation
- **Security Utils**: Encryption, hashing, password generation (Fernet, PBKDF2)
- **Blockchain Monitor**: Real-time crypto prices (EGLD, BTC, ETH, BNB, SOL)
- **API Client**: Generic REST client with retry logic
- **GitHub Utils**: Full GitHub API integration (repos, issues, PRs, releases)
- **Playwright Browser**: Multi-browser automation (Chromium, Firefox, WebKit)
- **Task Scheduler**: Cron-like task scheduling
- CLI commands for all modules (`pyautokit-*`)
- Comprehensive test suite with 80%+ coverage
- CI/CD with GitHub Actions (cross-platform, multi-Python)
- Pre-commit hooks configuration
- Makefile for common development tasks
- Dependabot for dependency updates
- Security policy and vulnerability reporting

### Security
- Fernet encryption for file encryption
- Environment variable support for sensitive credentials
- Rate limiting for web scraping
- Token-based authentication for GitHub API

### Documentation
- README with quick start guide
- INSTALLATION.md with detailed setup instructions
- PUBLISHING.md for PyPI maintainers
- CONTRIBUTING.md for contributors
- Working examples in `examples/` directory

## [Unreleased]

### Planned
- Async support for API client
- Database backup module
- Slack/Discord notifications
- AWS S3 backup integration
- More crypto exchanges support
- Plugin system for custom modules