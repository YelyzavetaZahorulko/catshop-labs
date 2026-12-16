import os

import requests

BASE = os.environ.get("QA_BASE_URL", "http://localhost:8080")
PARTNER = os.environ.get("QA_PROFILE", "") == "partner"


def test_ready_uses_postgres():
    body = requests.get(f"{BASE}/ready", timeout=5).json()
    assert body["ready"] is True
    assert body["store"] == "postgres"


def test_visits_are_stored_in_postgres():
    body = requests.get(f"{BASE}/visits", timeout=5).json()
    assert body["store"] == "postgres"


def test_post_to_health_is_rejected():
    r = requests.post(f"{BASE}/health", timeout=5)
    assert r.status_code == 405


def test_price_names_the_sku_either_way():
    r = requests.get(f"{BASE}/price/MK-III", timeout=10)
    assert r.json()["sku"] == "MK-III"
    if PARTNER:
        assert r.json()["currency"] == "UAH"
    else:
        assert r.status_code == 502
        assert r.json()["error"]
