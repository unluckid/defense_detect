# 워크플로우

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
    H --> I[git push]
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

## 3. 패키지 및 경로 의존 구조

```mermaid
flowchart TD
    ENV[.env] --> CFG[config.py<br/>PATHS / SETTINGS]
    CFG --> MAIN[main.py]
    CFG --> UTIL[utils/]
    CFG --> TEST[tests/]
    DATA[(data/ 로컬 전용)] -.->|PATHS.data_*| CFG
```
