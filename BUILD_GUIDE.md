# Build the editable .pbix (about 20 minutes)

1. Power BI Desktop > Home > Themes > Browse for themes > `TrustSafety_Theme.json`.
2. Get Data > Text/CSV > `trust_safety_fact.csv` (or paste `PowerQuery_Load.m` for typed columns). Name the table `trust_safety_fact`.
3. Modeling > New measure: paste each measure from `Measures_Original.dax` (skip the "Content Signal Band" stub; make it a calculated column as noted).
4. Add a Date table: `Calendar = CALENDAR(MIN(trust_safety_fact[report_date]), MAX(trust_safety_fact[report_date]))`, relate Calendar[Date] to report_date.
5. Pages, matching the preview file:
   - **Executive**: 5 Cards (Total Reports, Actions Taken, Action Rate, Escalated Cases, Appeal Overturn Rate); bar chart (content_category x Total Reports); line chart (Date x Total Reports + Daily Reports 7D Avg); donut/bar (report_channel).
   - **Patterns**: bar (content_id, Top N = 8 by Total Reports); bar (report_reason, Top 8); column (Signal Band); table (creator_account_id, Total Reports, max prior_enforcement_actions, average automated_signal_score, Action Rate, Appeal Overturn Rate; filter Total Reports >= 5).
   - **Enforcement**: bars of Action Rate and Appeal Overturn Rate by content_category; review_method x Average Review Time; confidence histogram. Add a text box with the overturn-proxy caveat.
   - **Operations**: line (daily + 7-day avg); column (Escalated Cases by week); bar (content_language); review time histogram.
6. Add slicers on every page: content_category, report_channel, content_language, review_method, report_date.
7. Save as `TrustSafety_Dashboard.pbix`. Everything is then editable.

## Faster route (advanced): TMDL script
In Power BI Desktop enable Options > Preview features > TMDL view. Open TMDL view, paste `Model_TMDL_Script.tmdl`, set the CSV path inside it, click Apply, then Refresh. This creates the table, all measures (including 30-day change, anomaly flag, triage score), a Calendar table and the relationship. Best-effort script: if Desktop reports an error on a line, fix that line or use steps 1-3 above. Then build visuals as in step 5.
