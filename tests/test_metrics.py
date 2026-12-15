import json

import pytest

from src.evaluation.metrics import evaluate


def test_toy_example(tmp_path):
    res = evaluate([0, 1, 1, 0], [0, 1, 0, 0], [0.1, 0.9, 0.4, 0.2],
                   "toy", "unit", train_time_s=1.0, latency_ms=0.5, results_dir=tmp_path)
    assert res["precision"] == pytest.approx(1.0)
    assert res["recall"] == pytest.approx(0.5)
    assert res["f1"] == pytest.approx(2 / 3, abs=1e-3)
    assert res["roc_auc"] == pytest.approx(1.0)
    assert res["confusion"] == {"tn": 2, "fp": 0, "fn": 1, "tp": 1}
    saved = json.loads((tmp_path / "unit_toy.json").read_text())
    assert saved["f1"] == pytest.approx(res["f1"])


def test_no_positive_predictions(tmp_path):
    res = evaluate([0, 1], [0, 0], [0.2, 0.3], "none", "unit", results_dir=tmp_path)
    assert res["precision"] == 0.0 and res["f1"] == 0.0
