"""프로젝트 전역 경로와 설정의 단일 출처. 경로는 이 파일에서만 정의한다."""
from __future__ import annotations

import os
from dataclasses import dataclass
from pathlib import Path

from dotenv import load_dotenv

ROOT_DIR = Path(__file__).resolve().parents[2]
load_dotenv(ROOT_DIR / ".env")


@dataclass(frozen=True)
class Paths:
    """프로젝트 주요 경로 모음."""

    root: Path = ROOT_DIR
    src: Path = ROOT_DIR / "src" / "myproject"
    data_raw: Path = ROOT_DIR / "data" / "raw"
    data_processed: Path = ROOT_DIR / "data" / "processed"
    docs: Path = ROOT_DIR / "docs"
    tests_auto: Path = ROOT_DIR / "tests" / "auto"


@dataclass(frozen=True)
class Settings:
    """환경변수(.env)에서 읽는 설정값."""

    app_name: str = os.getenv("APP_NAME", "myproject")
    log_level: str = os.getenv("LOG_LEVEL", "INFO")


PATHS = Paths()
SETTINGS = Settings()
