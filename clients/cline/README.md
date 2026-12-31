# Cline & Cursor Setup

## Cline (Claude via Anthropic native endpoint)

Use the Anthropic provider so `cache_control` prompt caching passes straight through:

- **API Provider**: `Anthropic`
- **Anthropic API Key**: `sk-your-keyroute-key`
- **Use custom base URL**: `https://api.keyroute.dev` *(no `/v1` — Cline appends it)*
- **Model**: `claude-sonnet-5-6`

## Cline (GPT, Gemini, DeepSeek, Qwen, Kimi, GLM)

- **API Provider**: `OpenAI Compatible`
- **Base URL**: `https://api.keyroute.dev/v1` *(include `/v1`)*
- **API Key**: `sk-your-keyroute-key`
- **Model ID**: `gpt-6.2-sol` (see full list at https://keyroute.dev/models)

## Cursor

Open **Settings -> Models -> Override OpenAI Base URL**:

- **Base URL**: `https://api.keyroute.dev/v1`
- **API Key**: `sk-your-keyroute-key`
- **Model**: `claude-sonnet-5-6` or `gpt-6.2-sol`

## Note on Roo Code

Roo Code was discontinued on May 15, 2026 and its repository is archived. If you still run its last release, select **OpenAI Compatible** and enter the same values shown above for Cline.
