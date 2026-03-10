import { $ } from "bun";
import { join } from "path";

const dir = import.meta.dir;

async function run(script: string) {
  await $`bun run ${join(dir, script)}`;
}

await run("make-claude-user.ts");
await run("install-docker.ts");
await run("install-tmux.ts");
await run("test-docker.ts");

console.log(`
Setup complete.
  - Log out and back in (or run 'newgrp docker') to use Docker as zac without sudo.
  - Run 'tailscale up' and follow the auth URL to join your Tailscale network.
`);
