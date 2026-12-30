CREATE DATABASE IF NOT EXISTS ai_revenue_engine;
USE ai_revenue_engine;

-- Query 1: Actionable CRM Retention List (High-Risk VIP Customers to Save First)
SELECT 
    customer_id,
    acquisition_channel,
    tenure_months,
    recency_days,
    support_tickets,
    RFM_score,
    churn_probability,
    predicted_12m_ltv
FROM scored_customers_crm
WHERE churn_risk_tier = 'High Risk'
  AND predicted_12m_ltv >= 500
ORDER BY predicted_12m_ltv DESC, churn_probability DESC
LIMIT 50;

-- Query 2: Create Master Executive View for BI Reporting
CREATE OR REPLACE VIEW vw_channel_unit_economics AS
SELECT 
    m.acquisition_channel,
    m.total_spend,
    m.attributed_acquisitions,
    m.blended_cac,
    m.marginal_cac,
    m.`actual_churn_rate_%` AS churn_rate_pct,
    m.avg_predicted_12m_ltv,
    m.ltv_to_blended_cac,
    m.total_net_12m_profit,
    s.Optimized_Weekly_Spend,
    s.Net_Profit_Delta AS projected_profit_lift
FROM revenue_engine_master m
JOIN budget_reallocation_sim s
  ON m.acquisition_channel = s.Channel;ai_revenue_engineai_revenue_engineai_revenue_engine