# Verify CistMiner 1.0.3

## Verified installer

Use Linux x86-64 with glibc 2.34+ and a compatible NVIDIA driver. No separate CUDA Toolkit installation is required.

Save the [v1.0.3 installer](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.3/install.sh) as `install.sh` and [review it on GitHub](https://github.com/Kokf/CistMiner/blob/v1.0.3/install.sh). Run it as your regular Linux user. The installer needs Bash, OpenSSL 3+, GNU tar, gzip, GNU coreutils and flock. Downloads require curl or wget. Reinstalling into an existing directory also requires find and cmp.

The installer contains the trusted publisher fingerprint. Check its source before running it. It verifies the signed archive before installation. You can also [verify the archive manually](#manual-verification).

```bash
type -a Cist
```

On a first installation, a “not found” message means the name is available. If another command, alias or function already uses `Cist`, choose the portable installation below. The installer can only detect conflicts visible in its own shell.

```bash
bash install.sh
```

The installer verifies the Linux package, installs it under `~/.local/share/cistminer/v1.0.3` and creates `~/.local/bin/Cist` as an absolute symbolic link to the verified executable. Running the installer again verifies the same files and preserves your settings. It leaves existing commands and unrelated links intact. Installation never starts mining.

If `~/.local/bin` is missing from your PATH, run the following command in your shell. Add the same line to your shell profile to keep it for future sessions.

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Check that `command -v Cist` points to `$HOME/.local/bin/Cist`. The installed command uses `~/.config/cistminer/miner.toml` from any directory.

| Command | Purpose |
| --- | --- |
| `Cist` | Open the control panel. |
| `Cist setup` | Choose GPUs and save your pool and payout settings. |
| `Cist mine` | Start mining when ready. |
| `Cist status` | Check mining status. |
| `Cist log` | View the log. |

## Updating an existing installation

The installer leaves an existing `Cist` command for a different version in place. Stop the older miner before switching versions. You can test 1.0.3 in a fresh [portable directory](#portable-installation) without changing that command. To reuse your existing settings with the portable copy, pass `-c "$HOME/.config/cistminer/miner.toml"` to `./CistMiner check-config` and `./CistMiner mine`.

## Portable installation

Specify `--dir` for a standalone copy. This leaves the `Cist` command untouched. Run `./CistMiner` from the installation directory to use the local `miner.toml` in your current directory.

```bash
bash install.sh --dir ./CistMiner-1.0.3 &&
  cd CistMiner-1.0.3 &&
  ./CistMiner --version &&
  ./CistMiner -setup
```

## Offline installation

Copy the reviewed [install.sh](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.3/install.sh) and all four files from the [v1.0.3 release](https://github.com/Kokf/CistMiner/releases/tag/v1.0.3) into one directory on the offline machine. The installer is a separate download.

- `CistMiner-1.0.3-linux-x86_64.tar.gz`
- `SHA256SUMS`
- `SHA256SUMS.sig`
- `publisher.pem`

Run `bash install.sh --local-dir .` in that directory to install `Cist` with the same checks. Add `--dir ./CistMiner-1.0.3` for a portable installation. Offline installation requires no download tools.

The installer checks the publisher key, the Ed25519 signature on `SHA256SUMS`, the archive checksum and the executable version. Confirm the publisher’s SHA-256 fingerprint for the DER-encoded public key through an independently trusted channel.

```text
d768ed65ad3303f7e96233cabe150a4ee744286be8e89584dd247a6a699af952
```

## Manual verification

Run the entire Bash block in a fresh directory containing the four downloaded files. If verification fails, stop and discard the files.

```bash
(
  set -euo pipefail
  archive=CistMiner-1.0.3-linux-x86_64.tar.gz
  expected=d768ed65ad3303f7e96233cabe150a4ee744286be8e89584dd247a6a699af952
  actual=$(openssl pkey -pubin -in publisher.pem -outform DER | sha256sum | cut -d ' ' -f1)
  [[ "$actual" == "$expected" ]]
  openssl pkeyutl -verify -pubin -inkey publisher.pem -rawin -in SHA256SUMS -sigfile SHA256SUMS.sig
  sha256sum -- "$archive" | cmp - SHA256SUMS
  mkdir -m 700 verified
  tar --no-same-owner -xzf "$archive" -C verified
)
```

After successful verification, open `verified/CistMiner-1.0.3` and run `./CistMiner -setup`. Manual extraction uses the [portable installation](#portable-installation) layout.

## Reporting

For security issues, use **Report a vulnerability** on [GitHub Security](https://github.com/Kokf/CistMiner/security/advisories) when available. If the button is missing, [request a private contact](https://github.com/Kokf/CistMiner/issues/new?template=bug_report.yml) with only the version and a request to speak privately. Keep technical details of the security issue, configuration files, wallet addresses, credentials, device identifiers and full logs out of public reports.
