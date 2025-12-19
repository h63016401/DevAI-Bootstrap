# DevAI-Bootstrap

One-command installer for a modern AI-assisted development environment on Ubuntu.

**[繁體中文版說明](README_zh-TW.md)**

---

## What Gets Installed

- **Node.js** - Latest LTS (22.x) via NodeSource
- **npm** - Configured to use `~/.npm-global` (no sudo required)
- **Claude Code CLI** - Anthropic's AI coding assistant
- **OpenAI Codex CLI** - OpenAI's AI coding assistant
- **Google Gemini CLI** - Google's AI coding assistant

---

## Features

- 🚀 One-line installation
- 🔒 No `sudo npm install -g` required
- 🧠 AI coding assistants ready out-of-the-box
- 🧩 Suitable for VM, container, and edge development
- 🧼 Clean, reproducible setup

---

## Supported Platforms

- Ubuntu 20.04
- Ubuntu 22.04
- Ubuntu 24.04
- WSL2 (Windows Subsystem for Linux)
- Raspberry Pi (Ubuntu-based)

---

## Quick Start

### One-Line Install

```bash
curl -fsSL https://raw.githubusercontent.com/h63016401/DevAI-Bootstrap/main/install_dev_ai_tools.sh | bash
```

### Manual Install

```bash
git clone https://github.com/h63016401/DevAI-Bootstrap.git
cd DevAI-Bootstrap
chmod +x install_dev_ai_tools.sh
./install_dev_ai_tools.sh
```

---

## Post-Installation

After installation, open a new terminal or run:

```bash
source ~/.bashrc
```

Then verify the installation:

```bash
claude --version
codex --version
gemini --version
```

---

## Configuration

### Claude Code

Set your Anthropic API key:

```bash
export ANTHROPIC_API_KEY="your-api-key"
```

Or login via browser:

```bash
claude login
```

### OpenAI Codex

Set your OpenAI API key:

```bash
export OPENAI_API_KEY="your-api-key"
```

### Google Gemini

Set your Google API key:

```bash
export GEMINI_API_KEY="your-api-key"
```

Or login via browser:

```bash
gemini auth login
```

---

## Troubleshooting

### Command not found after installation

Make sure to reload your shell configuration:

```bash
source ~/.bashrc
```

### Permission issues

The script configures npm to use a user-level global directory (`~/.npm-global`), avoiding permission issues. If you still encounter problems, check that the PATH is correctly set:

```bash
echo $PATH | grep npm-global
```

---

## License

MIT License

---

## Contributing

Issues and pull requests are welcome!
