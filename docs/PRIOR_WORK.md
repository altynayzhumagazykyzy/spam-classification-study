# Prior-Work Snapshot

- **Snapshot date:** 2026-12-15
- **Repository baseline:** https://github.com/altynayzhumagazykyzy/spam-classification-study (branch main, baseline commit `c55ddb3`: repository structure, PR template, requirements).

## Datasets identified
- UCI SMS Spam Collection: English SMS, ham/spam labels (exact counts: see EDA, issue #4).
- Enron-Spam (preprocessed version): emails, ham/spam labels (exact counts: see EDA, issue #4).
- SpamAssassin public corpus: optional, MVP-7.

## Work completed before the sprint
- Project charter and MVP drafted (docs/CHARTER.md, docs/MVP.md, issue #1).
- Repository, branch protection and task board configured (issue #2).
- Tech stack chosen: Python 3.11, scikit-learn, pandas, Hugging Face Transformers, PyTorch, Google Colab GPU.

## Not started yet
- Preprocessing code, model training, evaluation, demo.

## Initial risks
- Limited free GPU time for BERT/RoBERTa on the email corpus. Mitigation: DistilBERT first, max length 256, subsample if needed.
- Class imbalance in SMS data inflates accuracy. Mitigation: spam-class F1 and MCC, stratified splits.
- Duplicate messages leaking across splits. Mitigation: deduplicate before splitting.
- Team availability during exams. Mitigation: WIP limits, each member is backup for the other.
