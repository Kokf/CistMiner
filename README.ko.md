# CistMiner

[English](./README.md) · **한국어** · [简体中文](./README.zh-CN.md) · [Русский](./README.ru.md)

**NVIDIA RTX 50 시리즈에서 오버클럭 없이 Pearl을 채굴하세요.**

[**Linux 다운로드**](https://github.com/Kokf/CistMiner/releases/latest) · [다운로드 검증](./SECURITY.md) · [릴리스 노트](./RELEASE_NOTES.md) · [문제 신고](https://github.com/Kokf/CistMiner/issues/new/choose)

| 코인 | 알고리즘 | GPU | 운영체제 | 개발자 수수료 |
| --- | --- | --- | --- | ---: |
| Pearl (PRL) | `pearlhash` | NVIDIA RTX 50 시리즈 (SM 12.0) | Linux x86-64 | 1% |

## RTX 5060 Ti 성능

**동일 클럭에서 기준 대비 118.66%**

2,467 MHz에서 처리량이 **18.66% 높았고** 평균 보드 전력은 63 W 늘었습니다. 이미 오버클럭을 사용 중이라면 전력과 냉각에 여유가 있어 현재 클럭을 유지할 수 있을 때 추가 성능을 기대할 수 있습니다.

**약 106.5 TH/s에서 코어 클럭 465 MHz 절감**

고클럭 기준과 처리량 차이는 0.13%였고, CistMiner의 평균 보드 전력은 **14 W 낮았습니다**(−7.84%).

| 오프라인 벤치마크 | 코어 클럭 | TH/s 환산값 | 평균 보드 전력 |
| --- | ---: | ---: | ---: |
| Tensor 전용 기준 | 2,467 MHz | 89.775 | 101.61 W |
| **CistMiner** | **2,467 MHz** | **106.527** | **164.61 W** |
| Tensor 전용 기준 | 2,932 MHz | 106.387 | 178.61 W |

모든 벤치마크는 개발자 개인 PC의 RTX 5060 Ti 한 장에서 진행했습니다.

세 측정 모두 언더볼팅을 위해 **V/F 곡선 오프셋 +270 MHz**, 메모리 810 MHz, 전력 한도 180 W를 적용했습니다. 같은 클럭에서는 냉각이 좋을수록 보드 전력이 더 낮아질 수 있습니다. 표는 로컬 처리량(TMAC/s)을 Pearl 기준으로 환산한 값이며 풀에 표시되는 TH/s와 차이가 날 수 있습니다.

## 빠른 시작

glibc 2.34 이상과 CUDA 및 NVML을 지원하는 NVIDIA Linux 드라이버가 필요합니다. [다운로드한 파일을 검증](./SECURITY.md)한 뒤 압축을 풉니다. 아래 `0`은 사용할 유휴 GPU 번호로 바꾸세요.

```bash
tar -xzf CistMiner-1.0.0-linux-x86_64.tar.gz
cd CistMiner-1.0.0
./CistMiner devices
./CistMiner self-test --device 0 --human
./CistMiner mine -d 0 -p kryptex-hk -p kryptex-eu -w YOUR_PRL_ADDRESS --worker rig01
```

`YOUR_PRL_ADDRESS`에는 공개 수취 주소만 입력하세요. 시드 문구나 개인 키는 필요하지 않습니다. **Ctrl+C**로 종료합니다.

<details>
<summary>설정 파일, 풀과 모니터링</summary>

```bash
./CistMiner pools
./CistMiner init --device 0
./CistMiner check-config -c miner.toml
./CistMiner mine -c miner.toml --api-port 4068
```

- F2Pool은 `-p f2pool --account YOUR_ACCOUNT --worker rig01`에 소문자 계정명을 입력합니다. 평문 TCP로 연결합니다.
- 기본 `stock` 프로필은 전력·클럭을 별도로 지정하지 않으면 현재 설정을 유지합니다. 벤치마크에 사용한 오프셋은 선택 사항입니다.
- 채굴 PC에서 [로컬 대시보드](http://127.0.0.1:4068/)를 열 수 있습니다. 활성화한 동안 같은 PC의 다른 사용자도 볼 수 있습니다.
- 오프라인 테스트는 `./CistMiner bench --device 0 --human`으로 실행합니다. 전체 채굴 옵션은 `./CistMiner mine --help`에서 확인하세요.

[설정 예시](./miner.example.toml) · [systemd 서비스](./examples/cistminer.service) · [서명 검증 설치기](https://github.com/Kokf/CistMiner/blob/main/install.sh)

</details>

**개발자 수수료** · 완료한 작업량의 1%를 별도 TLS 연결로 처리합니다. 수수료 서버에 연결되지 않으면 채굴이 일시 중지될 수 있습니다. 오프라인 테스트에는 수수료가 없습니다.

[라이선스](./EULA.md) · [제삼자 소프트웨어 고지](./THIRD_PARTY_NOTICES.txt) · [보안 신고](./SECURITY.md#reporting)
