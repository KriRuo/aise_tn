# AISE Setup Guide


## Step 1: Open the repo in a Codespace

1. Go to [https://github.com/reto-e/aise_tn](https://github.com/reto-e/aise_tn)
2. Log in with your GitHub account (create a free account at [github.com](https://github.com) if you don't have one)
3. Click the green **Code** button
4. Select the **Codespaces** tab
5. Click **Create codespace on main**

GitHub will provision a cloud-based development environment and open it in your browser.

## AI Unified Process in GitHub Copilot

New Codespaces download a pinned version of the complete
[aiup-core plugin](https://github.com/AI-Unified-Process/marketplace/tree/main/aiup-core)
and register it with GitHub Copilot in VS Code. Wait for the Codespace setup to
finish, then start a new Copilot chat and check **Chat: Open Customizations** >
**Plugins** for `aiup-core`. The existing course skills remain unchanged; when
names overlap, select the skill from `aiup-core` in the customizations editor.

Start the workflow with a product vision in `docs/vision.md`, then use skills
such as `/requirements`, `/entity-model`, and `/use-case-diagram`. See the
[getting started guide](https://github.com/AI-Unified-Process/marketplace/blob/main/docs/getting-started.md).
Plugin support and local plugin registration are experimental in VS Code and
may be restricted by your organization's settings.

The complete plugin checkout is at `.aiup/marketplace/aiup-core` and is
excluded from Git. Copilot supports the plugin's portable skills, but its
Claude-specific sub-agent is not automatically registered as a Copilot agent.
For coverage audits, point Copilot to
`.aiup/marketplace/aiup-core/agents/uc-coverage-layered.md` as the checklist.
Construction skills also require the appropriate separate layer plugins.

To install the plugin in an existing Codespace, run
`bash .devcontainer/install-aiup-core.sh`, then rebuild the container so the
VS Code plugin settings are applied. To update the course version, change the
revision in that script; an existing checkout at another revision is not
overwritten.


## OpenCode

OpenCode is a terminal-based AI coding assistant.

### Install

```bash
curl -fsSL https://opencode.ai/install | bash
```

Open a new terminal after installation to reload `PATH`, then start it with:

```bash
opencode
```

### Select a model

Inside OpenCode, type `/connect` to add a provider. Select **GitHub (Public)** as the provider, then choose the **Claude Haiku** model. Or set it as the default in your `opencode.json`:

```json
{
  "model": "github/claude-haiku"
}
```

---

## Mistral Vibe

Mistral Vibe is a CLI coding agent built by Mistral AI.

### Install

1. Install Mistral Vibe via pip:
   ```bash
   pip install mistral-vibe
   ```

2. start vibe and log in:
   ```bash
   vibe --setup
   ```

---

## Playwright CLI

Playwright CLI is a browser automation tool used for AI-assisted web interactions.

### Install

1. Install the Playwright CLI globally:

   ```bash
   npm install -g @playwright/cli
   ```

2. Install the Chromium browser:

   ```bash
   npx playwright install chromium
   ```

## Atlassion CLI

Create an API Token at https://id.atlassian.com/manage-profile/security/api-tokens

1. Install it and make it executable

   ```bash
   sudo apt-get install -y wget gnupg2
   ```
2. Setup APT repo:
   ```bash
   sudo mkdir -p -m 755 /etc/apt/keyrings
   wget -nv -O- https://acli.atlassian.com/gpg/public-key.asc | sudo gpg --dearmor -o /etc/apt/keyrings/acli-archive-keyring.gpg
   sudo chmod go+r /etc/apt/keyrings/acli-archive-keyring.gpg
   echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/acli-archive-keyring.gpg] https://acli.atlassian.com/linux/deb stable main" | sudo tee /etc/apt/sources.list.d/acli.list > /dev/null
   ```
3. Install ACLI

   ```bash
   sudo apt update
   sudo apt install -y acli
   ```

4. Log in 

   ```bash
   $ echo ATATT...1rko=63D0F137 | acli jira auth login --site "aise-fhnw.atlassian.net" --email "reto.eichholzer@bluewin.ch" --token

   ```