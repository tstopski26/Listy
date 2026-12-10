# OpenClaw + Listy: New Mac Mini Rebuild Guide

Use this guide to recreate your entire **SAM + Listy** setup on a new Mac Mini from scratch.

---

## 1. Install Prerequisites (Homebrew)
```bash
# Install Homebrew (if not installed)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install OpenClaw, GitHub CLI, Google Chrome, and Ollama
brew install openclaw gh ollama
brew install --cask google-chrome
```

---

## 2. Clone `Listy` & Restore Custom Skills
1. Sign into GitHub CLI:
   ```bash
   gh auth login
   gh auth setup-git
   ```
2. Clone this repo into your OpenClaw workspace:
   ```bash
   mkdir -p ~/.openclaw/workspace/listings-drafts
   git clone https://github.com/tstopski26/Listy.git ~/.openclaw/workspace/Listy
   ```
3. Restore your custom skills from `workspace-backup/`:
   ```bash
   mkdir -p ~/.openclaw/workspace/skills/reselling
   cp ~/.openclaw/workspace/Listy/workspace-backup/skills/reselling/SKILL.md ~/.openclaw/workspace/skills/reselling/SKILL.md

   mkdir -p ~/.openclaw/workspace/skills/tax-strategist
   cp ~/.openclaw/workspace/Listy/workspace-backup/skills/tax-strategist/SKILL.md ~/.openclaw/workspace/skills/tax-strategist/SKILL.md

   mkdir -p ~/.openclaw/workspace/skills/social-media-strategist
   cp ~/.openclaw/workspace/Listy/workspace-backup/skills/social-media-strategist/SKILL.md ~/.openclaw/workspace/skills/social-media-strategist/SKILL.md

   mkdir -p ~/.openclaw/agents/main/agent/workshop-skills/nifty-draft-listing
   cp ~/.openclaw/workspace/Listy/workspace-backup/skills/nifty-draft-listing/SKILL.md ~/.openclaw/agents/main/agent/workshop-skills/nifty-draft-listing/SKILL.md
   ```
4. Create your photo staging folder:
   ```bash
   mkdir -p ~/Desktop/"photos for Listy"/_processed
   ```

---

## 3. Pull Local Ollama Models (Fallback LLM + Memory Embeddings)
```bash
ollama serve
ollama pull gemma4:e4b
ollama pull nomic-embed-text
```

Configure OpenClaw to use them:
```bash
openclaw config set models.providers.ollama '{"baseUrl":"http://127.0.0.1:11434","apiKey":"ollama-local","api":"ollama","models":[{"id":"gemma4:e4b","name":"gemma4:e4b"}]}'
openclaw models fallbacks add ollama/gemma4:e4b
openclaw config set memory.search '{"provider":"ollama","model":"nomic-embed-text"}'
```

To build the `nomic-embed-text` memory index cleanly:
```bash
openclaw gateway stop
openclaw memory status --index --agent main
openclaw gateway start
```

---

## 4. Connect Channels & Search

### Telegram Bot (`@thomas_listy_bot`)
1. Get your bot token from **@BotFather** (`/mybots` → API Token).
2. Add it to OpenClaw (masked) and lock DMs to your Telegram user ID (`9083835310`):
   ```bash
   openclaw channels add --channel telegram --token <YOUR_BOTFATHER_TOKEN>
   openclaw config set channels.telegram.dmPolicy '"allowlist"'
   openclaw config set channels.telegram.allowFrom '["9083835310"]'
   openclaw config set channels.telegram.groups '{"*":{"requireMention":true}}'
   openclaw channels status --probe
   ```

### Brave Search (`web_search`)
1. Run the wizard and choose **Brave** (enter your Brave Search API key masked):
   ```bash
   openclaw configure --section web
   ```
   *(Or configure in Control UI → **Settings → Search** → **Brave Search**.)*

### GitHub Identity (for `github_publish` / agent repo actions)
- In OpenClaw Control UI, ask SAM: *"open GitHub Identity settings"* and sign in as `tstopski26`.

---

## 5. Browser & Nifty.ai Login
1. Ask SAM in OpenClaw: *"Open Nifty.ai in the OpenClaw browser so I can sign in."*
2. Sign in with **email + password** (Google OAuth blocks automated Chromium).
3. Once signed in, SAM can create **Draft-only** listings via the `nifty-draft-listing` skill.

---

## 6. Recreate Dashboard Widget & Nightly Automation
Once OpenClaw is running on the new Mac Mini, just ask **SAM**:
1. *"Create and pin the **Listy** widget on my dashboard (Quick Intake Form + Net Profit Estimator for eBay TRS, Poshmark, Mercari)."*
2. *"Add the `Reselling Specialist` sub-agent section to `AGENTS.md` and set my identity to SAM."*
3. *"Create a **Nightly Memory Save** automation at 11:30 PM `America/New_York` to review daily notes, update `MEMORY.md`, and refresh `nomic-embed-text` embeddings."*

---

## 7. Security Reminders
- **Never commit API keys or tokens** (Telegram, Brave, Google, GitHub, Nifty) to GitHub.
- Store credentials only via `openclaw configure`, **Settings**, or OpenClaw's masked flows.
