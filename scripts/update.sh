#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

metadata=packages/release.json
url=$(jq -er .url "$metadata")
download=$(nix store prefetch-file --refresh --json "$url")
archive=$(jq -er .storePath <<< "$download")
hash=$(jq -er .hash <<< "$download")
version=$(dpkg-deb --field "$archive" Version)
architecture=$(dpkg-deb --field "$archive" Architecture)
[[ "$architecture" == amd64 && "$version" =~ ^[0-9]+(\.[0-9]+)+$ ]]

if [[ "$hash" == "$(jq -er .hash "$metadata")" ]]; then
  printf 'Viber %s is current.\n' "$version"
  exit 0
fi

jq -n --arg version "$version" --arg url "$url" --arg hash "$hash" \
  '{version: $version, url: $url, hash: $hash}' > "$metadata"
printf 'Updated Viber to %s.\n' "$version"
