# CistMiner

**English** · [한국어](./README.ko.md) · [简体中文](./README.zh-CN.md) · [Русский](./README.ru.md)

**Pearl mining for NVIDIA RTX 50 Series. No overclocking required.**

[**Download for Linux**](https://github.com/Kokf/CistMiner/releases/latest) · [Verify download](./SECURITY.md) · [Release notes](./RELEASE_NOTES.md) · [Report an issue](https://github.com/Kokf/CistMiner/issues/new/choose)

| Coin | Algorithm | GPU | Platform | Dev fee |
| --- | --- | --- | --- | ---: |
| Pearl (PRL) | `pearlhash` | NVIDIA RTX 50 Series (SM 12.0) | Linux x86-64 | 1% |

## Performance · RTX 5060 Ti

**118.66% of the reference rate at the same clock.** At 2,467 MHz, CistMiner delivered **18.66% more throughput** and drew 63 W more. Already running an overclock? You may gain speed at your existing clock target if power and cooling allow the GPU to sustain it.

**465 MHz lower at ~106.5 TH/s.** CistMiner matched the high-clock reference within 0.13% while drawing **14 W less** (−7.84%).

| Offline benchmark | Core | TH/s equivalent | Avg. board power |
| --- | ---: | ---: | ---: |
| Tensor-only reference | 2,467 MHz | 89.775 | 101.61 W |
| **CistMiner** | **2,467 MHz** | **106.527** | **164.61 W** |
| Tensor-only reference | 2,932 MHz | 106.387 | 178.61 W |

All benchmarks were run on my own PC with one RTX 5060 Ti.

All three runs used an undervolt with a **+270 MHz V/F curve offset**, 810 MHz memory and a 180 W limit. Better cooling may reduce board power at a fixed clock. These are local Pearl rates (TMAC/s), and pool-reported TH/s can vary.

## Quick start

Requires glibc 2.34+ and an NVIDIA Linux driver with CUDA and NVML. After [verifying the archive](./SECURITY.md), extract it and select an idle GPU. Replace `0` with your device index.

```bash
tar -xzf CistMiner-1.0.0-linux-x86_64.tar.gz
cd CistMiner-1.0.0
./CistMiner devices
./CistMiner self-test --device 0 --human
./CistMiner mine -d 0 -p kryptex-hk -p kryptex-eu -w YOUR_PRL_ADDRESS --worker rig01
```

Use your public payout address. Never enter a seed phrase or private key. Press **Ctrl+C** to stop.

<details>
<summary>Configuration, pools and monitoring</summary>

```bash
./CistMiner pools
./CistMiner init --device 0
./CistMiner check-config -c miner.toml
./CistMiner mine -c miner.toml --api-port 4068
```

- For F2Pool, use `-p f2pool --account YOUR_ACCOUNT --worker rig01` with a lowercase account name. F2Pool uses plaintext TCP.
- The default `stock` profile preserves your current settings when power and clock overrides are unset. The benchmark offset is optional.
- Open [the local dashboard](http://127.0.0.1:4068/) on the rig. Any local user can view it while enabled.
- Run `./CistMiner bench --device 0 --human` for an offline test or `./CistMiner mine --help` for all mining options.

[Example configuration](./miner.example.toml) · [systemd service](./examples/cistminer.service) · [Verified installer](https://github.com/Kokf/CistMiner/blob/main/install.sh)

</details>

**Developer fee** · 1% of completed work through a separate TLS connection. Mining can pause if the fee service is unreachable. Offline tests are fee-free.

[License](./EULA.md) · [Third-party notices](./THIRD_PARTY_NOTICES.txt) · [Security](./SECURITY.md#reporting)
