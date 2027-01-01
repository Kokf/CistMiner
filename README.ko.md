# CistMiner

[English](./README.md) · **한국어** · [简体中文](./README.zh-CN.md) · [Русский](./README.ru.md)

**CistMiner는 Linux에서 NVIDIA RTX 50 시리즈로 Pearl(PRL)을 채굴합니다.** 기본 `stock` 프로필은 GPU 모델에 맞춰 작업을 배분하고 현재 클럭과 전력 한도를 유지합니다. [개발자 수수료](#개발자-수수료)는 0.1%입니다.

[**v1.0.3 다운로드**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.3) · [파일 검증](./SECURITY.md) · [벤치마크](#성능-측정) · [풀별 예제와 명령어](./EXAMPLES.md) · [릴리스 노트](./RELEASE_NOTES.md) · [문제 신고](https://github.com/Kokf/CistMiner/issues/new/choose)

**v1.0.3 변경 사항** · 데스크톱 RTX 5060 Ti(36 SM)에서 기본 `stock` 프로필이 새 계산 방식을 자동으로 선택합니다. 다른 GPU와 수동으로 지정한 작업 크기, `max` 프로필에는 기존 방식을 유지합니다.

## 빠른 시작

Linux x86-64에서 glibc 2.34 이상과 GPU(SM 12.0)를 지원하는 NVIDIA 드라이버가 필요합니다. 설치기는 OpenSSL 3 이상을 사용합니다. 모니터 없이 사용할 수 있으며 CUDA Toolkit은 따로 설치할 필요가 없습니다. **HiveOS는 지원하지 않습니다.**

### 1. 설치

[설치 및 검증 안내](./SECURITY.md)와 [사용권 계약](./EULA.md)을 읽고 [install.sh](https://raw.githubusercontent.com/Kokf/CistMiner/v1.0.3/install.sh)를 저장하세요. 스크립트를 검토한 뒤 저장한 폴더에서 일반 사용자로 실행하세요.

```bash
bash install.sh && "$HOME/.local/bin/Cist"
```

설치 후 패널이 열립니다. 채굴은 자동으로 시작되지 않습니다. `Cist`로 패널을 다시 열 수 있습니다. 명령어를 찾지 못하면 `export PATH="$HOME/.local/bin:$PATH"`를 실행하세요.

### 2. GPU와 풀 설정

패널에서 **1**을 누르고 GPU(`0`, `0,2`, `0-2` 또는 `all`)와 풀을 선택하세요. 지갑 주소로 로그인하는 풀에는 `prl1…`로 시작하는 공개 수취 주소를 입력하세요. 개인 키나 복구 문구는 절대 입력하지 마세요.

**s**로 저장하고 **q**로 패널을 닫으세요. 나중에 `Cist setup`으로 설정을 수정할 수 있습니다.

### 3. 채굴 시작

터미널에서 `Cist mine`을 실행하세요. 풀이 첫 셰어를 승인하면 `first share accepted`가 표시됩니다. 종료하려면 **Ctrl+C**를 누르세요.

## 상태와 로그

다른 터미널에서 `Cist status`로 GPU별 속도, 전력, 온도와 셰어 수를 확인하세요. `Cist log -n 50`은 마지막 50줄을 보여 주고 `Cist log -f`는 새 로그를 실시간으로 표시합니다.

설치한 `Cist`는 `~/.config/cistminer/miner.toml`에서 설정을 읽고 `~/.local/state/cistminer/`에 로그를 보관합니다. 직접 압축을 푼 경우 `./CistMiner`는 설정 마법사를 열고 `./CistMiner mine`은 현재 폴더의 `miner.toml`로 채굴합니다.

[설정 예시](./miner.example.toml) · [풀 로그인과 백업 풀](./EXAMPLES.md#pools) · [Docker](./EXAMPLES.md#docker) · [문제 해결](./EXAMPLES.md#troubleshooting)

## 성능 측정

**v1.0.2 개발 빌드 측정값입니다.** 2026년 12월 21일에 각 GPU의 클럭과 전력 한도를 그대로 두고 오프라인에서 두 번씩 측정했습니다. 매번 2초 예열한 뒤 약 20초씩 측정해 평균을 냈습니다.

| GPU | 전력 한도 | 평균 보드 전력 | 처리량 (TMAC/s) |
| --- | ---: | ---: | ---: |
| RTX 5060 | 155 W | 154.70 W | 87.38 |
| RTX 5060 Ti | 180 W | 178.70 W | 103.36 |
| RTX 5070 | 250 W | 249.46 W | 140.62 |
| RTX 5070 Ti | 300 W | 300.13 W | 199.45 |
| RTX 5080 | 360 W | 359.79 W | 234.32 |

RTX 5060 Ti 계산 방식을 변경하기 전에 측정했습니다. 사용자 장비의 실제 처리량과 풀에서 추정한 속도는 표와 다를 수 있습니다.

[직접 시험](./EXAMPLES.md#offline-benchmark)하려면 `Cist devices`로 사용 가능한 GPU 번호를 확인하세요. 아래의 `0`을 유휴 GPU 번호로 바꿔 계산 결과를 먼저 검증하고 처리량을 측정하세요.

```bash
Cist self-test --device 0 --human
Cist bench --device 0 --duration 20 --warmup 2 --human
```

## 개발자 수수료

CistMiner v1.0.3은 완료한 채굴 작업량의 0.1%를 별도 TLS 연결을 통해 개발자에게 배분합니다. 향후 버전에서는 개발 진행 상황에 따라 수수료를 소폭 조정할 계획입니다.

수수료 서버에 연결되지 않으면 채굴이 일시 중지될 수 있습니다. 오프라인 테스트는 무료입니다. 수수료 풀의 호스트와 포트는 `Cist mine --show-fee-pool`로 확인할 수 있습니다.

[사용권 계약](./EULA.md) · [제삼자 소프트웨어 고지](./THIRD_PARTY_NOTICES.txt) · [보안 신고](./SECURITY.md#reporting)
