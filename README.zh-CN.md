# CistMiner

[English](./README.md) · [한국어](./README.ko.md) · **简体中文** · [Русский](./README.ru.md)

**CistMiner 仅支持挖掘 Pearl（PRL）**，适用于 Linux x86-64 和 NVIDIA RTX 50 系列显卡（SM 12.0）。默认的 `stock` 模式保留现有频率和功耗上限。开发者费率为 0.1%。

[**下载 Linux 版 v1.0.3**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.3) · [验证下载文件](./SECURITY.md) · [矿池与命令行选项](./EXAMPLES.md) · [发行说明](./RELEASE_NOTES.md) · [获取支持](https://github.com/Kokf/CistMiner/issues/new/choose)

**v1.0.3 更新** · 在配备 36 个 SM 的桌面版 RTX 5060 Ti 上，默认的 `stock` 模式会自动选择新的计算方式。其他显卡、手动指定的工作批次大小和 `max` 模式均沿用原有的计算方式。

## 快速开始

运行需要 glibc 2.34 或更高版本和兼容的 NVIDIA 驱动，无需单独安装 CUDA Toolkit。安装脚本需要 OpenSSL 3 或更高版本。**不支持 HiveOS。**

### 1. 安装 CistMiner

请先阅读[安装与验证指南](./SECURITY.md)和[许可协议](./EULA.md)，将 [install.sh](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.3/install.sh) 保存到本地。检查脚本内容后，以普通用户身份在脚本所在目录中运行以下命令。

```bash
bash install.sh && "$HOME/.local/bin/Cist"
```

安装完成后会打开终端面板，不会自动开始挖矿。运行 `Cist` 可重新打开面板。如果找不到该命令，请执行 `export PATH="$HOME/.local/bin:$PATH"`。

### 2. 配置显卡和矿池

在面板中按 **1**，选择显卡（`0`、`0,2`、`0-2` 或 `all`）和矿池，再填写收款信息。如果矿池使用钱包地址登录，请输入以 `prl1…` 开头的公开收款地址。切勿输入助记词或私钥。

按 **s** 保存设置，再按 **q** 退出面板。以后可运行 `Cist setup` 修改设置。

### 3. 开始挖矿

回到终端，运行 `Cist mine`。看到 `first share accepted` 即表示矿池已接受第一份有效份额。按 **Ctrl+C** 可停止挖矿。

## 查看状态和日志

在另一个终端中运行 `Cist status`，查看每张显卡的算力、功耗、温度和份额统计。运行 `Cist log -n 50` 可查看最近 50 行日志，运行 `Cist log -f` 可实时查看新增记录。

安装后的 `Cist` 从 `~/.config/cistminer/miner.toml` 读取配置，日志保存在 `~/.local/state/cistminer/`。如果手动解压安装包，运行 `./CistMiner` 可打开设置向导，运行 `./CistMiner mine` 则使用当前目录中的 `miner.toml` 开始挖矿。

[配置示例](./miner.example.toml) · [矿池登录](./EXAMPLES.md#pools) · [Docker](./EXAMPLES.md#docker) · [故障排查](./EXAMPLES.md#troubleshooting)

## 性能实测

**以下数据来自 v1.0.2 开发版。** 2026 年 12 月 21 日，我们保留各显卡原有的频率和功耗上限，进行了两轮离线测试。每轮预热 2 秒，测量约 20 秒。下表列出两轮测量的平均值。

| 显卡 | 功耗上限 | 显卡平均功耗 | 吞吐量（TMAC/s） |
| --- | ---: | ---: | ---: |
| RTX 5060 | 155 W | 154.70 W | 87.38 |
| RTX 5060 Ti | 180 W | 178.70 W | 103.36 |
| RTX 5070 | 250 W | 249.46 W | 140.62 |
| RTX 5070 Ti | 300 W | 300.13 W | 199.45 |
| RTX 5080 | 360 W | 359.79 W | 234.32 |

这些数据是在更新 RTX 5060 Ti 计算方式之前测得的。您的设备实测值和矿池估算的算力可能与表中数据不同。

要在本机进行[离线测试](./EXAMPLES.md#offline-benchmark)，请先运行 `Cist devices`，找到一张空闲显卡。将下方的 `0` 替换为该显卡的编号，先检查计算结果，再测量吞吐量。

```bash
Cist self-test --device 0 --human
Cist bench --device 0 --duration 20 --warmup 2 --human
```

## 开发者费用

CistMiner v1.0.3 通过独立的 TLS 连接为开发者挖矿，占已完成计算量的 0.1%。我们计划在后续版本中根据开发进度小幅调整开发者费率。

若无法连接开发者费用服务，挖矿可能暂停。离线测试免费。如需在控制台查看开发者矿池的主机名和端口，请运行 `Cist mine --show-fee-pool`。

[许可协议](./EULA.md) · [第三方声明](./THIRD_PARTY_NOTICES.txt) · [安全问题](./SECURITY.md#reporting)
