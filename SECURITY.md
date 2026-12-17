# Verify CistMiner 1.0.0

## Verified installer

Save and review a trusted copy of [install.sh](https://github.com/Kokf/CistMiner/blob/v1.0.0/install.sh). Run it in a fresh directory to download and verify the Linux package. The installer needs Bash, OpenSSL 3+, GNU tar, flock, sha256sum or shasum, and curl or wget for downloads.

```bash
bash install.sh
cd CistMiner-1.0.0
./CistMiner --version
```

Continue with the [quick start](./README.md#quick-start). Installation does not start mining.

## Offline installation

Download all four files from the [v1.0.0 release](https://github.com/Kokf/CistMiner/releases/tag/v1.0.0).

- `CistMiner-1.0.0-linux-x86_64.tar.gz`
- `SHA256SUMS`
- `SHA256SUMS.sig`
- `publisher.pem`

Run `bash install.sh --local-dir .` in that directory, or follow the manual verification steps below.

The installer checks the publisher key, the Ed25519 signature on `SHA256SUMS`, the archive checksum and the executable version. Confirm the publisher’s SHA-256 fingerprint for the DER-encoded public key through an independently trusted channel.

```text
d768ed65ad3303f7e96233cabe150a4ee744286be8e89584dd247a6a699af952
```

## Manual verification

Run the entire Bash block in a fresh directory containing the four downloaded files. If verification fails, stop and discard the files.

```bash
(
  set -euo pipefail
  archive=CistMiner-1.0.0-linux-x86_64.tar.gz
  expected=d768ed65ad3303f7e96233cabe150a4ee744286be8e89584dd247a6a699af952
  actual=$(openssl pkey -pubin -in publisher.pem -outform DER | sha256sum | cut -d ' ' -f1)
  [[ "$actual" == "$expected" ]]
  openssl pkeyutl -verify -pubin -inkey publisher.pem -rawin -in SHA256SUMS -sigfile SHA256SUMS.sig
  sha256sum -- "$archive" | cmp - SHA256SUMS
  mkdir -m 700 verified
  tar --no-same-owner -xzf "$archive" -C verified
)
```

After successful verification, open `verified/CistMiner-1.0.0` and follow the [quick start](./README.md#quick-start).

## Reporting

Use private vulnerability reporting on GitHub when available. Otherwise, ask for a private contact channel without posting sensitive details. Keep configuration files, wallet addresses, credentials, device identifiers and full logs out of public reports.
