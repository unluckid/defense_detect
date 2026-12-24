# 워크플로우

## 0. 브랜치와 PR 규칙

- `main`: 배포·제출 기준선. 직접 푸시 금지, PR과 리뷰 승인 후 병합한다.
- `develop`: 통합이 필요한 경우 사용하는 개발 기준선이다. `main`에 병합하기 전 검증한다.
- 기능·실험 브랜치는 각각 `feat/<이름 또는 모듈>/<기능>` 또는 `exp/<주제>/<실험명>`으로 만든다.
- PR에는 변경 목적, 데이터·가중치 영향, 실행한 테스트를 적는다. 최소 1명 리뷰 승인과 CI 통과를 권장한다.
- 저장소 관리자 1~2명이 `main` 병합 권한을 갖고, 나머지는 PR 작성·리뷰부터 시작한다.

## 1. 개발 전체 흐름

```mermaid
flowchart LR
    A[setup_env.ps1<br/>환경 구축] --> B[check_env.ps1<br/>환경 점검]
    B --> C[코드 작성<br/>src/myproject]
    C --> D[run.ps1]
    D --> E[generate_tests.py<br/>테스트 자동 생성]
    E --> F[pytest<br/>테스트 실행]
    F -->|통과| G[main 실행]
    F -->|실패| C
    G --> H[git commit]
    H --> I[작업 브랜치 push]
    I --> J[PR 생성 및 리뷰]
    J -->|승인 + CI 통과| K[main 또는 develop 병합]
```

## 2. 커밋 및 푸시 흐름

```mermaid
sequenceDiagram
    participant Dev as 개발자
    participant Git as Git
    participant Hook as pre-push 훅
    participant Check as check_env.ps1

    Dev->>Git: git commit
    Dev->>Git: git push
    Git->>Hook: pre-push 실행
    Hook->>Check: 환경 점검
    Check-->>Hook: 통과 시 0 / 실패 시 1
    Hook-->>Git: 실패 시 푸시 차단
    Git-->>Dev: 푸시 완료
```

## 4. 검증 명령

PowerShell에서는 저장소 루트에서 `./scripts/run.ps1`을 실행한다. 테스트만 실행할 때는
가상환경의 `python -m pytest -q`를 사용한다. 팀원의 Python 경로가 다르면
`./scripts/setup_env.ps1 -PythonCmd <python 경로>`로 가상환경을 만든다.

## 5. 패키지 및 경로 의존 구조

```mermaid
flowchart TD
    ENV[.env] --> CFG[config.py<br/>PATHS / SETTINGS]
    CFG --> MAIN[main.py]
    CFG --> UTIL[utils/]
    CFG --> TEST[tests/]
    DATA[(data/ 로컬 전용)] -.->|PATHS.data_*| CFG
```
