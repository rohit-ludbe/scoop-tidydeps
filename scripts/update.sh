#!/usr/bin/env bash
# Rewrites bucket/tidydeps.json for the version tidydeps.com currently ships.
# Reads latest.json for the version and the release's SHA256SUMS for the hashes.
set -euo pipefail
base=https://tidydeps.com/downloads
version=$(curl -fsSL "$base/latest.json" | jq -r .version)
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "bad version: $version" >&2; exit 1; }
sums=$(curl -fsSL "$base/TidyDeps-$version-SHA256SUMS.txt")
sha() { awk -v f="$1" '$2==f || $2=="*"f {print $1}' <<<"$sums"; }
gui=$(sha "TidyDeps-$version-windows.exe"); cli=$(sha "TidyDeps-$version-windows-cli.exe")
[[ ${#gui} == 64 && ${#cli} == 64 ]] || { echo "missing checksums for $version" >&2; exit 1; }

jq -n --arg v "$version" --arg gui "$gui" --arg cli "$cli" --arg base "$base" '{
  version: $v,
  description: "Find and clear build folders, package caches and old installers on every drive.",
  homepage: "https://tidydeps.com",
  license: { identifier: "Proprietary", url: "https://tidydeps.com/terms" },
  notes: "Free to scan and clear up to 1 GB. Unlock unlimited clearing at https://tidydeps.com/#pricing",
  architecture: { "64bit": {
    url: ["\($base)/TidyDeps-\($v)-windows.exe#/TidyDeps.exe", "\($base)/TidyDeps-\($v)-windows-cli.exe#/tidydeps-cli.exe"],
    hash: [$gui, $cli]
  } },
  bin: ["tidydeps-cli.exe", ["tidydeps-cli.exe", "tidydeps"]],
  shortcuts: [["TidyDeps.exe", "TidyDeps"]],
  checkver: { url: "\($base)/latest.json", jsonpath: "$.version" },
  autoupdate: { architecture: { "64bit": {
    url: ["\($base)/TidyDeps-$version-windows.exe#/TidyDeps.exe", "\($base)/TidyDeps-$version-windows-cli.exe#/tidydeps-cli.exe"]
  } }, hash: { url: "\($base)/TidyDeps-$version-SHA256SUMS.txt" } }
}' > bucket/tidydeps.json
echo "tidydeps $version"
