const fs = require("node:fs");
const path = require("node:path");
const { execFileSync } = require("node:child_process");

const root = __dirname;
const first = path.join(root, "source.part01");
const second = path.join(root, "source.part02");
const archive = path.join(root, "source.tar.xz");

for (const file of [first, second]) {
  if (!fs.existsSync(file)) {
    throw new Error(`Required source archive part is missing: ${path.basename(file)}`);
  }
}

fs.writeFileSync(archive, Buffer.concat([
  fs.readFileSync(first),
  fs.readFileSync(second)
]));

execFileSync("tar", ["-xJf", archive, "-C", root], { stdio: "inherit" });
console.log("Ödev Kutusu source archive extracted.");
