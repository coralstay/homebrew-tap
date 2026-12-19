---
title: docs-index
description: coralstay/homebrew-tap 전체 문서 색인 및 역할별 안내
authors: [coralstay, ai-antigravity]
license: AGPL-3.0-only
status: draft
created_date: '2026-12-19'
updated_date: '2026-12-19'
---
<!--
[왜] homebrew-tap 저장소의 운영·보안·검증 문서를 한곳에서 찾아볼 수 있도록 진입 색인을 제공한다.
[동작] 저장소 루트 README, 보안 경계 문서, docsync 검증 리포트 및 사실 원장, Cask 정의, CI 워크플로를 역할별로 연결한다.
[확인] docsync check --strict 실행으로 상대 링크 실존 여부와 표 정합성을 검증한다.
[한계] 실제 애플리케이션 내부 동작과 Secure Enclave 기능 상세 문서는 원본 저장소(coralstay/enclave-ssh-queue)에서 관리한다.
-->

# 문서 색인 (`coralstay/homebrew-tap`)

| 구분 | 문서 | 경로 | 설명 |
| :--- | :--- | :--- | :--- |
| **대문** | 저장소 루트 안내 | [`README.md`](../README.md) | 5단 요약, 설치·업그레이드·제거 명령, 패키지 표 |
| **보안** | 보안 · 권한 경계 | [`docs/security-boundary.md`](security-boundary.md) | `sha256` 무결성, `ad-hoc` 서명·격리 해제, `zap` 정리 범위, CI 최소 권한 |
| **검증** | 실측 검증 리포트 | [`docs/docsync/VERIFICATION.md`](docsync/VERIFICATION.md) | `docsync` 기계 검증 결과 및 재현 명령 |
| **원장** | 사실 원장 · 증거 | [`docs/docsync/facts.v1.json`](docsync/facts.v1.json) | `VERIFICATION.md` 생성에 사용되는 순수 결정론 JSON 원장 |
| **패키지** | Cask 정의 | [`Casks/enclave-ssh-queue.rb`](../Casks/enclave-ssh-queue.rb) | `enclave-ssh-queue` 버전 `0.5.2` 설치·제거·`caveats` 정의 |
| **자동화** | 지속적 통합 워크플로 | [`.github/workflows/ci.yml`](../.github/workflows/ci.yml) | `ruby -c`, `brew style`, `brew audit --cask` 검증 파이프라인 |
