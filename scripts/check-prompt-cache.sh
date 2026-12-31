#!/usr/bin/env bash
# Sends the same long system prompt twice to verify Anthropic native prompt caching.
# Works with KeyRoute (default) or any Anthropic-compatible endpoint via ANTHROPIC_BASE_URL.
set -euo pipefail

: "${KEYROUTE_API_KEY:?Set KEYROUTE_API_KEY first}"
BASE_URL="${ANTHROPIC_BASE_URL:-https://api.keyroute.dev}"
MODEL="${ANTHROPIC_MODEL:-claude-sonnet-5-6}"

PROMPT=$(printf 'KeyRoute prompt cache test line. %.0s' {1..900})

for i in 1 2; do
  echo "=== request $i ($MODEL @ $BASE_URL) ==="
  curl -sS "${BASE_URL}/v1/messages" \
    -H "x-api-key: ${KEYROUTE_API_KEY}" \
    -H "anthropic-version: 2023-06-01" \
    -H "content-type: application/json" \
    -d "{\"model\":\"${MODEL}\",\"max_tokens\":16,
         \"system\":[{\"type\":\"text\",\"text\":\"${PROMPT}\",
         \"cache_control\":{\"type\":\"ephemeral\"}}],
         \"messages\":[{\"role\":\"user\",\"content\":\"Reply OK\"}]}" \
    | grep -oE '"cache_(creation|read)_input_tokens": ?[0-9]+' || true
  [ "$i" -eq 1 ] && sleep 2
done
