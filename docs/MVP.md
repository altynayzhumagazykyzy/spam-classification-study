# Agreed MVP

The MVP is a working comparison on SMS plus one email dataset, with reproducible code and a results table. Everything that adds breadth but not a new answer is deferred.

| ID | Feature / MVP element | Priority | Definition of Done |
|---|---|---|---|
| MVP-1 | Data loading and preprocessing for SMS Spam Collection and one email corpus (Enron-Spam) | Must Have | Script outputs cleaned, deduplicated train/val/test CSVs with a fixed seed; class balance logged |
| MVP-2 | Classical baselines: TF-IDF + NB, LR, Linear SVM, Random Forest | Must Have | All 4 models train from one command; metrics saved to results/*.json |
| MVP-3 | Transformer fine-tuning: DistilBERT and BERT-base | Must Have | Both models fine-tune on GPU (Colab) and save metrics in the same format as MVP-2 |
| MVP-4 | Unified evaluation module | Must Have | Precision, recall, F1, ROC-AUC, MCC, train time and latency computed identically for all models |
| MVP-5 | Results table and confusion matrices | Must Have | One table compares all models per dataset; figures saved to reports/figures |
| MVP-6 | Repository docs (README.md, CHARTER.md, MVP.md, PRIOR_WORK.md) | Must Have | Files current and linked to board tickets |
| MVP-7 | RoBERTa-base, SpamAssassin as a second email set, McNemar test | Should Have | Added if MVP-1 to MVP-5 are Done by the end of week 1 |
| MVP-8 | Streamlit demo for one message | Could Have | Pasted text returns a label and probability from the best classical and best transformer model |
| MVP-9 | Cross-dataset tests, LLM zero-shot, multilingual data, explainability (SHAP/LIME) | Won't Have (v1) | Deferred to v2 to keep the study focused and on time |

**Why items were deferred:** each Won't Have item needs new data, much more GPU time, or a separate method. None changes the core question of transformer versus classical accuracy and cost on the same splits.
