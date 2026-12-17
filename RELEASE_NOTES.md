# CistMiner 1.0.0

**Pearl (PRL) only** · Linux x86-64 · NVIDIA RTX 50 Series (SM 12.0) · 1% developer fee

- Start with your existing GPU settings. No overclocking required.
- Run `./CistMiner` to choose a pool and GPUs (`0`, `0,2`, `0-2` or `all`). The wizard saves `miner.toml` and exits without mining, even if the file already exists.
- Run `./CistMiner mine` to start with your saved settings. Reopen setup anytime with `./CistMiner -setup`.
- Add backup pools and monitor the rig from a local dashboard.

## Download

Use `CistMiner-1.0.0-linux-x86_64.tar.gz`, `SHA256SUMS`, `SHA256SUMS.sig` and `publisher.pem` from the release assets. The automatic GitHub source archives contain documentation and setup files only.

Requires glibc 2.34+ and an NVIDIA Linux driver with CUDA and NVML.

[Verify and install](./SECURITY.md) · [Quick start](./README.md#quick-start) · [Pool examples](./EXAMPLES.md#pools) · [License](./EULA.md)

## RTX 5060 Ti

At 2,467 MHz, CistMiner reached **106.527 TH/s equivalent** (+18.66% vs. our in-house baseline, +63 W). At similar throughput it drew **14 W less** than the 2,932 MHz baseline.

All benchmarks were run on my own PC with one RTX 5060 Ti, a +270 MHz V/F curve offset for undervolting, 810 MHz memory and a 180 W limit. [Full results](./README.md#performance)
