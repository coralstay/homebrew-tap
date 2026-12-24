---
title: homebrew-tap
description: coralstay macOS Homebrew Tap 저장소 (enclave-ssh-queue Cask 배포)
authors: [coralstay, ai-antigravity]
license: AGPL-3.0-only
status: draft
created_date: '2026-12-17'
updated_date: '2026-12-24'
---
<!--
[왜] coralstay에서 제작한 macOS 네이티브 앱·명령줄 도구를 Homebrew 단일 명령으로 설치·업그레이드·제거할 수 있게 제공한다.
[동작] Casks/enclave-ssh-queue.rb Cask 정의로 EnclaveSSHQueue.app과 enclave-ssh-queue 명령을 설치한다.
[확인] brew style, ruby -c, brew audit --cask 및 docsync check --strict 실행으로 정합성을 검증한다.
[한계] Apple Developer ID 공증 전까지는 최초 설치 시 --no-quarantine 옵션 또는 xattr 격리 해제가 필요하다.
-->

# homebrew-tap

- **소개**: `coralstay`의 macOS용 Homebrew Tap 저장소로, 네이티브 앱과 명령줄 도구를 단일 Homebrew Cask 명령으로 배포합니다.
- **실측 · 특징**: 수록 패키지 1종(`enclave-ssh-queue` `0.6.0`, `arm64`, macOS `sonoma` 이상), `sha256` 다이제스트 고정 및 `ci.yml` 문법·스타일·감사 자동 검증 구성.
- **색인 · 설치**: [`Casks/enclave-ssh-queue.rb`](Casks/enclave-ssh-queue.rb) · `brew tap coralstay/tap` · [전체 문서 색인 (`docs/README.md`)](docs/README.md)
- **운영 · 보안 경계**: [보안 · 권한 경계 (`docs/security-boundary.md`)](docs/security-boundary.md) · [지속적 통합 (`ci.yml`)](.github/workflows/ci.yml)
- **검증 · 근거**: [표준 검증 리포트 (`VERIFICATION.md`)](docs/docsync/VERIFICATION.md) · [`LICENSE`](LICENSE)

## 1. 핵심 구조

배포 흐름은 Cask 명세 정의, 지속적 통합 검증, 로컬 macOS 설치·격리 해제의 3단계로 구성됩니다.

- **Cask 정의 ([`Casks/enclave-ssh-queue.rb`](Casks/enclave-ssh-queue.rb))**: 릴리스 `sha256` 해시 고정, `arm64`·`macos :sonoma` 제한, `.app`·실행 바이너리 연결, `uninstall`·`zap` 정리 경로를 선언합니다.
- **자동 검증 ([`.github/workflows/ci.yml`](.github/workflows/ci.yml))**: `ubuntu-latest` 러너의 Homebrew에서 `ruby -c`, `brew style coralstay/tap`, `brew audit --cask --os=sonoma --arch=arm`을 실행합니다.

| 패키지 | 종류 | 원본 저장소 | 설명 |
| :--- | :--- | :--- | :--- |
| `enclave-ssh-queue` | Cask (`.app` + 명령줄 도구) | [coralstay/enclave-ssh-queue](https://github.com/coralstay/enclave-ssh-queue) | Apple Secure Enclave 기반 Touch ID 1회 ON/OFF 토글 · 트랜잭션 아웃박스 SSH 에이전트 |

## 2. 저장소 구조

```text
homebrew-tap/
├── Casks/
│   └── enclave-ssh-queue.rb     # Cask 0.6.0 정의 (arm64 · macos sonoma · uninstall · zap)
├── .github/workflows/
│   └── ci.yml                   # ubuntu-latest 러너 ruby -c · brew style · brew audit 검증
├── docs/
│   ├── README.md                # 저장소 전체 문서 색인
│   ├── security-boundary.md     # sha256 · ad-hoc 서명 · 격리 해제 · CI 권한 경계
│   └── docsync/                 # facts.v1.json · evidence.v1.json · VERIFICATION.md
├── .docsync.json                # docsync v2 선언적 매니페스트 (meta_ops)
└── LICENSE                      # AGPL-3.0-only 전문
```

## 3. 빠른 시작

```bash
brew tap coralstay/tap
brew trust --cask coralstay/tap/enclave-ssh-queue
brew install --cask coralstay/tap/enclave-ssh-queue
xattr -dr com.apple.quarantine /Applications/EnclaveSSHQueue.app
/Applications/EnclaveSSHQueue.app/Contents/MacOS/enclave-ssh-queue autostart install
```

업그레이드 및 제거 명령은 다음과 같습니다.

```bash
brew upgrade --cask coralstay/tap/enclave-ssh-queue
brew uninstall --cask coralstay/tap/enclave-ssh-queue
```

## 4. 문서 지도

| 문서 | 경로 | 내용 |
| :--- | :--- | :--- |
| **보안 · 권한 경계** | [`docs/security-boundary.md`](docs/security-boundary.md) | `sha256` 무결성, `ad-hoc` 서명·격리 해제, `uninstall`/`zap`, CI 권한 |
| **전체 문서 색인** | [`docs/README.md`](docs/README.md) | 저장소 내 운영·보안·검증·Cask 정의 문서 목록 |
| **실측 검증 리포트** | [`docs/docsync/VERIFICATION.md`](docs/docsync/VERIFICATION.md) | `docsync` 결정론 검증 결과 및 재현 명령 |
| **지속적 통합 워크플로** | [`.github/workflows/ci.yml`](.github/workflows/ci.yml) | `ruby -c`, `brew style`, `brew audit --cask` 자동 게이트 |
| **Cask 정의** | [`Casks/enclave-ssh-queue.rb`](Casks/enclave-ssh-queue.rb) | `enclave-ssh-queue` 설치·종속성·제거 명세 |

## 5. 적용 경계 및 라이선스

- **적용 경계**: Apple Developer ID 공증이 적용되기 전까지 배포본은 `Hardened Runtime`이 포함된 `ad-hoc` 서명 상태이므로 최초 실행 전 `--no-quarantine` 옵션 또는 `xattr -dr com.apple.quarantine` 격리 해제가 필요합니다.
- **라이선스**: `AGPL-3.0-only` ([`LICENSE`](LICENSE)).
