from app import make_response


def test_health():
    assert make_response("/health") == (200, {"status": "ok"})


def test_unknown_path():
    code, _ = make_response("/nope")
    assert code == 404
