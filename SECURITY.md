# Verify CistMiner 1.0.0

Download all four files from the same [GitHub release](https://github.com/Kokf/CistMiner/releases).

- `CistMiner-1.0.0-linux-x86_64.tar.gz`
- `SHA256SUMS`
- `SHA256SUMS.sig`
- `publisher.pem`

Use a trusted copy of [install.sh](https://github.com/Kokf/CistMiner/blob/v1.0.0/install.sh) and follow the [quick start](./README.md#quick-start). The installer needs Bash, OpenSSL 3 or newer, GNU tar, flock and either sha256sum or shasum. Online installation also requires curl or wget.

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

## Reporting

Use private vulnerability reporting on GitHub when available. Otherwise, ask for a private contact channel without posting sensitive details. Keep configuration files, wallet addresses, credentials, device identifiers and full logs out of public reports.
