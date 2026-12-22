# 코드 규칙

## 1. 구조
1. 모든 코드는 `src/myproject/` 패키지 안에 둔다.
2. 경로는 `myproject.config.PATHS`만 사용한다. 문자열 경로, `os.getcwd()`, 상대 경로 하드코딩 금지.
3. 다른 모듈은 항상 절대 import를 사용한다. `from myproject.utils import x`
4. 설정값은 `SETTINGS`(.env)에서만 읽는다. 코드에 비밀값을 쓰지 않는다.

## 2. 스타일
1. Python 3.10 이상. 모든 함수에 타입 힌트를 작성한다.
2. 포매터/린터는 ruff를 따른다 (`ruff check .`, 줄 길이 100).
3. 모든 public 함수/클래스에 한 줄 이상의 docstring을 작성한다.
4. 함수는 한 가지 일만 하며, 가능하면 40줄 이내로 유지한다.
5. 매직 넘버와 매직 문자열은 상수나 config로 뺀다.

## 3. 데이터
1. `data/` 안의 파일은 Git에 올리지 않는다 (.gitignore로 강제).
2. 데이터 접근은 `PATHS.data_raw`, `PATHS.data_processed`를 통해서만 한다.
3. 원본(raw) 데이터는 수정하지 않는다. 가공 결과만 processed에 저장한다.

## 4. 테스트
1. 실행 전 `scripts/generate_tests.py`가 `tests/auto/`에 테스트를 자동 생성한다.
2. 자동 생성 파일은 직접 수정하지 않는다. 동작 테스트는 `tests/` 바로 아래에 수동으로 작성한다.
3. 새 기능에는 최소 1개 이상의 테스트를 추가한다.

## 5. Git
1. 커밋 메시지: `type: 요약` (type = feat, fix, refactor, docs, test, chore)
2. `.env`, `data/` 내용, 비밀 키는 절대 커밋하지 않는다.
