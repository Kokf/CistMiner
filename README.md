# CistMiner

**English** · [한국어](./README.ko.md) · [简体中文](./README.zh-CN.md) · [Русский](./README.ru.md)

**CistMiner mines Pearl (PRL) only.** Start mining on an NVIDIA RTX 50 Series GPU without overclocking. The default `stock` profile keeps your existing GPU settings.

[**Download v1.0.0 for Linux**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.0) · [Verify download](./SECURITY.md) · [Pool examples & CLI](./EXAMPLES.md) · [Release notes](./RELEASE_NOTES.md) · [Support](https://github.com/Kokf/CistMiner/issues/new/choose)

| Coin | Algorithm | GPU | Platform | Dev fee |
| --- | --- | --- | --- | ---: |
| Pearl (PRL) | `pearlhash` | NVIDIA RTX 50 Series (SM 12.0) | Linux x86-64 | 1% |

**RTX 5060 Ti** · [18.66% more throughput at the same clock, or 14 W less at ~106.5 TH/s](#performance) in an undervolted test against our in-house baseline.

## Quick start

Requires glibc 2.34+ and an NVIDIA Linux driver with CUDA and NVML. Get and review `install.sh` from GitHub using the [verified installation guide](./SECURITY.md).

```bash
bash install.sh
Cist
```

The installer creates `~/.local/bin/Cist` by default. Run `Cist` from any directory to open the terminal panel for status, settings, GPUs and logs. Opening the panel never starts mining.

1. Run `Cist setup` to choose a pool and GPUs (`0`, `0,2`, `0-2` or `all`). For wallet pools, enter your public `prl1…` address. Never enter a seed phrase or private key.
2. Press **s** to save and exit or **q** to cancel. Reopen settings with `Cist setup`, `Cist -setup` or `Cist --setup`.
3. Run `Cist mine` to start. Look for `first share accepted`. Press **Ctrl+C** to stop.

## Monitor your rig

Open a second terminal. These commands read local records and require no HTTP server.

| Command | Result |
| --- | --- |
| `Cist status` | Speed, power, temperature and shares per GPU |
| `Cist log` | Recent mining activity |
| `Cist log -n 50` | Last 50 lines |
| `Cist log -f` | Follow new entries |

**Configuration** · The installed command uses `~/.config/cistminer/miner.toml` from any directory. Local status and logs live in `~/.local/state/cistminer/`. If you extract the archive manually, `./CistMiner` opens the setup wizard and `./CistMiner mine` uses `miner.toml` in the current directory.

[Pool logins and failover](./EXAMPLES.md#pools) · [Configuration](./miner.example.toml) · [Monitoring and troubleshooting](./EXAMPLES.md#troubleshooting) · [CLI reference](./EXAMPLES.md#options)

## Performance

All benchmarks were run on my own PC with one RTX 5060 Ti.

| Offline benchmark | Core | TH/s equivalent | Avg. board power |
| --- | ---: | ---: | ---: |
| In-house baseline | 2,467 MHz | 89.775 | 101.61 W |
| **CistMiner** | **2,467 MHz** | **106.527** | **164.61 W** |
| In-house baseline | 2,932 MHz | 106.387 | 178.61 W |

- **Same clock** · At 2,467 MHz, CistMiner reached **118.66%** of our baseline rate (+18.66%) and drew 63 W more. An already overclocked card may gain throughput if it can sustain its clock under load.
- **Similar throughput** · CistMiner came within 0.13% of the 2,932 MHz result at a **465 MHz lower core clock** and **14 W less** board power (−7.84%).

All three runs used a **+270 MHz V/F curve offset** for undervolting, 810 MHz memory and a 180 W power limit. Better cooling may reduce power at a fixed clock. These are local Pearl rates (TMAC/s). Pool estimates can vary.

## Developer fee

1% of completed mining work goes to the developer over a separate TLS connection. Mining may pause if the fee service is unreachable. Offline tests are free.

[License](./EULA.md) · [Third-party notices](./THIRD_PARTY_NOTICES.txt) · [Security](./SECURITY.md#reporting)
