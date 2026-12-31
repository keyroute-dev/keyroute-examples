# KeyRoute Examples

Copy-paste configs and minimal scripts for connecting coding agents and SDKs to [KeyRoute](https://keyroute.dev) — one API key across 20 frontier models (Claude, GPT, Gemini, DeepSeek, Qwen, Kimi, GLM, MiniMax, Grok, StepFun).

## Endpoints

| Protocol | Base URL | Notes |
| :--- | :--- | :--- |
| Anthropic native (`/v1/messages`) | `https://api.keyroute.dev` | Leave `/v1` off; Anthropic SDKs and Claude Code append it. Supports `cache_control` passthrough. |
| OpenAI-compatible (`/v1/chat/completions`, `/v1/responses`) | `https://api.keyroute.dev/v1` | Include `/v1`. Works with Codex CLI, OpenCode, Cline, Cursor, and OpenAI SDKs. |

## What's in this repo

- [`clients/claude-code/settings.example.json`](clients/claude-code/settings.example.json) — Claude Code (`~/.claude/settings.json`)
- [`clients/codex/config.example.toml`](clients/codex/config.example.toml) — Codex CLI (`~/.codex/config.toml` via Responses API)
- [`clients/opencode/opencode.example.jsonc`](clients/opencode/opencode.example.jsonc) — OpenCode 2 (`~/.config/opencode/opencode.jsonc`)
- [`clients/cline/README.md`](clients/cline/README.md) — Cline (Anthropic native + OpenAI Compatible) and Cursor setup
- [`sdk/anthropic-messages.ts`](sdk/anthropic-messages.ts) — Minimal TypeScript example with `@anthropic-ai/sdk`
- [`sdk/openai-chat.py`](sdk/openai-chat.py) — Minimal Python example with `openai`
- [`scripts/check-prompt-cache.sh`](scripts/check-prompt-cache.sh) — Two-request `curl` check verifying `cache_creation_input_tokens` and `cache_read_input_tokens` on any Anthropic-compatible endpoint

## Quick sanity check

```bash
export KEYROUTE_API_KEY="sk-your-keyroute-key"

curl https://api.keyroute.dev/v1/chat/completions \
  -H "Authorization: Bearer $KEYROUTE_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "deepseek-v4.1-flash-1214",
    "messages": [{"role": "user", "content": "Reply OK"}]
  }'
```

## Links

- Models & Pricing: https://keyroute.dev/models
- Live Status: https://keyroute.dev/status
- Docs: https://keyroute.dev/docs
- Coding Agents Guide: https://keyroute.dev/guides/coding-agents
- OpenRouter Comparison (0% credit fee): https://keyroute.dev/guides/openrouter-alternative
- Ways to Pay (Cards, Apple/Google Pay, Pix, UPI, local wallets, crypto): https://keyroute.dev/guides/pay-without-us-card
