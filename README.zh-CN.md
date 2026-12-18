# CistMiner

[English](./README.md) · [한국어](./README.ko.md) · **简体中文** · [Русский](./README.ru.md)

**CistMiner 仅支持挖掘 Pearl（PRL）。** 使用 NVIDIA RTX 50 系列显卡，无需超频即可开始挖矿。默认的 `stock` 模式会保留显卡现有设置。

[**下载 Linux 版 v1.0.0**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.0) · [验证下载文件](./SECURITY.md) · [矿池示例与命令行选项](./EXAMPLES.md) · [发行说明](./RELEASE_NOTES.md) · [获取支持](https://github.com/Kokf/CistMiner/issues/new/choose)

| 币种 | 算法 | 显卡 | 平台 | 开发者费用 |
| --- | --- | --- | --- | ---: |
| Pearl（PRL） | `pearlhash` | NVIDIA RTX 50 系列（SM 12.0） | Linux x86-64 | 1% |

**RTX 5060 Ti** · 在降压测试中，与内部基准相比，[同频算力提高了 18.66%，而在约 106.5 TH/s 时功耗降低了 14 W](#性能实测)。

## 快速开始

需要 Linux x86-64、glibc 2.34 或更高版本，以及支持 CUDA 和 NVML 的 NVIDIA 驱动。安装脚本需要 OpenSSL 3 或更高版本。测试使用的驱动版本为 595.112.07。**不支持 HiveOS。**

请先阅读[安装与验证指南](./SECURITY.md)和[许可协议](./EULA.md)，将 [install.sh](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.0/install.sh) 保存为本地文件。检查脚本内容后，在文件所在目录执行以下命令。

```bash
bash install.sh && "$HOME/.local/bin/Cist"
```

默认安装路径为 `~/.local/bin/Cist`。运行 `Cist` 即可打开终端面板，查看运行状态、设置、显卡和日志。打开面板不会自动开始挖矿。

1. 在面板中按 **1**，选择显卡（`0`、`0,2`、`0-2` 或 `all`）和矿池，再填写收款信息。如果矿池使用钱包地址登录，请输入以 `prl1…` 开头的公开收款地址。切勿输入助记词或私钥。
2. 按 **s** 保存设置，再按 **q** 退出面板。保存前按 **q** 可取消修改。
3. 回到命令行，运行 `Cist mine` 开始挖矿。看到 `first share accepted` 即表示矿池已接受首份有效提交。按 **Ctrl+C** 可停止挖矿。

如果找不到 `Cist` 命令，请执行 `export PATH="$HOME/.local/bin:$PATH"`。随时运行 `Cist setup`、`Cist -setup` 或 `Cist --setup` 即可重新打开设置。

## 查看状态和日志

在另一个终端中运行以下命令即可查看本地记录，无需 HTTP 服务器。

| 命令 | 显示内容 |
| --- | --- |
| `Cist status` | 每张显卡的算力、功耗、温度和份额统计 |
| `Cist log` | 最近的挖矿记录 |
| `Cist log -n 50` | 最后 50 行 |
| `Cist log -f` | 实时显示新增日志 |

**配置文件** · 安装后，在任意目录运行都会使用 `~/.config/cistminer/miner.toml`。默认情况下，实时状态优先存储在内存（tmpfs）中，日志保存在 `~/.local/state/cistminer/`。手动解压后，运行 `./CistMiner` 可打开设置向导，运行 `./CistMiner mine` 则使用当前目录中的 `miner.toml` 开始挖矿。

[矿池登录与故障切换](./EXAMPLES.md#pools) · [配置示例](./miner.example.toml) · [Docker](./EXAMPLES.md#docker) · [监控与故障排查](./EXAMPLES.md#troubleshooting) · [命令行参考](./EXAMPLES.md#options)

## 性能实测

本次离线对比测试使用 CistMiner 开发版，在开发者的一台电脑上进行，仅使用一张 RTX 5060 Ti。

| 离线测试 | 核心频率 | 等效算力（TH/s） | 显卡平均功耗 |
| --- | ---: | ---: | ---: |
| 内部基准 | 2,467 MHz | 89.775 | 101.61 W |
| **CistMiner** | **2,467 MHz** | **106.527** | **164.61 W** |
| 内部基准 | 2,932 MHz | 106.387 | 178.61 W |

- **相同频率** · 在 2,467 MHz 下，CistMiner 的算力达到内部基准的 **118.66%**（提升 18.66%），显卡功耗增加了 63 W。已经超频的显卡如果能在负载下维持现有频率，也有机会获得更高的算力。
- **相近算力** · 与 2,932 MHz 的基准结果相比，CistMiner 的算力仅相差 0.13%，核心频率 **低 465 MHz**，显卡功耗 **低 14 W**（降低 7.84%）。

三组测试都将 **V/F 曲线偏移设为 +270 MHz** 来降低电压，显存频率为 810 MHz，功耗上限为 180 W。固定频率时，改善散热可能进一步降低功耗。表中数据为 Pearl 本地实测算力（TMAC/s），矿池估算的算力可能有所不同。

## 开发者费用

CistMiner 通过独立的 TLS 连接为开发者挖矿，占已完成计算量的 1%。若无法连接开发者费用服务，挖矿可能暂停。离线测试不收取费用。

[许可协议](./EULA.md) · [第三方声明](./THIRD_PARTY_NOTICES.txt) · [安全问题](./SECURITY.md#reporting)
