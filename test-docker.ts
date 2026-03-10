import { $ } from "bun";

console.log("==> Testing Docker with cowsay...");

await $`sudo -u claude docker run --rm ubuntu:24.04 bash -c "apt-get update -qq && apt-get install -y -qq cowsay > /dev/null && /usr/games/cowsay 'moo'"`;

console.log("Docker is working.");
