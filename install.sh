#!/usr/bin/env bash
# CistMiner v1.0.0 — Verified Linux x86-64 Installer
# Downloads release artifacts anonymously over HTTPS from GitHub Releases (or installs
# from --local-dir), verifies the pinned Ed25519 publisher key, detached SHA256SUMS.sig,
# and exact archive SHA-256, then installs into a fresh directory or verifies an identical installation.
set -euo pipefail

VERSION="${CISTMINER_VERSION:-1.0.0}"
REPO="Kokf/CistMiner"
PINNED_PUBLISHER_SPKI_SHA256="d768ed65ad3303f7e96233cabe150a4ee744286be8e89584dd247a6a699af952"
DEST=""
LOCAL_DIR=""
CIST_LINK=""

usage() {
  cat <<EOF
CistMiner v${VERSION} Verified Installer (Linux x86-64 · NVIDIA RTX 50 Series SM 12.0)

Usage:
  bash install.sh [--dir <install_path>] [--version <version>] [--local-dir <release_dir>]

Default installation
  ~/.local/share/cistminer/v<version> with the Cist command in ~/.local/bin
  No changes to shell profiles. Installation never starts mining.

Options:
  -d, --dir <PATH>        Portable installation using ./CistMiner only (no Cist link)
  -v, --version <VER>     Release version to install (default: ${VERSION}; env: CISTMINER_VERSION)
  -l, --local-dir <DIR>   Install offline from a local directory containing the archive,
                          SHA256SUMS, SHA256SUMS.sig, and publisher.pem
  -h, --help              Show this help message

Verification requirements:
  - Requires OpenSSL 3+, sha256sum (or shasum), GNU tar, gzip, coreutils and flock.
  - Reinstalling into an existing directory also requires find and cmp.
  - Online installs require curl or wget (anonymous public HTTPS; no GitHub login).
  - Pinned publisher.pem SPKI SHA-256:
      ${PINNED_PUBLISHER_SPKI_SHA256}
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -d|--dir)
      [[ $# -ge 2 && -n "$2" ]] || { echo "Error: --dir requires a path argument" >&2; exit 1; }
      DEST="$2"
      shift 2
      ;;
    --dir=*)
      DEST="${1#*=}"
      [[ -n "$DEST" ]] || { echo "Error: --dir requires a non-empty path" >&2; exit 1; }
      shift
      ;;
    -v|--version)
      [[ $# -ge 2 ]] || { echo "Error: --version requires a version argument" >&2; exit 1; }
      VERSION="$2"
      shift 2
      ;;
    --version=*)
      VERSION="${1#*=}"
      [[ -n "$VERSION" ]] || { echo "Error: --version requires a non-empty value" >&2; exit 1; }
      shift
      ;;
    -l|--local-dir)
      [[ $# -ge 2 && -n "$2" ]] || { echo "Error: --local-dir requires a directory argument" >&2; exit 1; }
      LOCAL_DIR="$2"
      shift 2
      ;;
    --local-dir=*)
      LOCAL_DIR="${1#*=}"
      [[ -n "$LOCAL_DIR" ]] || { echo "Error: --local-dir requires a non-empty path" >&2; exit 1; }
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

# Strip optional leading 'v' (e.g. v1.0.0 -> 1.0.0) and validate strictly.
VERSION="${VERSION#v}"
if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+([a-z]|[.-][0-9A-Za-z.-]+)?$ ]]; then
  echo "Error: Invalid version format: '${VERSION}'" >&2
  exit 1
fi


ARCHIVE="CistMiner-${VERSION}-linux-x86_64.tar.gz"
EXPECTED_TOP="CistMiner-${VERSION}"
if [[ -z "$DEST" ]]; then
  if [[ "${HOME:-}" != /* ]]; then
    echo 'Set HOME to an absolute path or use --dir for a portable installation.' >&2
    exit 1
  fi
  DEST="${HOME%/}/.local/share/cistminer/v${VERSION}"
  CIST_LINK="${HOME%/}/.local/bin/Cist"
fi

command_conflict() {
  echo 'The name Cist is already in use. No existing command or link has been replaced.' >&2
  echo 'Check type -a Cist and ~/.local/bin/Cist, or use --dir for a portable installation.' >&2
  exit 1
}

# Only an existing, working link to this exact version is an idempotent install.
# Bash cannot see aliases or non-exported functions in the parent shell.
check_cist_command() {
  local match
  if alias Cist &>/dev/null || declare -F Cist &>/dev/null; then
    command_conflict
  fi
  if [[ -L "$CIST_LINK" || -e "$CIST_LINK" ]]; then
    [[ -L "$CIST_LINK" && -x "$CIST_LINK" && "$(readlink -- "$CIST_LINK")" == "$DEST_ABS/CistMiner" ]] ||
      command_conflict
  fi
  while IFS= read -r match; do
    [[ "$match" == "$CIST_LINK" ]] || command_conflict
  done < <(type -aP Cist 2>/dev/null || true)
}

# Platform & architecture check
OS="$(uname -s)"
ARCH="$(uname -m)"
if [[ "$OS" != "Linux" || "$ARCH" != "x86_64" ]]; then
  echo "Error: CistMiner requires Linux x86_64 (detected: ${OS} ${ARCH})." >&2
  exit 1
fi

# Mandatory local verification tool checks (fail closed)
if ! command -v flock >/dev/null 2>&1; then
  echo "Error: flock (util-linux) is required to protect installation." >&2
  exit 1
fi
if ! ssl_version="$(openssl version 2>/dev/null)" || [[ ! $ssl_version =~ ^OpenSSL\ ([3-9]|[1-9][0-9]+)\. ]]; then
  echo "Error: openssl (OpenSSL 3+) is required for mandatory Ed25519 signature verification." >&2
  exit 1
fi
if ! command -v tar >/dev/null 2>&1 || ! command -v gzip >/dev/null 2>&1; then
  echo "Error: tar and gzip are required to extract the release archive." >&2
  exit 1
fi
if command -v sha256sum >/dev/null 2>&1; then
  SHA_TOOL="sha256sum"
elif command -v shasum >/dev/null 2>&1; then
  SHA_TOOL="shasum"
else
  echo "Error: sha256sum (or shasum) is required to verify release checksums and publisher key." >&2
  exit 1
fi

sha256_stdin() {
  local result
  if [[ "$SHA_TOOL" == "sha256sum" ]]; then
    result="$(sha256sum)" || return 1
  else
    result="$(shasum -a 256)" || return 1
  fi
  [[ "$result" =~ ^([0-9a-fA-F]{64})[[:space:]] ]] || return 1
  printf '%s\n' "${BASH_REMATCH[1],,}"
}

download_file() {
  local url="$1"
  local out="$2"
  if command -v curl >/dev/null 2>&1; then
    curl --proto '=https' --tlsv1.2 -fsSL -o "$out" "$url"
  elif command -v wget >/dev/null 2>&1; then
    wget --https-only --secure-protocol=TLSv1_2 -q -O "$out" "$url"
  else
    echo "Error: curl or wget is required to download release files over HTTPS." >&2
    exit 1
  fi
}

# Normalize target destination path and verify safety before doing any work.
DEST_CLEAN="${DEST%/}"
if [[ -z "$DEST_CLEAN" || "$DEST" == "/" ]]; then
  echo "Error: Invalid installation directory: '${DEST}'" >&2
  exit 1
fi
if [[ -L "$DEST_CLEAN" ]] || ([[ -e "$DEST_CLEAN" && ! -d "$DEST_CLEAN" ]]); then
  echo "Error: Destination '${DEST_CLEAN}' exists and is not a directory." >&2
  exit 1
fi

DEST_PARENT="$(dirname "$DEST_CLEAN")"
DEST_NAME="$(basename "$DEST_CLEAN")"
if [[ "$DEST_NAME" == "." || "$DEST_NAME" == ".." ]]; then
  echo "Error: Specify an explicit target directory name with --dir (not '.' or '..')." >&2
  exit 1
fi
mkdir -p "$DEST_PARENT"
ABS_PARENT="$(cd "$DEST_PARENT" && pwd -P)"
DEST_ABS="${ABS_PARENT}/${DEST_NAME}"
if [[ "$DEST_ABS" == "/" || ( -z "$CIST_LINK" && "$DEST_ABS" == "$(pwd)" ) ]]; then
  echo "Error: Refusing to atomically replace '${DEST_ABS}'; choose a dedicated subdirectory." >&2
  exit 1
fi
if [[ -n "$CIST_LINK" ]]; then
  check_cist_command
fi

WORK_DIR=""
STAGE_DIR=""
cleanup() {
  if [[ -n "$WORK_DIR" ]]; then rm -rf -- "$WORK_DIR"; fi
  if [[ -n "$STAGE_DIR" ]]; then rm -rf -- "$STAGE_DIR"; fi
}
trap cleanup EXIT

USE_LOCAL=""
if [[ -n "$LOCAL_DIR" ]]; then
  if [[ ! -d "$LOCAL_DIR" ]]; then
    echo "Error: --local-dir does not exist or is not a directory: ${LOCAL_DIR}" >&2
    exit 1
  fi
  USE_LOCAL="$(cd "$LOCAL_DIR" && pwd)"
else
  # Optional convenience: if all 4 signed artifacts exist in a local checkout's releases/v<ver>/, use them.
  SCRIPT_SRC="${BASH_SOURCE[0]:-}"
  if [[ -n "$SCRIPT_SRC" && -f "$SCRIPT_SRC" ]]; then
    SCRIPT_DIR="$(cd "$(dirname "$SCRIPT_SRC")" && pwd)"
    CAND="${SCRIPT_DIR}/releases/v${VERSION}"
    if [[ -f "${CAND}/${ARCHIVE}" && -f "${CAND}/SHA256SUMS" && -f "${CAND}/SHA256SUMS.sig" && -f "${CAND}/publisher.pem" ]]; then
      USE_LOCAL="$CAND"
    fi
  fi
fi

BASE_URL="https://github.com/${REPO}/releases/download/v${VERSION}"

if [[ -n "$USE_LOCAL" ]]; then
  echo "[1/4] Reading local release artifacts from ${USE_LOCAL}..."
  WORK_DIR="$(mktemp -d)"
  SRC_DIR="$WORK_DIR"
  for req in publisher.pem SHA256SUMS SHA256SUMS.sig "$ARCHIVE"; do
    cp -- "$USE_LOCAL/$req" "$SRC_DIR/$req"
  done
else
  if ! command -v curl >/dev/null 2>&1 && ! command -v wget >/dev/null 2>&1; then
    echo "Error: curl or wget is required for online installation (or pass --local-dir <DIR>)." >&2
    exit 1
  fi
  WORK_DIR="$(mktemp -d)"
  SRC_DIR="$WORK_DIR"
  echo "[1/4] Downloading signed release manifest from ${BASE_URL}..."
  download_file "${BASE_URL}/publisher.pem" "${SRC_DIR}/publisher.pem"
  download_file "${BASE_URL}/SHA256SUMS" "${SRC_DIR}/SHA256SUMS"
  download_file "${BASE_URL}/SHA256SUMS.sig" "${SRC_DIR}/SHA256SUMS.sig"
fi

PUB_PEM="${SRC_DIR}/publisher.pem"
SUMS_FILE="${SRC_DIR}/SHA256SUMS"
SIG_FILE="${SRC_DIR}/SHA256SUMS.sig"

echo "[2/4] Verifying pinned publisher key & Ed25519 signature..."
ACTUAL_FP="$(openssl pkey -pubin -in "$PUB_PEM" -outform DER 2>/dev/null | sha256_stdin)" || {
  echo "Error: Failed to parse publisher.pem with openssl." >&2
  exit 1
}
if [[ "$ACTUAL_FP" != "$PINNED_PUBLISHER_SPKI_SHA256" ]]; then
  echo "Error: publisher.pem SPKI SHA-256 fingerprint mismatch!" >&2
  echo "  Expected: ${PINNED_PUBLISHER_SPKI_SHA256}" >&2
  echo "  Actual:   ${ACTUAL_FP}" >&2
  exit 1
fi

SIG_BYTES="$(wc -c < "$SIG_FILE" | tr -d '[:space:]')"
if [[ "$SIG_BYTES" != "64" ]]; then
  echo "Error: Invalid Ed25519 signature length (${SIG_BYTES} bytes, expected 64)." >&2
  exit 1
fi

if ! openssl pkeyutl -verify -pubin -inkey "$PUB_PEM" -rawin \
    -in "$SUMS_FILE" -sigfile "$SIG_FILE" >/dev/null 2>&1; then
  echo "Error: Ed25519 signature verification failed for SHA256SUMS." >&2
  echo "  Ensure OpenSSL 3+ is installed and release files have not been tampered with." >&2
  exit 1
fi

# Extract EXACTLY ONE matching entry for the Linux tarball from the signed SHA256SUMS.
EXPECTED_SHA=""
MATCH_COUNT=0
while IFS= read -r line || [[ -n "$line" ]]; do
  line="${line%$'\r'}"
  [[ -z "$line" ]] && continue
  if [[ "$line" =~ ^([0-9a-fA-F]{64})[[:space:]]+\*?(.+)$ ]]; then
    entry_sha="$(printf '%s' "${BASH_REMATCH[1]}" | tr '[:upper:]' '[:lower:]')"
    entry_name="${BASH_REMATCH[2]}"
    if [[ "$entry_name" == "$ARCHIVE" ]]; then
      EXPECTED_SHA="$entry_sha"
      MATCH_COUNT=$((MATCH_COUNT + 1))
    fi
  fi
done < "$SUMS_FILE"

if (( MATCH_COUNT != 1 )) || [[ -z "$EXPECTED_SHA" ]]; then
  echo "Error: Expected exactly 1 SHA256SUMS entry for '${ARCHIVE}', found ${MATCH_COUNT}." >&2
  exit 1
fi

if [[ -z "$USE_LOCAL" ]]; then
  echo "[3/4] Downloading ${ARCHIVE} and verifying SHA-256..."
  download_file "${BASE_URL}/${ARCHIVE}" "${SRC_DIR}/${ARCHIVE}"
else
  echo "[3/4] Verifying SHA-256 of ${ARCHIVE}..."
fi

ARCHIVE_FILE="${SRC_DIR}/${ARCHIVE}"
ACTUAL_SHA="$(sha256_stdin < "$ARCHIVE_FILE")"
if [[ "$ACTUAL_SHA" != "$EXPECTED_SHA" ]]; then
  echo "Error: SHA-256 mismatch for ${ARCHIVE}!" >&2
  echo "  Expected: ${EXPECTED_SHA}" >&2
  echo "  Actual:   ${ACTUAL_SHA}" >&2
  exit 1
fi

echo "[4/4] Staging and atomically installing into ${DEST_ABS}..."

# Reject any unsafe tar member paths before extracting.
while IFS= read -r member; do
  case "$member" in
    /*|..|../*|*/..|*/../*)
      echo "Error: Refusing archive with unsafe member path: ${member}" >&2
      exit 1
      ;;
  esac
  if [[ "$member" != "$EXPECTED_TOP" && "$member" != "${EXPECTED_TOP}/"* ]]; then
    echo "Error: Unexpected archive root entry: ${member} (expected ${EXPECTED_TOP}/...)" >&2
    exit 1
  fi
done < <(tar -tzf "$ARCHIVE_FILE")

STAGE_DIR="$(mktemp -d "${ABS_PARENT}/.cistminer-stage.XXXXXX")"
tar -xzf "$ARCHIVE_FILE" --strip-components=1 -C "$STAGE_DIR"

if [[ ! -f "${STAGE_DIR}/CistMiner" ]]; then
  echo "Error: Extracted archive is missing CistMiner executable." >&2
  exit 1
fi
chmod 755 "${STAGE_DIR}/CistMiner"

# Verify that Linux can start the executable before publishing the installation.
BIN_VERSION="$("${STAGE_DIR}/CistMiner" --version 2>&1)" || {
  echo "Error: CistMiner could not start during verification (--version)." >&2
  echo "  ${BIN_VERSION}" >&2
  echo "  Check for Linux x86-64, glibc 2.34+ and permission to execute files here." >&2
  exit 1
}

[[ $BIN_VERSION == "CistMiner $VERSION" ]] || { echo "Unexpected binary version." >&2; exit 1; }
PRESERVED_CONFIG=0
# Serialize publication in this parent and never move aside an arbitrary existing tree.
exec {lock_fd}<"$ABS_PARENT"
flock -x "$lock_fd"
if [[ -n "$CIST_LINK" ]]; then
  check_cist_command
  mkdir -p -- "${CIST_LINK%/*}"
fi
if [[ -L "$DEST_ABS" ]]; then echo "Refusing symlink destination." >&2; exit 1; fi
if [[ -d "$DEST_ABS" && -n "$(ls -A -- "$DEST_ABS")" ]]; then
  if [[ -L "$DEST_ABS/miner.toml" ]]; then echo "Refusing symlinked miner.toml." >&2; exit 1; fi
  # A same-version reinstall is idempotent. Compare all shipped files with the verified
  # staging tree. Leave local config, logs and other operator data in place.
  if [[ ! -f "$DEST_ABS/CistMiner" ]]; then
    echo "Destination contains existing files. Choose a fresh installation directory." >&2
    exit 1
  fi
  if ! command -v find >/dev/null 2>&1 || ! command -v cmp >/dev/null 2>&1; then
    echo "Error: find and cmp are required to verify an existing installation." >&2
    exit 1
  fi
  find "$STAGE_DIR" -type f -print0 | while IFS= read -r -d '' member; do
    rel="${member#"$STAGE_DIR"/}"
    if [[ -L "$DEST_ABS/$rel" || ! -f "$DEST_ABS/$rel" ]] || ! cmp -s "$member" "$DEST_ABS/$rel"; then
      echo "Existing installation differs. Install in a fresh directory and copy miner.toml." >&2
      exit 1
    fi
  done
  [[ -x "$DEST_ABS/CistMiner" ]] || { echo "Existing binary lacks execute permission." >&2; exit 1; }
  if [[ -f "$DEST_ABS/miner.toml" ]]; then PRESERVED_CONFIG=1; fi
else
  mv -T -- "$STAGE_DIR" "$DEST_ABS"
  STAGE_DIR=""
fi
if [[ -n "$CIST_LINK" ]]; then
  if [[ -L "$CIST_LINK" ]]; then
    check_cist_command
  else
    # Create atomically. Never follow a destination directory or replace a competing entry.
    ln -sT -- "$DEST_ABS/CistMiner" "$CIST_LINK" || command_conflict
  fi
fi
flock -u "$lock_fd"

echo ""
echo "Verified & installed: ${BIN_VERSION}"
echo "Install directory:    ${DEST_ABS}"
echo "Publisher SPKI:       ${PINNED_PUBLISHER_SPKI_SHA256}"
echo "Archive SHA-256:      ${ACTUAL_SHA}"
if (( PRESERVED_CONFIG == 1 )); then
  echo "Config preserved:     ${DEST_ABS}/miner.toml"
fi
echo ""

if [[ -n "$CIST_LINK" ]]; then
  printf 'Installed command: %q\n' "$CIST_LINK"
  if [[ ":${PATH:-}:" != *":${CIST_LINK%/*}:"* ]]; then
    echo 'To use Cist in this shell, run the following command.'
    echo '  export PATH="$HOME/.local/bin:$PATH"'
    echo 'Add that line to your shell profile to keep it for future sessions.'
  fi
  cat <<'EOF'

Run Cist to open the Pearl (PRL) panel.
Use Cist setup to edit ~/.config/cistminer/miner.toml.
Start with Cist mine when ready. Check Cist status and Cist log for updates.
EOF
else
  printf 'Pearl (PRL) setup\n'
  printf '  cd -- %q\n' "$DEST_ABS"
  cat <<'EOF'
  ./CistMiner -setup

Save your settings, then run ./CistMiner mine when ready.
Keep miner.toml private. See EXAMPLES.md for pool options.
EOF
fi
