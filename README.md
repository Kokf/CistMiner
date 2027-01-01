# CistMiner

**English** · [한국어](./README.ko.md) · [简体中文](./README.zh-CN.md) · [Русский](./README.ru.md)

**CistMiner mines Pearl (PRL) on NVIDIA RTX 50 Series GPUs under Linux.** The default `stock` profile selects settings for each GPU and leaves your clocks and power limits in place. The [developer fee](#developer-fee) is 0.1%.

[**Download v1.0.3**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.3) · [Verify files](./SECURITY.md) · [Benchmarks](#performance) · [Pools and CLI](./EXAMPLES.md) · [Release notes](./RELEASE_NOTES.md) · [Support](https://github.com/Kokf/CistMiner/issues/new/choose)

**New in v1.0.3** · On desktop RTX 5060 Ti cards with 36 SMs, `stock` automatically selects an updated method for processing mining work. Other GPUs, manual work sizes and the `max` profile keep their previous behavior.

## Quick start

Use Linux x86-64 with glibc 2.34+ and an NVIDIA driver that supports your GPU (SM 12.0). The installer requires OpenSSL 3+. You can run headless without the CUDA Toolkit. **HiveOS is unsupported.**

### 1. Install

Read the [verification guide](./SECURITY.md) and [license](./EULA.md). Save [install.sh](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.3/install.sh), review it and run the following command as your regular user.

```bash
bash install.sh && "$HOME/.local/bin/Cist"
```

The panel opens with mining stopped. Type `Cist` to reopen it. If the command is missing from your shell, run `export PATH="$HOME/.local/bin:$PATH"`.

### 2. Choose GPUs and a pool

Press **1** in the panel. Choose GPUs (`0`, `0,2`, `0-2` or `all`) and a pool. For wallet pools, enter your public `prl1…` payout address. Never enter a private key or recovery phrase.

Press **s** to save and **q** to exit. Use `Cist setup` to edit settings later.

### 3. Start mining

Run `Cist mine` in your shell. Look for `first share accepted` to confirm that the pool accepted your work. Press **Ctrl+C** to stop.

## Monitor your rig

Run `Cist status` in another terminal to see speed, power, temperature and share counts per GPU. Use `Cist log -n 50` for the last 50 lines or `Cist log -f` to follow new entries.

The installed command reads `~/.config/cistminer/miner.toml` and keeps logs in `~/.local/state/cistminer/`. If you extract the archive manually, `./CistMiner` opens setup and `./CistMiner mine` reads `miner.toml` in the current directory.

[Example configuration](./miner.example.toml) · [Pool logins and failover](./EXAMPLES.md#pools) · [Docker](./EXAMPLES.md#docker) · [Troubleshooting](./EXAMPLES.md#troubleshooting)

## Performance

**v1.0.2 development build.** On December 21, 2026, we ran two offline tests per card, each with a 2-second warmup and about 20 seconds of measurement. The table shows the averages with clocks and power limits unchanged.

| GPU | Power limit | Mean board power | Throughput (TMAC/s) |
| --- | ---: | ---: | ---: |
| RTX 5060 | 155 W | 154.70 W | 87.38 |
| RTX 5060 Ti | 180 W | 178.70 W | 103.36 |
| RTX 5070 | 250 W | 249.46 W | 140.62 |
| RTX 5070 Ti | 300 W | 300.13 W | 199.45 |
| RTX 5080 | 360 W | 359.79 W | 234.32 |

These measurements predate the RTX 5060 Ti update. Results on your rig and the rate estimated by your pool can differ.

To [test your rig offline](./EXAMPLES.md#offline-benchmark), run `Cist devices` and replace `0` with an idle, supported GPU index. Check correctness first, then measure throughput.

```bash
Cist self-test --device 0 --human
Cist bench --device 0 --duration 20 --warmup 2 --human
```

## Developer fee

CistMiner v1.0.3 dedicates 0.1% of completed mining work to the developer over a separate TLS connection. We plan to make small adjustments to the fee in future releases as development progresses.

Mining may pause if the fee service is unreachable. Offline tests are free. Use `Cist mine --show-fee-pool` to display the fee pool host and port.

[License](./EULA.md) · [Third-party notices](./THIRD_PARTY_NOTICES.txt) · [Security](./SECURITY.md#reporting)
