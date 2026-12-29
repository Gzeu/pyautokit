# Note de release — Gzeu/pyautokit

Bump sugerat din mesajele de commit: **minor** (major = schimbări incompatibile, minor = funcționalități noi, patch = corecții).
Tag sugerat: verifică local cu `git tag --sort=-v:refname | head -5` și alege următoarea versiune; dacă e primul release, începe cu v1.0.0.

## ✨ Funcționalități noi
- Add Playwright browser automation module
- Add GitHub utils module for repo and issue management

## 🐛 Corecții
- Remove invalid Black formatter check from tests workflow

## 📚 Documentație
- Add complete PyPI setup and publishing guide
- Add comprehensive quick start guide
- Major README update with new modules and improvements
- Add Playwright automation examples

## 🔧 Altele
- add dev tooling and project infrastructure
- Add automated PyPI publishing script
- Update pyproject.toml with GitHub and Playwright support
- Update __init__.py with GitHubUtils and PlaywrightUtils exports
- Add Playwright dependency and browser CLI entry point
- Add comprehensive tests for playwright_utils module
- Add comprehensive tests for github_utils module
- Add comprehensive tests for blockchain_monitor module

