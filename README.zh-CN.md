# CistMiner

[English](./README.md) · [한국어](./README.ko.md) · **简体中文** · [Русский](./README.ru.md)

**CistMiner 仅支持挖掘 Pearl（PRL）。** 使用 NVIDIA RTX 50 系列显卡，无需超频即可开始挖矿。默认的 `stock` 模式会保留显卡现有设置。

[**下载 Linux 版 v1.0.0**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.0) · [验证下载文件](./SECURITY.md) · [矿池示例与命令行选项](./EXAMPLES.md) · [发行说明](./RELEASE_NOTES.md) · [获取支持](https://github.com/Kokf/CistMiner/issues/new/choose)

| 币种 | 算法 | 显卡 | 平台 | 开发者费用 |
| --- | --- | --- | --- | ---: |
| Pearl（PRL） | `pearlhash` | NVIDIA RTX 50 系列（SM 12.0） | Linux x86-64 | 1% |

**RTX 5060 Ti** · 在降压测试中，与内部基准相比，[同频算力提高了 18.66%，而在约 106.5 TH/s 时功耗降低了 14 W](#性能实测)。

## 快速开始

需要 glibc 2.34 或更高版本，以及支持 CUDA 和 NVML 的 NVIDIA Linux 驱动。[验证并解压发行包](./SECURITY.md)，然后进入解压后的 `CistMiner-1.0.0` 目录。

```bash
./CistMiner devices
./CistMiner mine -d 0 -p kryptex-hk -w YOUR_PRL_ADDRESS --worker rig01
```

用 `-d` 指定一张空闲显卡的编号。将 `YOUR_PRL_ADDRESS` 替换为你的公开收款地址（以 `prl1…` 开头）。切勿输入助记词或私钥。看到 `first share accepted` 即表示矿池已接受首份有效提交。按 **Ctrl+C** 可停止挖矿。

**想保存配置供下次使用？** 运行 `./examples/start_pearl.sh`。如果没有 `miner.toml`，向导会为 GPU 0 创建该文件并退出。检查配置后，再次运行脚本即可开始挖矿。

## 常用选项

| 选项 | 用途 |
| --- | --- |
| `-p kryptex-hk -p kryptex-sg` | 设置使用 TLS 连接的主矿池和备用矿池。运行 `./CistMiner pools` 查看列表。 |
| `-w YOUR_PRL_ADDRESS` | 为使用钱包地址登录的矿池指定公开的 Pearl 收款地址。 |
| `--worker rig01` | 设置矿池显示的矿机名称。 |
| `-d 0,2` | 使用 GPU 0 和 2。省略此项则使用所有受支持的显卡。 |
| `-c miner.toml` | 加载个人配置文件，请勿公开此文件。 |
| `--api-port 4068` | 启用[本地监控面板](http://127.0.0.1:4068/)，本机所有用户均可查看。 |

[矿池登录与故障切换](./EXAMPLES.md#pools) · [配置示例](./miner.example.toml) · [监控与故障排查](./EXAMPLES.md#troubleshooting) · [命令行参考](./EXAMPLES.md#options)

## 性能实测

所有基准测试均在我自己的电脑上完成，使用一张 RTX 5060 Ti。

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
