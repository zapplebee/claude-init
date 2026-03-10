import { $ } from "bun";

console.log("==> Creating claude user...");

await $`useradd -r -s /usr/sbin/nologin claude`.quiet();
await $`passwd -l claude`.quiet();
await $`echo "claude ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/claude`;
await $`echo "zac ALL=(claude) NOPASSWD:ALL" > /etc/sudoers.d/zac-as-claude`;
await $`echo "DenyUsers claude" >> /etc/ssh/sshd_config`;
await $`systemctl reload sshd`;

console.log("claude user created.");
