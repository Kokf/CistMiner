# CistMiner

[English](./README.md) · **한국어** · [简体中文](./README.zh-CN.md) · [Русский](./README.ru.md)

**CistMiner는 Pearl(PRL)만 지원합니다.** NVIDIA RTX 50 시리즈에서 오버클럭 없이 채굴할 수 있습니다. 기본 `stock` 프로필은 현재 GPU 설정을 유지합니다.

[**Linux용 v1.0.0 다운로드**](https://github.com/Kokf/CistMiner/releases/tag/v1.0.0) · [다운로드 검증](./SECURITY.md) · [풀별 예제와 옵션](./EXAMPLES.md) · [릴리스 노트](./RELEASE_NOTES.md) · [문제 신고](https://github.com/Kokf/CistMiner/issues/new/choose)

| 지원 코인 | 알고리즘 | GPU | 운영체제 | 개발자 수수료 |
| --- | --- | --- | --- | ---: |
| Pearl (PRL) | `pearlhash` | NVIDIA RTX 50 시리즈 (SM 12.0) | Linux x86-64 | 1% |

**RTX 5060 Ti** · 언더볼팅 환경에서 자체 비교용 빌드보다 [같은 클럭에서 처리량이 18.66% 높았고, 약 106.5 TH/s에서는 전력을 14 W 덜 썼습니다.](#성능-비교)

## 빠른 시작

glibc 2.34 이상과 CUDA 및 NVML을 지원하는 NVIDIA Linux 드라이버가 필요합니다. [배포 파일을 검증하고 압축을 푼 뒤](./SECURITY.md) `CistMiner-1.0.0` 디렉터리에서 실행하세요.

```bash
./CistMiner devices
./CistMiner mine -d 0 -p kryptex-hk -w YOUR_PRL_ADDRESS --worker rig01
```

`-d 0`의 숫자는 사용할 유휴 GPU 번호로, `YOUR_PRL_ADDRESS`는 `prl1`로 시작하는 공개 수취 주소로 바꾸세요. 시드 문구나 개인 키는 입력하지 마세요. 풀이 첫 셰어를 승인하면 `first share accepted`가 표시됩니다. 종료하려면 **Ctrl+C**를 누르세요.

**설정을 저장하려면** `./examples/start_pearl.sh`를 실행하세요. `miner.toml`이 없으면 GPU 0을 사용하는 설정 파일을 만들고 종료합니다. 내용을 확인한 뒤 같은 스크립트를 다시 실행하면 채굴이 시작됩니다.

## 자주 쓰는 옵션

| 옵션 | 용도 |
| --- | --- |
| `-p kryptex-hk -p kryptex-sg` | 주 풀과 백업 풀을 순서대로 지정합니다. 두 풀 모두 TLS를 사용합니다. 전체 목록은 `./CistMiner pools`로 확인하세요. |
| `-w YOUR_PRL_ADDRESS` | 지갑으로 지급받을 Pearl 공개 주소입니다. |
| `--worker rig01` | 풀에 표시할 채굴기 이름입니다. |
| `-d 0,2` | GPU 0과 2를 사용합니다. 생략하면 지원 GPU를 모두 사용합니다. |
| `-c miner.toml` | 저장한 설정 파일을 불러옵니다. |
| `--api-port 4068` | 같은 PC의 모든 사용자가 볼 수 있는 [로컬 대시보드](http://127.0.0.1:4068/)를 엽니다. |

[풀별 로그인과 백업 풀](./EXAMPLES.md#pools) · [설정 파일 예시](./miner.example.toml) · [모니터링과 문제 해결](./EXAMPLES.md#troubleshooting) · [명령행 옵션](./EXAMPLES.md#options)

## 성능 비교

모든 벤치마크는 개발자 개인 PC의 RTX 5060 Ti 한 장에서 진행했습니다.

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
