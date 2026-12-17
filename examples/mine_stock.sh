#!/usr/bin/env bash
# Use a reviewed file so wallet, worker and endpoint values stay out of argv.
set -euo pipefail
dir="$(cd -- "$(dirname -- "$0")/.." && pwd)"
miner="${MINER:-$dir/CistMiner}"
config="${CONFIG:-$dir/miner.toml}"
if [[ ! -f "$config" ]]; then
  echo "Create a private miner.toml with CistMiner init before running this example." >&2
  exit 1
fi
if [[ ! -x "$miner" ]]; then
  echo "Install the signed Linux package or set MINER to the verified executable." >&2
  exit 1
fi
exec "$miner" mine --config "$config" --profile stock
