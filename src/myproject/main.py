"""애플리케이션 진입점."""
from myproject.config import PATHS, SETTINGS


def main() -> None:
    """앱 실행 진입 함수."""
    print(f"[{SETTINGS.app_name}] root = {PATHS.root}")


if __name__ == "__main__":
    main()
