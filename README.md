# YouTube Trust & Safety — Abuse Pattern Detection & Enforcement Analytics

## Portfolio disclosure
This is an independently created learning project using fully synthetic data. It is not affiliated with YouTube or Google, does not use internal platform data, and does not represent real moderation decisions or policy labels.

## Business question
How can an analyst use reporting, account-history and review-outcome data to identify patterns that deserve further human investigation, monitor enforcement consistency, and communicate operational trends?

## Dataset
- `accounts.csv`: synthetic account-level attributes and history signals
- `content.csv`: synthetic content metadata and signal scores
- `reports.csv`: synthetic user reports and report reasons
- `reviews.csv`: synthetic review outcomes, confidence, timing and appeal results
- `trust_safety_fact.csv`: denormalised table for Power BI

There are 6,000 report/review records. IDs and labels are generated for this exercise only.

## How to use
1. Import `trust_safety_fact.csv` into Power BI Desktop.
2. Create the DAX measures from `power_bi_dax_measures.txt`.
3. Build the report pages described below.
4. Load the four dimension/fact CSVs into BigQuery (or another SQL engine) and adapt the table names in `analysis_queries_bigquery.sql`.
5. Review the findings with the limitations below in mind.

## Suggested Power BI report pages
### 1. Executive overview
Cards: Total Reports, Actions Taken, Action Rate, Escalated Cases, Appeal Overturn Rate.
Charts: reports by category; daily reports trend; report channel split.

### 2. Pattern investigation
Charts: top reported content IDs; repeat-report accounts; report reason by category; content signal score distribution.
Table: account ID, reports received, prior actions, average signal score, action rate, appeal overturn rate.

### 3. Enforcement quality
Charts: action rate by category; appeal overturn rate by category; review method vs average review time; review confidence distribution.
Add a clear note that appeal overturn is only a diagnostic proxy and does not by itself prove reviewer error.

### 4. Operational monitoring
Charts: daily report volume and 7-day average; language distribution; review time distribution; escalated cases over time.

## Interpretation checklist
- Separate volume from prevalence: report counts are not the same as violation rates.
- Treat reports as allegations, not confirmed violations.
- Treat synthetic signal scores as illustrative features, not validated model outputs.
- Use appeal overturns as a quality-review trigger, not automatic proof of error.
- Avoid demographic or protected-class inference.
- Require human review, policy context, and documented evidence before enforcement.
- Check for duplicate, coordinated or malicious reporting before treating volume as risk.

## Interview-ready explanation
"I built a synthetic Trust & Safety analytics case study to practise how an analyst could investigate report patterns and enforcement outcomes. I modelled reports, content, accounts and reviews; used SQL to examine category trends, repeat-report patterns, daily volume and appeal outcomes; and designed Power BI measures for operational monitoring. I was careful to distinguish user reports from confirmed violations and to treat prioritisation signals as prompts for human review rather than automated decisions."

## What this project does NOT prove
It does not prove professional YouTube moderation experience, production anti-abuse detection, a deployed machine-learning model, LLM-agent development, or access to Google systems. Present it as a portfolio simulation and be prepared to explain your assumptions and limitations.
