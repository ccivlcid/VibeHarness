# Setup - Dev Environment

Use when the user is new or cannot run Node.js, Python, npm, or Git.

## How to Open Terminal

- **Mac**: Press `Command + Space`, type "Terminal", click the app
- **Windows**: Press the Windows key, type "cmd" or "Git Bash", click it

## Guidance Rules

- Give step-by-step numbered instructions
- Use copy-paste commands where possible
- Install one tool at a time
- Tell them to close and reopen the terminal after install
- Tell them what success looks like ("if you see a number, it worked")

## Install Targets

- **Node.js** for web projects → https://nodejs.org (LTS)
- **Python** for AI, data, automation → https://www.python.org/downloads/
  - **Windows: CHECK "Add Python to PATH"** checkbox during install
- **Git** for version control
  - Mac: `xcode-select --install`
  - Windows: https://git-scm.com

## Verify Commands

```bash
node --version
npm --version
python --version
git --version
```

If a version number appears, installation worked.

## Quick Environment Check (Automated)

VibeHarness includes a script that checks all required tools at once:

**Mac/Linux:**
```bash
bash scripts/check-env.sh
```

**Windows (PowerShell):**
```powershell
powershell -ExecutionPolicy Bypass -File scripts/check-env.ps1
```

The script checks Node.js (18+), npm, Git, and Python, then shows what's missing with install links.
