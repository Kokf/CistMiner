# CistMiner

[English](./README.md) · [한국어](./README.ko.md) · **简体中文** · [Русский](./README.ru.md)

**在 NVIDIA RTX 50 系列显卡上挖掘 Pearl，无需超频。**

[**下载 Linux 版**](https://github.com/Kokf/CistMiner/releases/latest) · [验证下载文件](./SECURITY.md) · [发行说明](./RELEASE_NOTES.md) · [反馈问题](https://github.com/Kokf/CistMiner/issues/new/choose)

| 币种 | 算法 | 显卡 | 平台 | 开发者费用 |
| --- | --- | --- | --- | ---: |
| Pearl（PRL） | `pearlhash` | NVIDIA RTX 50 系列（SM 12.0） | Linux x86-64 | 1% |

## 性能实测 · RTX 5060 Ti

**同频算力达到基准的 118.66%。** 在 2,467 MHz 下，CistMiner 的算力 **提升了 18.66%**，显卡功耗增加了 63 W。已经超频？只要供电和散热能让显卡维持现有目标频率，就有机会在不进一步超频的情况下提升算力。

**等效算力约为 106.5 TH/s 时，核心频率低 465 MHz。** CistMiner 与高频基准的算力仅相差 0.13%，显卡功耗 **降低了 14 W**（−7.84%）。

| 离线测试 | 核心频率 | 等效算力（TH/s） | 显卡平均功耗 |
| --- | ---: | ---: | ---: |
| 纯 Tensor 基准 | 2,467 MHz | 89.775 | 101.61 W |
| **CistMiner** | **2,467 MHz** | **106.527** | **164.61 W** |
| 纯 Tensor 基准 | 2,932 MHz | 106.387 | 178.61 W |

所有测试均在我自己的电脑上完成，使用一张 RTX 5060 Ti。

三组测试均采用降压设置，**电压/频率（V/F）曲线偏移为 +270 MHz**，显存频率为 810 MHz，功耗上限为 180 W。固定核心频率时，改善散热可能进一步降低显卡功耗。表中数据为 Pearl 本地实测算力（TMAC/s），矿池显示的 TH/s 可能有所不同。

## 快速开始

需要 glibc 2.34 或更高版本，以及支持 CUDA 和 NVML 的 NVIDIA Linux 驱动。[验证压缩包](./SECURITY.md)后，解压并选择一张空闲显卡。将下方的 `0` 替换为你的显卡编号。

```bash
tar -xzf CistMiner-1.0.0-linux-x86_64.tar.gz
cd CistMiner-1.0.0
./CistMiner devices
./CistMiner self-test --device 0 --human
./CistMiner mine -d 0 -p kryptex-hk -p kryptex-eu -w YOUR_PRL_ADDRESS --worker rig01
```

请使用公开的收款地址。切勿输入助记词或私钥。按 **Ctrl+C** 停止挖矿。

<details>
<summary>配置、矿池与监控</summary>

```bash
./CistMiner pools
./CistMiner init --device 0
./CistMiner check-config -c miner.toml
./CistMiner mine -c miner.toml --api-port 4068
```

- 使用 F2Pool 时，指定 `-p f2pool --account YOUR_ACCOUNT --worker rig01`，账号名请用小写。F2Pool 使用明文 TCP 连接。
- 如果没有手动指定功耗和频率参数，默认的 `stock` 模式会保留当前设置。无需使用测试中的频率偏移值。
- 在矿机上打开[本地监控面板](http://127.0.0.1:4068/)。启用后，本机所有用户均可查看。
- 运行 `./CistMiner bench --device 0 --human` 进行离线测试，或运行 `./CistMiner mine --help` 查看全部挖矿选项。

[配置示例](./miner.example.toml) · [systemd 服务](./examples/cistminer.service) · [带签名验证的安装脚本](https://github.com/Kokf/CistMiner/blob/main/install.sh)

</details>

**开发者费用** · CistMiner 通过独立的 TLS 连接为开发者挖矿，占已完成计算量的 1%。若无法连接开发者费用服务，挖矿可能暂停。离线测试不收取费用。

[许可协议](./EULA.md) · [第三方声明](./THIRD_PARTY_NOTICES.txt) · [安全问题](./SECURITY.md#reporting)
