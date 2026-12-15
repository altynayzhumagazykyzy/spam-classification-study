# Project Charter

**Project:** A Comparative Study of Transformer-Based Models and Traditional Machine Learning Algorithms for SMS and Email Spam Classification
**Team:** Nazly Beisenbek (Team Lead / Data, Classical ML & Evaluation), Altynay Zhumagazykyzy (Transformers, Repo & Demo)
**Competition track:** Track B: Engineering Governance & Zero-Defect Challenge
**Iteration length:** 2 weeks

## Problem statement

Spam filters for SMS and email are still mostly built on classical models such as Naive Bayes and SVM. Transformers like BERT promise higher accuracy, but they cost far more to train and run. Published comparisons often use different datasets, splits and metrics, so it is unclear whether the accuracy gain justifies the extra compute for short SMS texts and for longer emails. This project gives one controlled, reproducible comparison on the same data, splits and metrics.

## Stakeholders

| Stakeholder | Role / interest | Influence | Engagement strategy |
|---|---|---|---|
| Instructor / Product Owner | Evaluates CLO1/CLO3 alignment, MVP quality, sprint progress | High | Weekly demos and artifact reviews |
| Team members (2 ML engineers, each also reviewer and QA for the other) | Build the pipeline, run experiments, write the report | High | Daily syncs; shared repository and board |
| Target end users (email/SMS service developers, security analysts) | Need a clear answer on which model to deploy under latency and cost limits | Medium | Review of results tables and the demo app |
| Academic community / peer reviewers | Need reproducible results and honest limitations | Low | Public repo, fixed seeds, README with run instructions |

## Objectives

- **Academic objective:** Show practical skills in project initiation, MVP scoping, workspace setup and team coordination (CLO1, CLO3).
- **Research objective:** Measure how much transformers beat classical ML on spam detection, and at what cost, on SMS and on email.
- **Product objective:** Deliver a reproducible pipeline (data -> preprocessing -> training -> evaluation) and a simple demo that classifies a pasted message.

## Scope

### In scope
- Datasets: UCI SMS Spam Collection (SMS); Enron-Spam and/or SpamAssassin public corpus (email).
- Preprocessing: cleaning, deduplication, stratified train/validation/test split (70/15/15) with a fixed seed.
- Classical models on TF-IDF features: Multinomial Naive Bayes, Logistic Regression, Linear SVM, Random Forest.
- Transformer models, fine-tuned: DistilBERT, BERT-base, RoBERTa-base.
- Metrics: precision, recall and F1 for the spam class, ROC-AUC, MCC, training time, inference latency per message, model size.
- Results tables, confusion matrices, error analysis, final report and a Streamlit demo.
- Repository with README.md, CHARTER.md, MVP.md, PRIOR_WORK.md and a configured task board.

### Out of scope
- Training transformers from scratch or large LLMs (GPT-class) as classifiers.
- Multilingual or non-English spam (Russian, Kazakh).
- Image spam, attachments, URL/header analysis, phishing link detection.
- Production deployment, a mail-server plugin, or a mobile app.
- Adversarial attacks and robustness testing.

## Success criteria

1. **Charter and MVP approval:** accepted by the team and the instructor with no open scope issues.
2. **Workspace readiness:** repository and board configured; every member has at least one merged PR or closed ticket.
3. **Complete experiment matrix:** all 7 models trained and evaluated on the SMS dataset and at least one email dataset, with results in one table.
4. **Reproducibility:** each result reruns from one command with fixed seeds; transformer F1 varies by at most 0.01 across 3 seeds.
5. **Quality baseline:** the best model reaches spam-class F1 >= 0.95 on SMS and on email.
6. **Fair comparison:** a McNemar significance test between the best classical and the best transformer model on each dataset.
7. **Baseline traceability:** PRIOR_WORK.md holds links, the baseline commit hash and the date.
