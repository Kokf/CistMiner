# CistMiner 1.0.2

**Pearl (PRL) only** · Linux x86-64 · NVIDIA RTX 50 Series (SM 12.0) · 1% developer fee

## GPU support

The default `stock` profile automatically selects how much work to send to each GPU. This release uses the settings tested on desktop RTX 5060, 5060 Ti, 5070, 5070 Ti and 5080 cards. RTX 5090 D has a separate setting. The desktop RTX 5090 keeps its existing configuration. No clock or power adjustments are required.

[See the five-card benchmark](./README.md#performance) for development build results, power limits and test conditions. [Run the offline checks](./EXAMPLES.md#offline-benchmark) on your own card without connecting to a pool.

## Install or update

Use a compatible NVIDIA driver and glibc 2.34+. The installer requires OpenSSL 3+. A separate CUDA Toolkit is unnecessary. HiveOS is unsupported.

1. Save [install.sh](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.2/install.sh) and follow the [verification guide](./SECURITY.md). The installer downloads and verifies the signed Linux package.
2. Run `Cist` and press **1** to select GPUs and a pool. Press **s** to save and **q** to exit. Setup leaves mining stopped.
3. Run `Cist mine` to start. Check `Cist status` in another terminal. Press **Ctrl+C** to stop.

If an older installation already owns the `Cist` command, use a [portable installation](./SECURITY.md#portable-installation) to try this version without replacing the command or its configuration.

## Release files

For offline installation, download the installer separately and keep these four assets together.

| File | Purpose |
| --- | --- |
| `CistMiner-1.0.2-linux-x86_64.tar.gz` | Linux executable, documentation and examples |
| `SHA256SUMS` | Archive checksum |
| `SHA256SUMS.sig` | Ed25519 signature of the checksum file |
| `publisher.pem` | Publisher public key |

GitHub's automatic source archives contain documentation and setup files only. The executable is in the Linux archive.

[Quick start](./README.md#quick-start) · [Pool setup](./EXAMPLES.md#pools) · [License](./EULA.md) · [Security](./SECURITY.md#reporting)
