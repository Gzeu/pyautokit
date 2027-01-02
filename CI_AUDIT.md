# CI audit — pyautokit

Last detected failure: test (ubuntu-latest, 3.12): /home/runner/work/_temp/c4cece68-c477-4f97-a474-c9426fae0bc0.sh: line 1: pytest: command not found · test (windows-latest, 3.9): [command]"C:\Program Files\Git\bin\git.exe" submodule foreach --recursive "git config --local --show-origin --name-only --get-regexp remote.origin.url" · test (mac

## Verification checklist
- `permissions: contents: read` in workflow
- `cache:` only when a lockfile is committed (npm / pnpm / yarn / pip / Cargo.lock)
- Build and test commands match the detected stack (Python)
- No secrets in env; no dependency upgrade before CI is green

## Local reproduction
```
python -m venv .venv
```
