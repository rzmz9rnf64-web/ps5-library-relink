#!/usr/bin/env bash
set -euo pipefail
taskRoot="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
taskCache="${PS5_LIBRARY_SDK_CACHE:-$HOME/.cache/ps5-library}"
mkdir -p "$taskRoot/.deps" "$taskCache"
taskSdkZip="$taskRoot/.deps/sdk-v0.43.zip"
taskLibraries="$taskRoot/.deps/pacbrew-v0.40.2.tar.gz"
if [[ ! -f "$taskSdkZip" ]]; then
    curl --fail --location --retry 3 --output "$taskSdkZip" https://github.com/ps5-payload-dev/sdk/releases/download/v0.43/ps5-payload-sdk.zip
fi
if [[ ! -f "$taskLibraries" ]]; then
    curl --fail --location --retry 3 --output "$taskLibraries" https://github.com/ps5-payload-dev/pacbrew-repo/releases/download/v0.40.2/ps5-payload-dev.tar.gz
fi
echo "a9cc9929f21b2b2c5d5b309f3bab4997067c45281c0622cf4838b1aecba66fcb  $taskSdkZip" | sha256sum --check
echo "a85f65de418a8e6a898c6c3e3c870d50fff7618a200e4dd59ea9692af6ecec4d  $taskLibraries" | sha256sum --check
unzip -oq "$taskSdkZip" -d "$taskCache"
tar -xzf "$taskLibraries" -C "$taskCache" --strip-components=1 opt/ps5-payload-sdk/target/user/homebrew
printf 'SDK ready: %s/ps5-payload-sdk\n' "$taskCache"
