---
title: homebrew-tap
description: coralstay macOS Homebrew Tap 저장소 (enclave-ssh-queue Cask 배포)
authors: [coralstay]
license: AGPL-3.0-only
status: draft
created_date: '2026-12-17'
updated_date: '2026-12-17'
---
<!--
[왜] coralstay에서 제작한 macOS 네이티브 앱·명령줄 도구를 Homebrew 단일 명령으로 설치·업그레이드·제거할 수 있게 제공한다.
[동작] Casks/enclave-ssh-queue.rb Cask 정의로 EnclaveSSHQueue.app과 enclave-ssh-queue 명령을 설치한다.
[확인] brew style, ruby -c, brew tap coralstay/tap, brew fetch --cask coralstay/tap/enclave-ssh-queue 및 GitHub Actions ci.yml로 검증한다.
[한계] Apple Developer ID 공증 전까지는 최초 설치 시 --no-quarantine 옵션 또는 xattr 격리 해제가 필요하다.
-->

# coralstay/homebrew-tap

`coralstay`의 macOS용 Homebrew Tap 저장소입니다.

## 설치

```bash
brew tap coralstay/tap
brew trust --cask coralstay/tap/enclave-ssh-queue
brew install --cask coralstay/tap/enclave-ssh-queue
xattr -dr com.apple.quarantine /Applications/EnclaveSSHQueue.app
/Applications/EnclaveSSHQueue.app/Contents/MacOS/enclave-ssh-queue autostart install
```

## 업그레이드 · 제거

```bash
brew upgrade --cask coralstay/tap/enclave-ssh-queue
brew uninstall --cask coralstay/tap/enclave-ssh-queue
```

## 수록 패키지

| 패키지 | 종류 | 원본 저장소 | 설명 |
| :--- | :--- | :--- | :--- |
| `enclave-ssh-queue` | Cask (`.app` + 명령줄 도구) | [coralstay/enclave-ssh-queue](https://github.com/coralstay/enclave-ssh-queue) | Apple Secure Enclave 기반 Touch ID 1회 ON/OFF 토글 · 트랜잭션 아웃박스 SSH 에이전트 |

## 라이선스

`AGPL-3.0-only` ([`LICENSE`](./LICENSE))
