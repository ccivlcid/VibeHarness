# Setup — Dev Environment

> This command is part of the VibeHarness framework. Read CLAUDE.md rules first.

Guide non-developers through installing necessary tools. All instructions must be completable via copy-paste.

## Pre-Project Check

Before starting a project, verify required tools are installed. If not, guide the installation.

Verification commands (in terminal):
```bash
node --version    # Node.js
npm --version     # npm
python --version  # Python
git --version     # Git
```

## Node.js Installation (for web projects)

### Mac
```
Guide for non-developer:
1. Go to https://nodejs.org in your browser
2. Click the green button (LTS) to download
3. Open the downloaded file and click "Continue" to install
4. After installation, close and reopen the terminal
```

### Windows
```
Guide for non-developer:
1. Go to https://nodejs.org in your browser
2. Click the green button (LTS) to download
3. Open the downloaded file and click "Next" to install
4. After installation, close and reopen Command Prompt
```

## Python Installation (for AI/data projects)

### Mac
```
Guide for non-developer:
1. Go to https://www.python.org/downloads/ in your browser
2. Click the yellow "Download Python" button
3. Open the downloaded file and click "Continue" to install
4. After installation, close and reopen the terminal
```

### Windows
```
Guide for non-developer:
1. Go to https://www.python.org/downloads/ in your browser
2. Click the yellow "Download Python" button
3. When opening the installer, CHECK the "Add Python to PATH" checkbox at the bottom
4. Click "Install Now"
5. After installation, close and reopen Command Prompt
```

## Git Installation

### Mac
```
Guide for non-developer:
Open terminal and paste this, then press Enter:
xcode-select --install
Click "Install" when the popup appears.
```

### Windows
```
Guide for non-developer:
1. Go to https://git-scm.com in your browser
2. Click "Download for Windows"
3. Open the downloaded file and click "Next" to install
4. After installation, close and reopen Command Prompt
```

## How to Open Terminal

When non-developer asks "What's a terminal?":

### Mac
```
1. Press Command + Space on your keyboard
2. Type "Terminal"
3. Click the "Terminal" app
```

### Windows
```
1. Press the Windows key on your keyboard
2. Type "cmd" or "Command Prompt"
3. Click "Command Prompt"
```

## Verify Installation

After installing a tool, always run the verification command. If a version number appears, tell them it's successful.

```
Paste this and press Enter:
node --version

If you see a number, it worked! (e.g., v20.11.0)
If nothing appears or you see an error, let me know.
```

## Guidance Principles

- List every step with numbers (1, 2, 3...)
- Provide commands that can be completed via copy-paste
- Tell them what to expect ("if you see a number, it worked")
- Install one tool at a time. Multiple simultaneous installs cause confusion
- Never forget to say "close and reopen terminal after installation"

$ARGUMENTS