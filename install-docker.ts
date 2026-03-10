import { $ } from "bun";

console.log("==> Installing Docker...");

await $`apt-get update -qq`;
await $`apt-get install -y ca-certificates curl gnupg`;
await $`install -m 0755 -d /etc/apt/keyrings`;
await $`bash -c "curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg"`;
await $`chmod a+r /etc/apt/keyrings/docker.gpg`;
await $`bash -c 'echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu noble stable" > /etc/apt/sources.list.d/docker.list'`;
await $`apt-get update -qq`;
await $`apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin`;
await $`systemctl enable --now docker`;
await $`usermod -aG docker zac`;
await $`usermod -aG docker claude`;

console.log("Docker installed.");
