# Mining Pearl (PRL) with CistMiner

[Download and verify](./SECURITY.md) · [Pools](#pools) · [Saved configuration](#configuration) · [Options](#options) · [Troubleshooting](#troubleshooting)

Run commands from the installed `CistMiner-1.0.0` directory. CistMiner supports **Pearl (PRL) only** and selects `pearlhash` automatically. Run `./CistMiner` to [set up your rig](#configuration), then `./CistMiner mine` to start. Press **Ctrl+C** to stop.

## Pools

`./CistMiner pools` lists the bundled presets, regions, login types and connection URLs. Choose a nearby server and confirm the pool's payout settings. Use only your public `prl1…` address for wallet mining. Keep private keys and recovery phrases out of the miner.

### Kryptex · wallet and TLS failover

```bash
./CistMiner mine -d 0 -p kryptex-hk -p kryptex-sg -w YOUR_PRL_ADDRESS --worker rig01
```

The first `-p` selects Hong Kong. The second adds Singapore as a backup. For a Kryptex mining ID, replace `-w YOUR_PRL_ADDRESS` with `--kryptex-account YOUR_KRYPTEX_ID`.

### HeroMiners · two GPUs over TLS

```bash
./CistMiner mine -d 0,2 -p herominers-eu -w YOUR_PRL_ADDRESS --worker rig01
```

This selects GPUs 0 and 2. Other wallet presets with TLS include `2miners-asia`, `peryn-us` and `suprnova-sg`.

### F2Pool · account and plaintext TCP

```bash
./CistMiner mine -d 0 -p f2pool --account YOUR_F2POOL_ACCOUNT --worker rig01
```

Set your payout address at F2Pool. Use a mining account starting with a lowercase letter, with 2–15 lowercase letters or digits in total. The worker name takes 1–15 letters or digits. This preset sends login and work data over plaintext TCP. Mixing TLS and plaintext pools is blocked by default.

## Configuration

Run `./CistMiner` without arguments to open the wizard. Select the GPUs, pool and payout address. Enter `0` for one GPU, `0,2` for two, `0-2` for GPUs 0 through 2 or `all` for every supported GPU. Use `./CistMiner devices` to check indices.

Press **s** to save `miner.toml` and exit or **q** to discard your edits. It never starts mining, even if a configuration already exists. Use `./CistMiner -setup` to edit your settings anytime. Run `./CistMiner mine` to start with the saved configuration.

You can also save a private copy of [miner.example.toml](./miner.example.toml) as `miner.toml`, replace the placeholder and set `chmod 600 miner.toml`. The sample selects all supported GPUs. Keep credentials in the private file since command lines can appear in shell history and process lists.

```bash
./CistMiner check-config -c miner.toml
./CistMiner mine -c miner.toml --api-port 4068
```

Open [127.0.0.1:4068](http://127.0.0.1:4068/) on the mining PC. The read-only dashboard and `/stats`, `/health` and `/metrics` are available to any local user while enabled. For unattended rigs, review the paths and service account in the [systemd example](./examples/cistminer.service).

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

Run `./CistMiner mine --help` for the complete list.

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| GPU missing | Run `./CistMiner doctor`. Check driver access and the GPU's SM 12.0 support. |
| Pool unreachable | Run `./CistMiner doctor -c miner.toml --check-pools` to test DNS, TCP and configured TLS without sending a login. |
| Login rejected | Check the pool's login type and worker name. `./CistMiner doctor -c miner.toml --check-login` sends your login to each configured pool and waits for a job without mining. |
| No shares on the pool yet | Wait for `first share accepted`. The console counts accepted (`A`), rejected (`R`) and unconfirmed (`U`) shares. Pool estimates depend on shares and elapsed time. |
| Lower speed than expected | Check sustained GPU clocks, power and temperature. Test an idle GPU offline with `./CistMiner self-test --device 0 --human` and `./CistMiner bench --device 0 --human`. |

[Report an issue](https://github.com/Kokf/CistMiner/issues/new/choose) with your version, GPU, driver and a short description. Omit addresses, account names, credentials, full logs and configuration files.
