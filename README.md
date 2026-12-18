# CistMiner

**English** · [한국어](./README.ko.md) · [简体中文](./README.zh-CN.md) · [Русский](./README.ru.md)

**CistMiner mines Pearl (PRL) only.** Start mining on an NVIDIA RTX 50 Series GPU without overclocking. The default `stock` profile keeps your existing GPU settings.

[**Download v1.0.0 for Linux**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.0) · [Verify download](./SECURITY.md) · [Pool examples & CLI](./EXAMPLES.md) · [Release notes](./RELEASE_NOTES.md) · [Support](https://github.com/Kokf/CistMiner/issues/new/choose)

| Coin | Algorithm | GPU | Platform | Dev fee |
| --- | --- | --- | --- | ---: |
| Pearl (PRL) | `pearlhash` | NVIDIA RTX 50 Series (SM 12.0) | Linux x86-64 | 1% |

**RTX 5060 Ti** · [18.66% more throughput at the same clock, or 14 W less at ~106.5 TH/s](#performance) in an undervolted test against our in-house baseline.

## Quick start

Linux x86-64 requires glibc 2.34+ and an NVIDIA driver with CUDA and NVML. Tested on an RTX 5060 Ti with driver 595.112.07. **HiveOS is unsupported.**

Save [install.sh](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.0/install.sh) as a file. Review the [installation guide](./SECURITY.md) and [license](./EULA.md). Run the installer as your regular user with OpenSSL 3+.

```bash
bash install.sh && "$HOME/.local/bin/Cist"
```

The panel opens without starting mining. Type `Cist` to reopen it. If your shell cannot find the command, run `export PATH="$HOME/.local/bin:$PATH"`.

1. Press **1** in the panel to choose GPUs (`0`, `0,2`, `0-2` or `all`), pool and payout details. For wallet pools, enter your public `prl1…` address. Never enter a seed phrase or private key.
2. Press **s** to save, then **q** to leave the panel. From the shell, reopen settings with `Cist setup`, `Cist -setup` or `Cist --setup`.
3. Run `Cist mine` in your shell. Look for `first share accepted`. Press **Ctrl+C** to stop.

## Monitor your rig

Open a second terminal. These commands read local records and require no HTTP server.

| Command | Result |
| --- | --- |
| `Cist status` | Speed, power, temperature and shares per GPU |
| `Cist log` | Recent mining activity |
| `Cist log -n 50` | Last 50 lines |
| `Cist log -f` | Follow new entries |

**Configuration** · The installed command uses `~/.config/cistminer/miner.toml` from any directory. By default, live status is stored in memory (tmpfs) when available. Logs are kept in `~/.local/state/cistminer/`. If you extract the archive manually, `./CistMiner` opens the setup wizard and `./CistMiner mine` uses `miner.toml` in the current directory.

[Pool logins and failover](./EXAMPLES.md#pools) · [Configuration](./miner.example.toml) · [Docker](./EXAMPLES.md#docker) · [Troubleshooting](./EXAMPLES.md#troubleshooting) · [CLI reference](./EXAMPLES.md#options)

## Performance

I ran these offline benchmarks on my own PC with one RTX 5060 Ti and development builds.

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
