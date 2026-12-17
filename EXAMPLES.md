# Mining Pearl (PRL) with CistMiner

[Download and verify](./SECURITY.md) · [Saved configuration](#configuration) · [Monitoring](#monitoring) · [HiveOS and Docker](#hiveos-and-docker) · [Pools](#pools) · [Options](#options) · [Troubleshooting](#troubleshooting)

CistMiner supports **Pearl (PRL) only** and selects `pearlhash` automatically. Follow the [verified installation guide](./SECURITY.md) to get `install.sh` from GitHub.

```bash
bash install.sh
Cist
```

The installer creates `~/.local/bin/Cist` by default. Type `Cist` from any directory to open the terminal panel for status, settings, GPUs and logs. If your shell cannot find the command, add `~/.local/bin` to your `PATH`.

## Configuration

1. Run `Cist setup` to choose your pool, payout and GPUs. You can also use `Cist -setup` or `Cist --setup`. Check GPU indices with `Cist devices`. Enter `0` for one GPU, `0,2` for two, `0-2` for GPUs 0 through 2 or `all` for every supported GPU.
2. Press **s** to save and exit or **q** to discard your edits. The wizard saves `~/.config/cistminer/miner.toml`. Opening the panel or saving settings never starts mining.
3. Run `Cist mine` to start with your saved settings. Press **Ctrl+C** to stop.

**Manual extraction** · From the extracted directory, `./CistMiner` opens the setup wizard. Run `./CistMiner mine` to use `miner.toml` in the current directory.

**Custom file** · To use a separate configuration, copy [miner.example.toml](./miner.example.toml) to `miner.toml` in the current directory. Replace the placeholder and review the GPU selection. The sample selects all supported GPUs. Keep credentials in the private file since command lines can appear in shell history and process lists.

```bash
chmod 600 miner.toml
Cist check-config -c miner.toml
Cist mine -c miner.toml
```

## Monitoring

Open a second terminal on the rig. These commands read local records from `~/.local/state/cistminer/` without an HTTP server.

| Command | Result |
| --- | --- |
| `Cist status` | Speed, power, temperature and shares per GPU |
| `Cist log` | Recent mining activity |
| `Cist log -n 50` | Last 50 lines |
| `Cist log -f` | Follow new entries |

For an optional browser dashboard, start mining with `Cist mine --api-port 4068` and open [127.0.0.1:4068](http://127.0.0.1:4068/). Any local user can view the read-only dashboard and `/stats`, `/health` and `/metrics` while enabled. For unattended rigs, review the paths and service account in the [systemd example](./examples/cistminer.service).

## HiveOS and Docker

**HiveOS** · Use the [verified installer](./SECURITY.md) from a shell on a rig with glibc 2.34+ and OpenSSL 3+. Run `Cist doctor` and check that your GPU appears as `SM 12.0 OK` before running `Cist setup`. This release provides a CLI only. It does not register a Flight Sheet.

**Docker** · Install [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/docker-specialized.html) on the host. After installing `Cist` on the host, check GPU access offline with the following command.

```bash
docker run --rm --read-only --network none --gpus all \
  --user "$(id -u):$(id -g)" \
  -e NVIDIA_DRIVER_CAPABILITIES=compute,utility \
  --mount "type=bind,src=$(readlink -f "$HOME/.local/bin/Cist"),dst=/usr/local/bin/Cist,readonly" \
  ubuntu:22.04 /usr/local/bin/Cist doctor
```

For mining, allow pool connections, mount your private TOML file read-only and pass its container path to `Cist mine -c`. Mount a writable directory owned by the mining user with mode `0700`. Set `CIST_STATE_DIR` to its absolute path for mining, status and logs. The [systemd example](./examples/cistminer.service) uses `/var/lib/cistminer` for this purpose.

We tested the CLI and configuration on HiveOS 0.6-230 and Docker 29.1.3 with Ubuntu 22.04 in VMs. We ran GPU self-tests on a separate Ubuntu host. If a user namespace maps driver ownership to `nobody`, GPU initialization can fail even when the panel opens. Check the driver installation with `Cist doctor`.

## Pools

`Cist pools` lists the bundled presets, regions, login types and connection URLs. Choose a nearby server and confirm the pool's payout settings. Use only your public `prl1…` address for wallet mining. Keep private keys and recovery phrases out of the miner.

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
| `--api-port` | Enable loopback monitoring on the chosen port. |
| `--json` | Write one JSON object per log line. |

Run `Cist mine --help` for the complete list.

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| GPU missing | Run `Cist doctor`. Check driver access and the GPU's SM 12.0 support. |
| Pool unreachable | Run `Cist doctor -c ~/.config/cistminer/miner.toml --check-pools` to test DNS, TCP and configured TLS without sending a login. |
| Login rejected | Check the pool's login type and worker name. `Cist doctor -c ~/.config/cistminer/miner.toml --check-login` sends your login to each configured pool and waits for a job without mining. |
| No shares on the pool yet | Wait for `first share accepted`. The console counts accepted (`A`), rejected (`R`) and unconfirmed (`U`) shares. Pool estimates depend on shares and elapsed time. |
| Lower speed than expected | Check sustained GPU clocks, power and temperature. Test an idle GPU offline with `Cist self-test --device 0 --human` and `Cist bench --device 0 --human`. |

[Report an issue](https://github.com/Kokf/CistMiner/issues/new/choose) with your version, GPU, driver and a short description. Omit addresses, account names, credentials, full logs and configuration files.
