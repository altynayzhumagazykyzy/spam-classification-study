"""Shared evaluation used by EVERY model (classical and transformer).

Call evaluate(...) once per model and dataset on the TEST split.
It returns the metrics and writes results/<dataset>_<model>.json.
"""
import json
from pathlib import Path

import numpy as np
from sklearn.metrics import (
    accuracy_score,
    confusion_matrix,
    f1_score,
    matthews_corrcoef,
    precision_score,
    recall_score,
    roc_auc_score,
)

RESULTS = Path("results")


def evaluate(y_true, y_pred, y_prob, model_name, dataset,
             train_time_s=None, latency_ms=None, model_size_mb=None,
             extra=None, save=True, results_dir=RESULTS):
    """y_prob = predicted probability (or score) of the SPAM class."""
    y_true = np.asarray(y_true).astype(int)
    y_pred = np.asarray(y_pred).astype(int)
    tn, fp, fn, tp = confusion_matrix(y_true, y_pred, labels=[0, 1]).ravel()
    res = {
        "model": model_name,
        "dataset": dataset,
        "n_test": int(len(y_true)),
        "accuracy": float(accuracy_score(y_true, y_pred)),
        "precision": float(precision_score(y_true, y_pred, zero_division=0)),
        "recall": float(recall_score(y_true, y_pred, zero_division=0)),
        "f1": float(f1_score(y_true, y_pred, zero_division=0)),
        "roc_auc": float(roc_auc_score(y_true, y_prob)) if y_prob is not None and len(set(y_true)) > 1 else None,
        "mcc": float(matthews_corrcoef(y_true, y_pred)),
        "confusion": {"tn": int(tn), "fp": int(fp), "fn": int(fn), "tp": int(tp)},
        "train_time_s": train_time_s,
        "latency_ms_per_msg": latency_ms,
        "model_size_mb": model_size_mb,
    }
    if extra:
        res.update(extra)
    if save:
        Path(results_dir).mkdir(parents=True, exist_ok=True)
        with open(Path(results_dir) / f"{dataset}_{model_name}.json", "w") as f:
            json.dump(res, f, indent=2)
    return res
