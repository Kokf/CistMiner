#!/usr/bin/env bash
set -euo pipefail

if (( $# )); then
  echo "Usage: $0 (no arguments)" >&2
  exit 2
fi

script=$(realpath -- "${BASH_SOURCE[0]}")
cd -- "${script%/*}/.."
if [[ ! -f ./CistMiner || ! -x ./CistMiner ]]; then
  echo "Expected an executable CistMiner in the package root." >&2
  exit 1
fi

if [[ ! -e miner.toml && ! -L miner.toml ]]; then
  ./CistMiner init -d 0
  ./CistMiner check-config -c miner.toml
  echo "Mining has not started. Review $PWD/miner.toml, then run this script again."
  exit 0
fi

if [[ ! -f miner.toml ]]; then
  echo "Expected miner.toml to be a regular file." >&2
  exit 1
fi
./CistMiner check-config -c miner.toml
exec ./CistMiner mine -c miner.toml
