# OpenClaw + Bird Integration

This directory contains examples for using Bird CLI with OpenClaw research skills.

## Quick Setup

```bash
# 1. Set Chrome profile for Bird
export BIRD_CHROME_DIR="$HOME/.gemini/antigravity-browser-profile/Default"

# 2. Add to your ~/.zshrc
echo 'export BIRD_CHROME_DIR="$HOME/.gemini/antigravity-browser-profile/Default"' >> ~/.zshrc
source ~/.zshrc

# 3. Verify authentication
bird whoami
```

## reddit-research Skill

The [reddit-research skill](https://github.com/davidkimai/reddit-research-skill) automatically detects and uses Bird CLI for X search.

```bash
cd ~/.claude/skills/reddit-research/scripts

# X only
python3 last30days.py "AI tools" --sources=x

# Both Reddit + X
python3 last30days.py "AI tools"

# Quick mode
python3 last30days.py "AI tools" --quick
```

## Usage in OpenClaw Agents

Bird works seamlessly in agent workflows:

```
"Research AI agents on Twitter, find discussions about Claude Code"
```

The agent will:
1. Detect Bird CLI is available
2. Use your Chrome profile for authentication
3. Search X for relevant tweets
4. Return structured results

## Troubleshooting

### Bird Not Detected

```bash
# Check if bird is installed
which bird
bird --version

# Check Chrome profile
ls "$BIRD_CHROME_DIR"
```

### Authentication Failed

```bash
# Verify browser session
bird check

# Re-login to x.com in Chrome
# Then retry
bird whoami
```

### Profile Not Found

```bash
# Find your Chrome profile
ls "$HOME/Library/Application Support/Google/Chrome/"

# Set explicitly
export BIRD_CHROME_DIR="$HOME/Library/Application Support/Google/Chrome/Profile 1"
```
