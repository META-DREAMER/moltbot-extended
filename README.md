# moltbot-extended

Extended [Moltbot](https://github.com/moltbot/moltbot) Docker image with development tools and AI CLIs.

## Image

```
ghcr.io/meta-dreamer/moltbot-extended:main
```

## Included Tools

### Shell
- zsh (set as default shell)

### Media Processing
- ffmpeg
- imagemagick

### Build Tools
- build-essential (gcc, make, etc.)
- python3, python3-pip, python3-venv

### CLI Utilities
- jq
- curl, wget
- git
- unzip
- ripgrep (rg)
- fd-find (fd)
- [gh](https://cli.github.com/) - GitHub CLI

### Package Managers
- [Homebrew](https://brew.sh/) (Linuxbrew) - Install additional tools on-demand
- [uv](https://github.com/astral-sh/uv) - Fast Python package manager from Astral
- npm (for Node.js packages)

### AI CLIs
- [Claude Code](https://claude.ai/code) - Anthropic's CLI for Claude
- [Gemini CLI](https://github.com/google/gemini-cli) - Google's Gemini CLI
- [OpenCode](https://github.com/opencode-ai/opencode) - AI coding assistant

## Build Schedule

- On push to `main` branch
- Weekly (Sunday 2am UTC) to pick up base image updates
- Manual trigger via workflow_dispatch

## Architectures

- linux/amd64
- linux/arm64

## Notes

- Homebrew analytics and auto-update are disabled by default
- Use `brew install <package>` to install additional tools as needed
