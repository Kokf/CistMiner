# CistMiner

[English](./README.md) · **한국어** · [简体中文](./README.zh-CN.md) · [Русский](./README.ru.md)

**CistMiner는 Pearl(PRL)만 지원합니다.** NVIDIA RTX 50 시리즈에서 오버클럭 없이 채굴할 수 있습니다. 기본 `stock` 프로필은 현재 GPU 설정을 유지합니다.

[**Linux용 v1.0.0 다운로드**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.0) · [다운로드 검증](./SECURITY.md) · [풀별 예제와 옵션](./EXAMPLES.md) · [릴리스 노트](./RELEASE_NOTES.md) · [문제 신고](https://github.com/Kokf/CistMiner/issues/new/choose)

| 지원 코인 | 알고리즘 | GPU | 운영체제 | 개발자 수수료 |
| --- | --- | --- | --- | ---: |
| Pearl (PRL) | `pearlhash` | NVIDIA RTX 50 시리즈 (SM 12.0) | Linux x86-64 | 1% |

**RTX 5060 Ti** · 언더볼팅 환경에서 자체 비교용 빌드보다 [같은 클럭에서 처리량이 18.66% 높았고, 약 106.5 TH/s에서는 전력을 14 W 덜 썼습니다.](#성능-비교)

## 빠른 시작

Linux x86-64, glibc 2.34 이상, CUDA와 NVML을 지원하는 NVIDIA 드라이버가 필요합니다. 설치기에는 OpenSSL 3 이상이 필요합니다. 드라이버 595.112.07에서 테스트했습니다. **HiveOS는 지원하지 않습니다.**

[설치 및 검증 안내](./SECURITY.md)와 [사용권 계약](./EULA.md)을 읽고 [install.sh](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.0/install.sh)를 파일로 저장하세요. 내용을 확인한 뒤 저장한 폴더에서 실행하세요.

```bash
bash install.sh && "$HOME/.local/bin/Cist"
```

기본 설치 경로는 `~/.local/bin/Cist`입니다. `Cist`를 실행하면 터미널 패널에서 상태, 설정, GPU, 로그를 확인할 수 있습니다. 채굴은 자동으로 시작되지 않습니다.

1. 패널에서 **1**을 누르고 GPU(`0`, `0,2`, `0-2` 또는 `all`)와 풀을 선택한 뒤 지급 정보를 입력하세요. 지갑으로 지급받는 풀에는 `prl1…`로 시작하는 공개 수취 주소를 사용하세요. 시드 문구나 개인 키는 입력하지 마세요.
2. **s**로 설정을 저장한 뒤 **q**로 패널을 닫으세요. 저장 전에 **q**를 누르면 변경을 취소합니다.
3. 셸에서 `Cist mine`으로 채굴을 시작하세요. 풀이 첫 셰어를 승인하면 `first share accepted`가 표시됩니다. 종료하려면 **Ctrl+C**를 누르세요.

셸에서 `Cist`를 찾지 못하면 `export PATH="$HOME/.local/bin:$PATH"`를 실행하세요. `Cist setup`, `Cist -setup`, `Cist --setup`으로 언제든 설정을 다시 열 수 있습니다.

## 채굴 상태와 로그

별도 터미널에서 아래 명령을 실행하세요. 로컬 기록만 읽으므로 HTTP 서버가 필요 없습니다.

| 명령 | 표시 내용 |
| --- | --- |
| `Cist status` | GPU별 속도, 전력, 온도, 셰어 |
| `Cist log` | 최근 채굴 기록 |
| `Cist log -n 50` | 마지막 50줄 |
| `Cist log -f` | 새 로그 실시간 표시 |

**설정 파일** · 설치 후에는 어디서 실행하든 `~/.config/cistminer/miner.toml`을 사용합니다. 기본적으로 실시간 상태는 가능한 경우 메모리(tmpfs)에 저장하고, 로그는 `~/.local/state/cistminer/`에 보관합니다. 직접 압축을 푼 경우 `./CistMiner`는 설정 마법사를 열고 `./CistMiner mine`은 현재 폴더의 `miner.toml`로 채굴합니다.

[풀별 로그인과 백업 풀](./EXAMPLES.md#pools) · [설정 파일 예시](./miner.example.toml) · [Docker](./EXAMPLES.md#docker) · [모니터링과 문제 해결](./EXAMPLES.md#troubleshooting) · [명령행 옵션](./EXAMPLES.md#options)

## 성능 비교

개발 빌드의 오프라인 성능 비교에는 개발자 개인 PC 한 대와 RTX 5060 Ti 한 장을 사용했습니다.

| 오프라인 벤치마크 | 코어 클럭 | TH/s 환산값 | 평균 보드 전력 |
| --- | ---: | ---: | ---: |
| 자체 비교용 빌드 | 2,467 MHz | 89.775 | 101.61 W |
| **CistMiner** | **2,467 MHz** | **106.527** | **164.61 W** |
| 자체 비교용 빌드 | 2,932 MHz | 106.387 | 178.61 W |

- **동일 클럭** · 2,467 MHz에서 CistMiner의 처리량은 기준 대비 **118.66%**(+18.66%)였고 평균 보드 전력은 63 W 늘었습니다. 이미 오버클럭을 사용 중이라면 부하가 커져도 현재 클럭을 유지할 수 있을 때 추가 성능을 기대할 수 있습니다.
- **비슷한 처리량** · 2,932 MHz에서 돌린 비교용 빌드와 처리량 차이는 0.13%였습니다. CistMiner는 코어 클럭이 **465 MHz 낮았고** 평균 보드 전력은 **14 W 낮았습니다**(−7.84%).

세 측정 모두 언더볼팅을 위해 **V/F 곡선 오프셋 +270 MHz**를 적용하고 메모리 810 MHz, 전력 한도 180 W로 설정했습니다. 같은 클럭에서는 냉각이 좋을수록 전력이 더 낮아질 수 있습니다. 표는 로컬 처리량(TMAC/s)을 Pearl 기준으로 환산한 값이며 풀에서 추정한 TH/s와 차이가 날 수 있습니다.

## 개발자 수수료

완료한 채굴 작업량의 1%를 별도 TLS 연결로 처리합니다. 수수료 서버에 연결되지 않으면 채굴이 일시 중지될 수 있습니다. 오프라인 테스트에는 수수료가 없습니다.

[라이선스](./EULA.md) · [제삼자 소프트웨어 고지](./THIRD_PARTY_NOTICES.txt) · [보안 신고](./SECURITY.md#reporting)
