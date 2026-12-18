-- YouTube Trust & Safety: Abuse Pattern Detection & Enforcement Analytics
-- DIALECT: Google BigQuery Standard SQL
-- DATA: synthetic portfolio simulation only; not YouTube or Google data.

-- 1. Category volume, action rate and appeal overturn rate
SELECT
  c.content_category,
  COUNT(*) AS report_count,
  COUNTIF(v.review_outcome = 'Action taken') AS actions_taken,
  SAFE_DIVIDE(COUNTIF(v.review_outcome = 'Action taken'), COUNT(*)) AS action_rate,
  SAFE_DIVIDE(COUNTIF(v.appeal_outcome = 'Appeal overturned'),
              COUNTIF(v.review_outcome = 'Action taken')) AS appeal_overturn_rate
FROM `project.dataset.reports` r
JOIN `project.dataset.content` c USING (content_id)
JOIN `project.dataset.reviews` v USING (report_id)
GROUP BY c.content_category
ORDER BY report_count DESC;

-- 2. Potential repeat-abuse accounts for human investigation
-- A high score is a prioritisation signal, not proof of a violation.
WITH account_patterns AS (
  SELECT
    c.creator_account_id AS account_id,
    COUNT(DISTINCT r.report_id) AS reports_received,
    COUNT(DISTINCT r.content_id) AS content_reported,
    COUNTIF(v.review_outcome = 'Action taken') AS actions_taken,
    COUNTIF(v.appeal_outcome = 'Appeal overturned') AS overturned_actions,
    AVG(c.automated_signal_score) AS avg_content_signal
  FROM `project.dataset.reports` r
  JOIN `project.dataset.content` c USING (content_id)
  JOIN `project.dataset.reviews` v USING (report_id)
  GROUP BY account_id
)
SELECT *,
  SAFE_DIVIDE(actions_taken, reports_received) AS action_rate,
  SAFE_DIVIDE(overturned_actions, actions_taken) AS overturn_rate
FROM account_patterns
WHERE reports_received >= 5
ORDER BY reports_received DESC, avg_content_signal DESC
LIMIT 100;

-- 3. Daily report trend and 7-day moving average
WITH daily AS (
  SELECT report_date, COUNT(*) AS reports
  FROM `project.dataset.reports`
  GROUP BY report_date
)
SELECT
  report_date,
  reports,
  AVG(reports) OVER (
    ORDER BY report_date
    ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
  ) AS reports_7d_avg
FROM daily
ORDER BY report_date;

-- 4. Review quality diagnostic by method
SELECT
  review_method,
  COUNT(*) AS reviewed_cases,
  AVG(review_confidence) AS avg_confidence,
  AVG(review_time_hours) AS avg_review_time_hours,
  SAFE_DIVIDE(COUNTIF(appeal_outcome = 'Appeal overturned'),
              COUNTIF(review_outcome = 'Action taken')) AS action_overturn_rate
FROM `project.dataset.reviews`
GROUP BY review_method;

-- 5. Queue prioritisation (illustrative heuristic)
-- Use for triage support only; human review and policy context are required.
WITH signals AS (
  SELECT
    c.content_id,
    c.creator_account_id,
    c.content_category,
    COUNT(r.report_id) AS report_count,
    AVG(c.automated_signal_score) AS content_signal,
    MAX(a.prior_enforcement_actions) AS prior_actions,
    MAX(a.synthetic_risk_score) AS account_signal
  FROM `project.dataset.content` c
  LEFT JOIN `project.dataset.reports` r USING (content_id)
  LEFT JOIN `project.dataset.accounts` a ON a.account_id = c.creator_account_id
  GROUP BY c.content_id, c.creator_account_id, c.content_category
)
SELECT *,
  (LEAST(report_count,20) * 0.03
   + content_signal * 0.40
   + LEAST(prior_actions,5) * 0.04
   + account_signal * 0.25) AS triage_priority_score
FROM signals
WHERE report_count > 0
ORDER BY triage_priority_score DESC
LIMIT 200;
