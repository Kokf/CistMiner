# CistMiner

**English** · [한국어](./README.ko.md) · [简体中文](./README.zh-CN.md) · [Русский](./README.ru.md)

**CistMiner mines Pearl (PRL) only.** Start mining on an NVIDIA RTX 50 Series GPU without overclocking. The default `stock` profile keeps your existing GPU settings.

[**Download v1.0.0 for Linux**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.0) · [Verify download](./SECURITY.md) · [Pool examples & CLI](./EXAMPLES.md) · [Release notes](./RELEASE_NOTES.md) · [Support](https://github.com/Kokf/CistMiner/issues/new/choose)

| Coin | Algorithm | GPU | Platform | Dev fee |
| --- | --- | --- | --- | ---: |
| Pearl (PRL) | `pearlhash` | NVIDIA RTX 50 Series (SM 12.0) | Linux x86-64 | 1% |

**RTX 5060 Ti** · [18.66% more throughput at the same clock, or 14 W less at ~106.5 TH/s](#performance) in an undervolted test against our in-house baseline.

## Quick start

Requires glibc 2.34+ and an NVIDIA Linux driver with CUDA and NVML. [Verify and extract the release](./SECURITY.md), then open the extracted `CistMiner-1.0.0` directory.

```bash
./CistMiner devices
./CistMiner mine -d 0 -p kryptex-hk -w YOUR_PRL_ADDRESS --worker rig01
```

Choose an idle GPU index for `-d`. Replace `YOUR_PRL_ADDRESS` with your public `prl1…` payout address. Never enter a seed phrase or private key. Look for `first share accepted` and press **Ctrl+C** to stop.

**Prefer a saved configuration?** Run `./examples/start_pearl.sh`. If `miner.toml` is missing, the wizard creates it for GPU 0 and exits. Review the file, then run the script again to mine.

## Common options

| Option | Purpose |
| --- | --- |
| `-p kryptex-hk -p kryptex-sg` | Primary and backup pools over TLS. Run `./CistMiner pools` for the list. |
| `-w YOUR_PRL_ADDRESS` | Public Pearl payout address for wallet pools. |
| `--worker rig01` | Rig name shown on the pool. |
| `-d 0,2` | Use GPUs 0 and 2. Omit to use all supported GPUs. |
| `-c miner.toml` | Load a private configuration file. |
| `--api-port 4068` | Enable the [local dashboard](http://127.0.0.1:4068/) for all users on this PC. |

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
