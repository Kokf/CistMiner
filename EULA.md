# CistMiner End User License Agreement (EULA)

**Effective Date:** December 2026

**Software:** CistMiner (Linux x86-64 binary releases and companion scripts/documentation)

**Official Distribution:** `https://github.com/Kokf/CistMiner`

> **Summary (Non-Binding):** CistMiner is closed-source commercial mining software distributed free to download for NVIDIA GeForce RTX 50 Series (`SM 12.0`) GPUs on Linux x86-64. You may run official unmodified binaries on hardware you own or are authorized to operate. Do not reverse-engineer or modify the software or tamper with the 0.1% developer fee. Section 2 covers restrictions on distributing original and modified binaries. You are responsible for your hardware, cooling, overclocking, and wallet configuration. The software is provided "AS IS" without warranty.

By downloading, installing, copying, or executing **CistMiner** (the **"Software"**), you agree to be bound by the terms of this End User License Agreement (**"Agreement"**). If you do not agree to these terms, do not download, install, or run the Software.

---

## 1. License Grant

Subject to your compliance with this Agreement, the CistMiner authors (**"Licensor"**) grant you a limited, non-exclusive, non-transferable, non-sublicensable, revocable license to download, install, and execute unmodified official binary releases of the Software on Linux x86-64 systems that you own or are lawfully authorized to operate, solely for cryptocurrency mining, hardware benchmarking, and local diagnostic/monitoring use.

No title or ownership in the Software or its underlying intellectual property is transferred to you. All rights not expressly granted under this Agreement are reserved by the Licensor.

---

## 2. Restrictions

Except to the extent expressly permitted by applicable non-waivable law, you may **not**:

1. Reverse engineer, decompile, disassemble, unpack, dump from memory, or otherwise attempt to derive source code, proprietary GPU kernels, cryptographic keys, or internal algorithms from the Software;
2. Modify, patch, repackage, or create derivative works based on the Software binary;
3. Circumvent, disable, block, redirect, or tamper with the Software's runtime integrity checks or embedded developer-fee mechanism;
4. Redistribute, mirror, resell, host, or bundle the Software binary (modified or unmodified) for third-party distribution without prior written authorization from the Licensor, except for internal deployment across systems you own or manage under your direct operational control;
5. Use the Software on hardware without the explicit authorization of the hardware owner (unauthorized/covert mining is strictly prohibited);
6. Remove, alter, or obscure any copyright, license, or third-party attribution notices accompanying the Software.

---

## 3. Developer Fee

The Software includes a flat **0.1%** developer fee mined automatically in the background over TLS without disconnecting your active mining pool session. By running the Software, you acknowledge and consent to this developer fee and its network connections. Blocking or tampering with the developer-fee mechanism may interrupt mining operation and violates this Agreement.

---

## 4. Official Distribution Channels and Verification

Official releases of the Software are published exclusively through:

- **GitHub Repository & Releases:** `https://github.com/Kokf/CistMiner` (`https://github.com/Kokf/CistMiner/releases`)

Official release checksum manifests (`SHA256SUMS`) are signed with the publisher's Ed25519 signing key whose SubjectPublicKeyInfo (SPKI) SHA-256 fingerprint is:

```text
d768ed65ad3303f7e96233cabe150a4ee744286be8e89584dd247a6a699af952
```

You are responsible for verifying release signatures and checksums before execution (see [`SECURITY.md`](./SECURITY.md)). The Licensor assumes no responsibility for binaries obtained from unofficial mirrors, third-party archives, or modified distributions.

---

## 5. Hardware Control, Overclocking, and Operational Risk

When explicitly enabled (`--profile peak`, `--profile eco`, `--profile balanced`, or explicit power/clock overrides) with elevated privileges (`sudo` or `CAP_SYS_ADMIN`), the Software interacts with NVIDIA Management Library (NVML) interfaces to modify GPU power limits, locked clocks, and voltage/frequency offsets.

You acknowledge that cryptocurrency mining and GPU hardware tuning impose sustained electrical and thermal loads. You are solely responsible for:

- Adequately sizing power supplies, PCIe cables, risers, and cooling;
- Monitoring GPU temperatures, power draw, and driver stability;
- Verifying your payout wallet address (`prl1...`), pool configuration, and TLS trust settings;
- Ensuring compliance with all local laws, hosting terms, and electrical safety regulations.

---

## 6. Third-Party Open-Source Components

The Software incorporates open-source software libraries and root certificate data subject to their respective open-source licenses. Full component attributions and verbatim license texts are provided in [`THIRD_PARTY_NOTICES.txt`](./THIRD_PARTY_NOTICES.txt), which is distributed alongside both the repository and release archives. Nothing in this Agreement restricts rights granted to you under any applicable third-party open-source license with respect to those components.

---

## 7. Disclaimer of Warranties

THE SOFTWARE AND ACCOMPANYING DOCUMENTATION AND SCRIPTS ARE PROVIDED **"AS IS"** AND **"AS AVAILABLE"**, WITH ALL FAULTS AND WITHOUT WARRANTY OF ANY KIND. TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, THE LICENSOR DISCLAIMS ALL WARRANTIES, WHETHER EXPRESS, IMPLIED, STATUTORY, OR OTHERWISE, INCLUDING WITHOUT LIMITATION IMPLIED WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, TITLE, NON-INFRINGEMENT, UNINTERRUPTED OPERATION, OR ACCURACY OF HASHRATE, TELEMETRY, OR BENCHMARK ESTIMATES.

---

## 8. Limitation of Liability

TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, IN NO EVENT SHALL THE LICENSOR BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, PUNITIVE, OR CONSEQUENTIAL DAMAGES (INCLUDING, WITHOUT LIMITATION, HARDWARE FAILURE OR DEGRADATION, LOSS OF CRYPTOCURRENCY OR MINING REWARDS, POOL REJECTIONS OR OUTAGES, ELECTRICITY OR HOSTING COSTS, DATA LOSS, OR BUSINESS INTERRUPTION) ARISING OUT OF OR IN CONNECTION WITH THE DOWNLOAD, INSTALLATION, EXECUTION, OR INABILITY TO USE THE SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGES.

---

## 9. Termination and Updates

This Agreement remains effective until terminated. Your rights under this Agreement terminate automatically without notice if you fail to comply with any of its terms. Upon termination, you must cease all use of and destroy all copies of the Software in your possession. The Licensor may update this Agreement with future versions of the Software; continued use of an updated release constitutes acceptance of its accompanying terms.
