let
  Source = Csv.Document(File.Contents("C:\Path\To\trust_safety_fact.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
  Promoted = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
  Typed = Table.TransformColumnTypes(Promoted,{{"report_date",type date},{"upload_age_days",Int64.Type},{"automated_signal_score",type number},{"review_confidence",type number},{"review_time_hours",Int64.Type},{"account_age_days",Int64.Type},{"prior_enforcement_actions",Int64.Type},{"prior_report_count",Int64.Type},{"synthetic_risk_score",type number}})
in Typed
