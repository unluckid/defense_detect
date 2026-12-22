"""config 모듈의 경로 설정이 올바른지 확인하는 수동 테스트."""
from myproject.config import PATHS


def test_data_paths_are_under_root():
    """데이터 경로가 프로젝트 루트 하위에 있어야 한다."""
    assert PATHS.data_raw.is_relative_to(PATHS.root)
    assert PATHS.data_processed.is_relative_to(PATHS.root)
