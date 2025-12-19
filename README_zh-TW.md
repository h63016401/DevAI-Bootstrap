# DevAI-Bootstrap

一行指令搞定！在 Ubuntu 上快速建立 AI 輔助開發環境。

**[English Version](README.md)**

---

## 會安裝什麼？

- **Node.js** - 最新 LTS 版本 (22.x)，透過 NodeSource 安裝
- **npm** - 設定使用 `~/.npm-global`，不需要 sudo 權限
- **Claude Code CLI** - Anthropic 的 AI 程式助手
- **OpenAI Codex CLI** - OpenAI 的 AI 程式助手
- **Google Gemini CLI** - Google 的 AI 程式助手

---

## 特色

- 🚀 一行指令完成安裝
- 🔒 不需要 `sudo npm install -g`
- 🧠 AI 程式助手開箱即用
- 🧩 適合 VM、容器、邊緣運算開發環境
- 🧼 乾淨、可重複的設定

---

## 支援平台

- Ubuntu 20.04
- Ubuntu 22.04
- Ubuntu 24.04
- WSL2（Windows 子系統 Linux）
- Raspberry Pi（Ubuntu 系統）

---

## 快速開始

### 一行指令安裝

```bash
curl -fsSL https://raw.githubusercontent.com/h63016401/DevAI-Bootstrap/main/install_dev_ai_tools.sh | bash
```

### 手動安裝

```bash
git clone https://github.com/h63016401/DevAI-Bootstrap.git
cd DevAI-Bootstrap
chmod +x install_dev_ai_tools.sh
./install_dev_ai_tools.sh
```

---

## 安裝完成後

安裝完成後，開啟新的終端機視窗，或執行：

```bash
source ~/.bashrc
```

接著驗證安裝是否成功：

```bash
claude --version
codex --version
gemini --version
```

---

## 設定方式

### Claude Code

設定 Anthropic API 金鑰：

```bash
export ANTHROPIC_API_KEY="你的-api-金鑰"
```

或透過瀏覽器登入：

```bash
claude login
```

### OpenAI Codex

設定 OpenAI API 金鑰：

```bash
export OPENAI_API_KEY="你的-api-金鑰"
```

### Google Gemini

設定 Google API 金鑰：

```bash
export GEMINI_API_KEY="你的-api-金鑰"
```

或透過瀏覽器登入：

```bash
gemini auth login
```

---

## 常見問題

### 安裝後找不到指令

記得重新載入 shell 設定：

```bash
source ~/.bashrc
```

### 權限問題

這個腳本會把 npm 設定成使用者層級的全域目錄（`~/.npm-global`），避免權限問題。如果還是遇到問題，檢查一下 PATH 有沒有正確設定：

```bash
echo $PATH | grep npm-global
```

---

## 授權條款

MIT License

---

## 貢獻

歡迎提 Issue 和 Pull Request！
