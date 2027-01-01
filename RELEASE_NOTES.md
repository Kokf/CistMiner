# CistMiner 1.0.3

**Pearl (PRL) only** · Linux x86-64 · NVIDIA RTX 50 Series (SM 12.0) · 0.1% developer fee

## What's new

The developer fee in v1.0.3 is 0.1% of completed mining work. We plan to make small adjustments to the fee in future releases as development progresses. Offline tests remain free.

On desktop RTX 5060 Ti cards with 36 SMs, the default `stock` profile automatically selects an updated method for processing mining work. You can keep your existing configuration, clocks and power limits. Other GPU models, manual work sizes and the `max` profile retain their previous behavior.

The offline benchmark now reports throughput relative to the dense INT8 reference at the measured clock. If a GPU worker fails, CistMiner asks its other workers to stop immediately and skips pending submissions on the failed worker. A normal stop still gives queued shares time to finish.

The [five-card benchmark](./README.md#performance) shows results from a v1.0.2 development build. To check v1.0.3 on your card, [run the offline checks](./EXAMPLES.md#offline-benchmark) without connecting to a pool.

## Install or update

Use a compatible NVIDIA driver and glibc 2.34+. The installer requires OpenSSL 3+. A separate CUDA Toolkit is unnecessary. HiveOS is unsupported.

1. Save [install.sh](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.3/install.sh) and follow the [verification guide](./SECURITY.md). The installer downloads and verifies the signed Linux package.
2. Run `Cist` and press **1** to select GPUs and a pool. Press **s** to save and **q** to exit. Setup leaves mining stopped.
3. Run `Cist mine` to start. Check `Cist status` in another terminal. Press **Ctrl+C** to stop.

If an older installation already owns the `Cist` command, use a [portable installation](./SECURITY.md#portable-installation) to try this version without replacing the command or its configuration.

## Release files

For offline installation, download the installer separately and keep these four assets together.

| File | Purpose |
| --- | --- |
| `CistMiner-1.0.3-linux-x86_64.tar.gz` | Linux executable, documentation and examples |
| `SHA256SUMS` | Archive checksum |
| `SHA256SUMS.sig` | Ed25519 signature of the checksum file |
| `publisher.pem` | Publisher public key |

GitHub's automatic source archives contain documentation and setup files only. The executable is in the Linux archive.

[Quick start](./README.md#quick-start) · [Pool setup](./EXAMPLES.md#pools) · [License](./EULA.md) · [Security](./SECURITY.md#reporting)
