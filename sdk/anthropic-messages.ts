import Anthropic from "@anthropic-ai/sdk";

// Leave /v1 off — the Anthropic SDK appends /v1/messages automatically.
const client = new Anthropic({
  baseURL: process.env.ANTHROPIC_BASE_URL ?? "https://api.keyroute.dev",
  apiKey: process.env.KEYROUTE_API_KEY,
});

async function main() {
  const msg = await client.messages.create({
    model: "claude-sonnet-5-6",
    max_tokens: 256,
    messages: [{ role: "user", content: "Reply OK" }],
  });

  console.log(msg.content);
  console.log("usage:", msg.usage);
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
