---
title: security-boundary
description: coralstay/homebrew-tap Cask 배포 무결성·서명·격리 해제·지속적 통합 권한 경계 문서
authors: [coralstay, ai-antigravity]
license: AGPL-3.0-only
status: draft
created_date: '2026-12-19'
updated_date: '2026-12-24'
---
<!--
[왜] 패키지 배포 저장소는 외부 릴리스 아카이브를 로컬 macOS 시스템에 설치하므로 체크섬 검증, 서명·격리 상태, 제거 범위, 자동화 권한 경계를 명확히 분리해야 한다.
[동작] Cask 정의(Casks/enclave-ssh-queue.rb)의 SHA-256 해시 고정, ad-hoc 서명 및 Hardened Runtime 안내, 최소 권한 CI 워크플로(.github/workflows/ci.yml)로 배포 경계를 유지한다.
[확인] ruby -c Casks/enclave-ssh-queue.rb, brew style, brew audit --cask 및 docsync check --strict 실행으로 정합성을 확인한다.
[한계] Apple Developer ID 공증이 적용되기 전까지는 최초 실행 전 사용자가 xattr 격리 해제 또는 --no-quarantine 적용 여부를 직접 선택해야 한다.
-->

# 보안 및 권한 경계

## 1. 아티팩트 무결성 및 신뢰 경계

- **해시 고정**: [`Casks/enclave-ssh-queue.rb`](../Casks/enclave-ssh-queue.rb)는 릴리스 아카이브(`EnclaveSSHQueue-0.6.0-macos-arm64.zip`)의 `sha256` 다이제스트를 명시해 다운로드 변조를 차단합니다.
- **실행 환경 제한**: `depends_on arch: :arm64` 및 `depends_on macos: :sonoma` 선언으로 Apple Silicon 및 macOS Sonoma 이상 환경으로 설치 대상을 제한합니다.
- **탭 신뢰 등록**: 설치 전 `brew trust --cask coralstay/tap/enclave-ssh-queue` 명령으로 사용자 신뢰 상태를 명시적으로 확인합니다.

## 2. 서명 · 격리 및 제거 범위

- **서명 및 미공증 한계**: 현재 배포본은 `Hardened Runtime`이 적용된 `ad-hoc` 서명 상태이며 Apple 공증(`notarization`)은 미적용 상태입니다. 최초 실행 전 `xattr -dr com.apple.quarantine /Applications/EnclaveSSHQueue.app`으로 격리 속성을 해제해야 합니다.
- **자동 실행 및 정리 범위**: Cask `uninstall`은 `com.coralstay.enclave-ssh-queue`의 `launchctl` 항목과 프로세스 종료를 수행하며, `zap`은 `~/Library/Application Support/enclave-ssh-queue`, `LaunchAgents` plist, 로그 파일만 삭제 대상으로 지정합니다.

## 3. 지속적 통합 워크플로 권한 경계

- **최소 권한**: [`.github/workflows/ci.yml`](../.github/workflows/ci.yml)은 `permissions: contents: read` 읽기 전용 권한만 사용하며 쓰기 토큰이나 배포 비밀 키를 요구하지 않습니다.
- **정적 검증**: `ubuntu-latest` 러너의 Homebrew에서 `ruby -c`, `brew style coralstay/tap`, `brew audit --cask --os=sonoma --arch=arm coralstay/tap/enclave-ssh-queue`를 실행해 문법과 Homebrew Cask 규칙 위반을 차단합니다.
