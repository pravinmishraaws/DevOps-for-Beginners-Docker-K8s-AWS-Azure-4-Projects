# Optional: the free route for Claude Code (OpenRouter)

Some later sections end with an optional **AI-assisted assignment**, where an AI coding tool such as **Claude Code** reviews or audits what you built. You do not need it to finish the course.

Claude Code needs a paid Claude plan or an Anthropic Console account; the free Claude plan does not include it. If you have neither, you can point Claude Code at **OpenRouter**, a service that forwards requests to many models, including some free ones.

## Read this first: the honest limitations

- **Free models are not Claude.** OpenRouter's own guide says Claude Code is built for Anthropic's models and may not work correctly with others.
- **Anthropic does not support it.** Anthropic's documentation says it does not support routing Claude Code to non-Claude models through a gateway.
- **Free models have limits.** At the time of writing: 20 requests a minute and 50 a day, or 1,000 a day once you have bought at least 10 dollars of credits.

So use this route to **learn the workflow**, not as a replacement. Limits and models change: always check the latest on [OpenRouter's limits page](https://openrouter.ai/docs/api-reference/limits).

## Setup

These steps follow [OpenRouter's Claude Code guide](https://openrouter.ai/docs/guides/guides/claude-code-integration) and [Claude Code's install page](https://code.claude.com/docs/en/setup). If anything here differs from those pages, follow the official pages.

### 1. Install Claude Code

In your Ubuntu (WSL) or Mac terminal:

```bash
curl -fsSL https://claude.ai/install.sh | bash
claude --version
```

### 2. Create an OpenRouter API key

Sign up at [openrouter.ai](https://openrouter.ai), open **Keys**, and create a key. Treat it like a password: never paste it into a chat, a screenshot or a Git repository.

### 3. Choose a free model

On OpenRouter's model list, filter for free models. Their IDs end in `:free`. Copy the ID of the model you want.

### 4. Point Claude Code at OpenRouter

Add these lines to your shell profile (`~/.bashrc` on Ubuntu, `~/.zshrc` on Mac). Keep them in this order:

```bash
export OPENROUTER_API_KEY="<your-openrouter-api-key>"
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
export ANTHROPIC_API_KEY=""
export ANTHROPIC_DEFAULT_SONNET_MODEL="<the-free-model-id>"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="<the-free-model-id>"
```

- The base URL is `https://openrouter.ai/api`, **not** `.../api/v1`.
- `ANTHROPIC_API_KEY` must be empty.
- Do not put these in a project `.env` file, and never commit them.

Then reload your profile (`source ~/.bashrc` or `source ~/.zshrc`).

### 5. Check it

Start `claude` and type `/status`. It should show the auth token from `ANTHROPIC_AUTH_TOKEN` and the base URL `https://openrouter.ai/api`. If you were signed in to Claude Code with an Anthropic account before, run `/logout` first and start `claude` again.

## Safety rules

- Never give an AI tool your `.pem` keys, passwords, AWS access keys or tokens.
- Read every command it suggests before you run it, especially anything with `sudo`, `rm` or a cloud resource.
- You stay responsible for what runs on your account.
