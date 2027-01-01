# Mining Pearl (PRL) with CistMiner

[Download and verify](./SECURITY.md) · [Configuration](#configuration) · [Offline benchmark](#offline-benchmark) · [Monitoring](#monitoring) · [Docker](#docker) · [Pools](#pools) · [Options](#options) · [Troubleshooting](#troubleshooting)

CistMiner supports **Pearl (PRL) only** and selects `pearlhash` automatically. Follow the [verified installation guide](./SECURITY.md) to get `install.sh` from GitHub.

```bash
bash install.sh && "$HOME/.local/bin/Cist"
```

The installer creates `~/.local/bin/Cist`. If your shell cannot find `Cist`, run `export PATH="$HOME/.local/bin:$PATH"`.

## Configuration

1. Press **1** in the panel to select GPUs, pool and payout. Enter `0` for one GPU, `0,2` for two, `0-2` for GPUs 0 through 2 or `all` for every supported GPU.
2. Press **s** to save `~/.config/cistminer/miner.toml`, then **q** to leave the panel. Opening the panel or saving settings never starts mining.
3. From your shell, run `Cist mine` to start. Press **Ctrl+C** to stop. Use `Cist devices` to check indices and `Cist setup`, `Cist -setup` or `Cist --setup` to edit settings.

**Manual extraction** · From the extracted directory, `./CistMiner` opens the setup wizard. Run `./CistMiner mine` to use `miner.toml` in the current directory.

**Custom file** · To use a separate configuration, copy [miner.example.toml](./miner.example.toml) to `miner.toml` in the current directory. Replace the placeholder and review the GPU selection. The sample selects all supported GPUs. Keep credentials in the private file since command lines can appear in shell history and process lists.

```bash
chmod 600 miner.toml
Cist check-config -c miner.toml
Cist mine -c miner.toml
```

## Offline benchmark

Use an idle GPU. Run `Cist devices` to check the model and index, then replace `0` below with that index. These commands use local data, leave GPU settings unchanged and require no wallet or pool.

```bash
Cist self-test --device 0 --human
Cist bench --device 0 --duration 20 --warmup 2 --human
```

Wait for `Self-test PASSED` before benchmarking. The benchmark completes the current group of work before reporting results, so the measured time can exceed 20 seconds. To compare with the [development build measurements](./README.md#performance), run the benchmark twice and average the two throughput readings. Compare board power, actual clocks and temperature alongside throughput. The pool estimates its rate from submitted shares over time.

For comparisons across clock speeds, use the **Dense INT8** percentage (`dense_pct` in the JSON summary). The reference in TMAC/s equals the GPU’s SM count × 1,024 × measured mean SM clock in MHz ÷ 1,000,000. Mixed computation can exceed 100% because integer units contribute additional work. With no clock reading the result is `N/A` or JSON `null`.

For a longer correctness check, replay both fixed jobs. Each job processes 405 nonces. Look for `replay.verified_proofs` in the last JSON line. Expect **306** for job 0 and **293** for job 1.

```bash
Cist bench --device 0 --replay-job 0 --interval 0
Cist bench --device 0 --replay-job 1 --interval 0
```

## Monitoring

Open a second terminal under the same account. Live status refreshes every two seconds on memory-backed storage (tmpfs) and every 30 seconds on disk. These commands work without an HTTP server.

| Command | Result |
| --- | --- |
| `Cist status` | Speed, power, temperature and shares per GPU |
| `Cist log` | Recent mining activity |
| `Cist log -n 50` | Last 50 lines |
| `Cist log -f` | Follow new entries |

CistMiner keeps two log files of about 1 MiB each in `~/.local/state/cistminer/`. Share counts are summarized once a minute during activity, with a five-minute update when unchanged. Use `Cist status` for current counters. Console output, shell redirection and service logs have separate retention settings.

For an optional browser dashboard, start mining with `Cist mine --api-port 4068` and open [127.0.0.1:4068](http://127.0.0.1:4068/). Any local user can view the read-only dashboard and `/stats`, `/health` and `/metrics` while enabled. For unattended rigs, review the paths and service account in the [systemd example](./examples/cistminer.service).

**JSON output** · Start with `Cist mine --json`. Read the fee percentage and transport from `startup.developer_fee_policy` and totals from `session_summary.customer_nonces` and `session_summary.dev_fee_nonces`. Fee events and pause or resume notifications remain visible. The fee pool field is normally null. Add `--show-fee-pool` to include the host and port when connected. Keep detailed logs private.

## Docker

With an earlier build we confirmed two accepted Pearl shares on one RTX 5060 Ti using Docker 29.1.3, Ubuntu 22.04, NVIDIA driver 595.112.07 and [NVIDIA Container Toolkit with CDI](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/cdi-support.html). HiveOS is unsupported.

Install `Cist` on the host. Run `nvidia-ctk cdi list` to find your device, then replace `nvidia.com/gpu=0` below if needed. This checks access without starting mining.

```bash
docker run --rm --read-only --network none --device nvidia.com/gpu=0 \
  --user "$(id -u):$(id -g)" --cap-drop ALL --security-opt no-new-privileges \
  --mount "type=bind,src=$(readlink -f "$HOME/.local/bin/Cist"),dst=/usr/local/bin/Cist,readonly" \
  ubuntu:22.04 /usr/local/bin/Cist doctor
```

Check for `SM 12.0 OK`. The container can renumber GPUs. Use the GPU UUID or its container index. If a user namespace maps driver ownership to `nobody`, GPU initialization can fail.

To mine, allow outbound pool connections, mount the private TOML file read-only and pass its container path to `Cist mine -c`. Mount a writable directory owned by the mining user with mode `0700`. Set `CIST_STATE_DIR` to its absolute path for mining, status and logs.

To keep live status in RAM while preserving log history, add these options to `docker run` before the image name. Run `Cist status` inside that container or share the same runtime mount with the reader.

```bash
--tmpfs "/run/cistminer:rw,nosuid,nodev,noexec,mode=0700,uid=$(id -u),gid=$(id -g),size=8m" \
  -e CIST_RUNTIME_DIR=/run/cistminer \
  --log-driver local --log-opt max-size=10m --log-opt max-file=3
```

Set the same absolute paths for the miner and monitoring commands. With only `CIST_STATE_DIR` set, both status and logs use that directory. The [systemd example](./examples/cistminer.service) separates `/run/cistminer` from `/var/lib/cistminer`.

## Pools

`Cist pools` lists the bundled presets, regions, login types and connection URLs. Choose a nearby server and confirm the pool's payout settings. Use only your public `prl1…` address for wallet mining. Keep private keys and recovery phrases out of the miner.

**Direct commands** · `-p` selects a pool. Passing `-p` or `-w` without `-c` skips the saved configuration, including GPU selection. Specify `-d` explicitly as shown below.

### Kryptex · wallet and TLS failover

```bash
Cist mine -d 0 -p kryptex-hk -p kryptex-sg -w YOUR_PRL_ADDRESS --worker rig01
```

The first `-p` selects Hong Kong. The second adds Singapore as a backup. For a Kryptex mining ID, replace `-w YOUR_PRL_ADDRESS` with `--kryptex-account YOUR_KRYPTEX_ID`.

### HeroMiners · two GPUs over TLS

```bash
Cist mine -d 0,2 -p herominers-eu -w YOUR_PRL_ADDRESS --worker rig01
```

This selects GPUs 0 and 2. Other wallet presets with TLS include `2miners-asia`, `peryn-us` and `suprnova-sg`.

### F2Pool · account and plaintext TCP

```bash
Cist mine -d 0 -p f2pool --account YOUR_F2POOL_ACCOUNT --worker rig01
```

Set your payout address at F2Pool. Use a mining account starting with a lowercase letter, with 2–15 lowercase letters or digits in total. The worker name takes 1–15 letters or digits. This preset sends login and work data over plaintext TCP. Mixing TLS and plaintext pools is blocked by default.

## Options

| Mining option | Use |
| --- | --- |
| `-p`, `--pool` | Pool preset or Pearl Stratum URL. Repeat for failover. |
| `-w`, `--wallet` | Public PRL payout address. |
| `--account` | F2Pool mining account. |
| `--worker` | Rig name for the pool dashboard. |
| `-d`, `--device` | GPU index, list (`0,2`), GPU UUID or `all`. |
| `-c`, `--config` | TOML configuration path. |
| `--profile stock` | Keep current GPU settings unless you specify overrides. Other profiles can change power and clocks. |
| `--core-clock` | Optional locked GPU core clock in MHz (requires elevated NVML privileges). |
| `--mem-clock` | Optional locked GPU memory clock in MHz, e.g. `810` (requires elevated NVML privileges). `405` requires driver/VBIOS support: it may cap clocks to P8 without a core lock or run at `810 MHz` when the core is locked. |
| `--keep-clock-locks` | Leave existing rig-managed core and memory clock locks unchanged (cannot be combined with `--core-clock` or `--mem-clock`). |
| `--api-port` | Enable loopback monitoring on the chosen port. |
| `--json` | Write one JSON object per log line. |
| `--show-fee-pool` | Include the connected developer fee pool host and port in console or JSON output for this run. |

Run `Cist mine --help` for the complete list.

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| GPU missing | Run `Cist doctor`. Use an NVIDIA driver that supports your GPU (SM 12.0), CUDA 12.8+ and NVML. No CUDA Toolkit is required. |
| Driver mismatch after an update | Check that the NVIDIA libraries match the running host driver. In Docker, use the host driver libraries and recreate the container after updating the host. |
| Pool unreachable | Run `Cist doctor -c ~/.config/cistminer/miner.toml --check-pools` to test DNS, TCP and configured TLS without sending a login. |
| Login rejected | Check the pool's login type and worker name. `Cist doctor -c ~/.config/cistminer/miner.toml --check-login` sends your login to each configured pool and waits for a job without mining. |
| No shares on the pool yet | Wait for `first share accepted`. The console counts accepted (`A`), rejected (`R`) and unconfirmed (`U`) shares. Pool estimates depend on shares and elapsed time. |
| Lower speed than expected | Check sustained GPU clocks, power and temperature. Test an idle GPU offline with `Cist self-test --device 0 --human` and `Cist bench --device 0 --human`. |

[Report an issue](https://github.com/Kokf/CistMiner/issues/new/choose) with your version, GPU, driver and a short description. Omit addresses, account names, credentials, full logs and configuration files.
