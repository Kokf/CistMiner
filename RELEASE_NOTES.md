# CistMiner 1.0.0

**Pearl (PRL) only** · Linux x86-64 · NVIDIA RTX 50 Series (SM 12.0) · 1% developer fee

- Start with your existing GPU settings. No overclocking required.
- Follow the [verified installation guide](./SECURITY.md) and run `bash install.sh`. The default command is `~/.local/bin/Cist`.
- Type `Cist` anywhere to open the terminal panel. Choose your pool and GPUs in `Cist setup`. Press **s** to save or **q** to cancel. Setup never starts mining.
- Run `Cist mine` to start with `~/.config/cistminer/miner.toml`. Press **Ctrl+C** to stop.
- In another terminal, run `Cist status` for per-GPU statistics or `Cist log -f` for live mining activity. Both read local records without HTTP.

## Download

Use `CistMiner-1.0.0-linux-x86_64.tar.gz`, `SHA256SUMS`, `SHA256SUMS.sig` and `publisher.pem` from the release assets. For manual extraction, `./CistMiner` opens setup and `./CistMiner mine` uses the current directory’s `miner.toml`. GitHub source archives contain documentation and setup files only.

Requires glibc 2.34+ and an NVIDIA Linux driver with CUDA and NVML. See [HiveOS and Docker](./EXAMPLES.md#hiveos-and-docker) for environment checks and tested configurations.

[Verify and install](./SECURITY.md) · [Quick start](./README.md#quick-start) · [Pool examples](./EXAMPLES.md#pools) · [License](./EULA.md)

## RTX 5060 Ti

At 2,467 MHz, CistMiner reached **106.527 TH/s equivalent** (+18.66% vs. our in-house baseline, +63 W). At similar throughput it drew **14 W less** than the 2,932 MHz baseline.

All benchmarks were run on my own PC with one RTX 5060 Ti, a +270 MHz V/F curve offset for undervolting, 810 MHz memory and a 180 W limit. [Full results](./README.md#performance)
