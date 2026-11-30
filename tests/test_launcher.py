"""The single launcher: run-app.bat starts every web app and works without a console."""

from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BAT = ROOT / "run-app.bat"


def test_one_launcher_starts_both_apps() -> None:
    assert BAT.exists()
    assert not (ROOT / "run-label-app.bat").exists()  # folded into run-app.bat
    text = BAT.read_text(encoding="ascii")
    assert r"src\uyam\app.py" in text and r"src\uyam\label_app.py" in text
    assert "8501" in text and "8502" in text
    for option in ("all", "main", "label"):
        assert f'"{option}"' in text


def test_launcher_is_crlf_and_avoids_console_only_commands() -> None:
    raw = BAT.read_bytes()
    assert b"\r\n" in raw and b"\n" not in raw.replace(b"\r\n", b"")  # cmd needs CRLF
    lines = [ln.strip().lower() for ln in raw.decode("ascii").splitlines()]
    code = [ln for ln in lines if ln and not ln.startswith("rem")]
    # `timeout` and `pause` fail or hang when the launcher runs without a console.
    assert not any(ln.startswith("timeout") or " timeout /t" in ln for ln in code)
    assert not any(ln == "pause" for ln in code)
