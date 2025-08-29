import pathlib
from typing import Tuple


def get_repo_root() -> pathlib.Path:
    return pathlib.Path(__file__).resolve().parents[1]


def read_version() -> str:
    version_file = get_repo_root() / "VERSION"
    try:
        return version_file.read_text(encoding="utf-8").strip()
    except Exception:
        return "0.0.0"


def render_badge_html(version: str) -> str:
    return f"""
<div style="position: fixed; right: 12px; bottom: 12px; background: #0e1117; color: #e6edf3; border: 1px solid #30363d; border-radius: 6px; padding: 6px 10px; font-family: -apple-system, Segoe UI, Roboto, sans-serif; font-size: 12px; z-index: 9999; opacity: 0.9;">
  v{version}
</div>
"""
