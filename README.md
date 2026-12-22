# myproject

## 시작하기
1. `.\scripts\setup_env.ps1` 로 환경 구축
2. `.env` 파일 값 확인
3. `.\scripts\run.ps1` 로 점검 → 테스트 생성 → 테스트 → 실행

자세한 규칙은 `docs/RULES.md`, 흐름은 `docs/WORKFLOW.md`를 참고하세요.

## 협업 기본 규칙
- `main`은 배포·제출 기준선이며 직접 푸시하지 않고 PR로만 변경합니다.
- 작업 브랜치는 `feat/<이름 또는 모듈>/<기능>` 또는 `exp/<주제>/<실험명>` 형식을 사용합니다.
- PR에는 목적, 데이터·가중치 영향, 확인한 테스트를 적고 최소 1명 이상의 리뷰 승인을 받습니다.
- 기본 검증은 `./scripts/run.ps1` 또는 가상환경에서 `python -m pytest -q`로 실행합니다.
