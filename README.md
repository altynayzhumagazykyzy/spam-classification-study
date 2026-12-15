# Transformer vs Traditional ML for SMS and Email Spam Classification

A controlled, reproducible comparison of fine-tuned transformers (DistilBERT, BERT, RoBERTa) and TF-IDF classical models (Naive Bayes, Logistic Regression, Linear SVM, Random Forest) on the same SMS and email spam data, splits and metrics.

**Team:** Nazly Beisenbek (Team Lead / Data, Classical ML & Evaluation) · Altynay Zhumagazykyzy (Transformers, Repo & Demo)
**Track:** B: Engineering Governance & Zero-Defect Challenge
**Task board:** [Spam Study Board](https://github.com/users/altynayzhumagazykyzy/projects/1)

## Project documents
- [Project Charter](docs/CHARTER.md): problem, stakeholders, objectives, scope, success criteria
- [Agreed MVP](docs/MVP.md): priorities and Definition of Done
- [Prior-Work Snapshot](docs/PRIOR_WORK.md): baseline commit and starting state

## Datasets
- [UCI SMS Spam Collection](https://archive.ics.uci.edu/dataset/228/sms+spam+collection): 5,574 English SMS, ham/spam
- Enron-Spam, preprocessed version (Metsis et al., CEAS 2006): emails, ham/spam
- SpamAssassin public corpus: optional (MVP-7)

Data is downloaded by script into `data/` and is never committed.

## Setup
```bash
git clone https://github.com/altynayzhumagazykyzy/spam-classification-study.git
cd spam-classification-study
python3.11 -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

## Pipeline
| Step | Command | Output |
|---|---|---|
| Download data | `python -m src.data.download` | `data/raw/` |
| EDA | `python -m src.data.eda` | `reports/eda_summary.md`, figures |
| Clean, dedup, split 70/15/15 (seed 42) | `python -m src.data.prepare` | `data/processed/<dataset>/{train,val,test}.csv` |
| Classical baselines | `python -m src.classical.train` | `results/<dataset>_<model>.json` |
| Transformers | `python -m src.transformers.train --model distilbert-base-uncased` | `results/<dataset>_<model>.json` |
| Results table and figures | `python -m src.evaluation.report` | `reports/results.md`, `reports/figures/` |
| Tests | `python -m pytest -q tests` | |

Steps are added through pull requests as the backlog progresses; see the board for status.

## Metrics
Spam-class precision, recall and F1, ROC-AUC, MCC, training time, inference latency per message and model size, all computed by one shared module (`src/evaluation/metrics.py`).

## Workflow
- `main` is protected: every change goes through a pull request approved by the other team member; no direct pushes.
- One issue per task; branch, commit and PR title carry the issue number; `Closes #N` moves the card to Done.
- Helper scripts: `scripts/task.sh` (macOS) and `scripts/task.ps1` (Windows) with `start`, `pr`, `review`, `approve`.

## Repository layout
```
configs/        experiment configs
data/           raw and processed data (git-ignored)
docs/           CHARTER.md, MVP.md, PRIOR_WORK.md
notebooks/      exploration
src/data/       download, loading, EDA, preprocessing
src/classical/  TF-IDF + scikit-learn models
src/transformers/ fine-tuning scripts
src/evaluation/ shared metrics and report
results/        metrics JSON per run
reports/        tables and figures
app/            demo
tests/          unit tests
scripts/        workflow helpers
```
