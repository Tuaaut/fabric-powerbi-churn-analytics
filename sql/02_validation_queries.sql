-- Row count check.
SELECT COUNT(*) AS total_customers
FROM gold_fact_customer;

-- Churn distribution.
SELECT
    is_churned,
    COUNT(*) AS customers
FROM gold_fact_customer
GROUP BY is_churned
ORDER BY is_churned;

-- Revenue at risk.
SELECT
    is_churned,
    COUNT(*) AS customers,
    SUM(monthly_charges) AS monthly_revenue
FROM gold_fact_customer
GROUP BY is_churned
ORDER BY is_churned;

-- Churn by contract type.
SELECT
    c.contract_type,
    COUNT(*) AS customers,
    SUM(CASE WHEN f.is_churned = TRUE THEN 1 ELSE 0 END) AS churned_customers,
    CAST(SUM(CASE WHEN f.is_churned = TRUE THEN 1 ELSE 0 END) AS FLOAT) / COUNT(*) AS churn_rate
FROM gold_fact_customer AS f
JOIN gold_dim_contract AS c
    ON f.customer_id = c.customer_id
GROUP BY c.contract_type
ORDER BY churn_rate DESC;

-- Churn by tenure band.
SELECT
    tenure_band,
    COUNT(*) AS customers,
    SUM(CASE WHEN is_churned = TRUE THEN 1 ELSE 0 END) AS churned_customers,
    CAST(SUM(CASE WHEN is_churned = TRUE THEN 1 ELSE 0 END) AS FLOAT) / COUNT(*) AS churn_rate
FROM gold_fact_customer
GROUP BY tenure_band
ORDER BY
    CASE tenure_band
        WHEN '0-12 months' THEN 1
        WHEN '13-24 months' THEN 2
        WHEN '25-48 months' THEN 3
        WHEN '49+ months' THEN 4
        ELSE 5
    END;

-- Null and quality checks.
SELECT
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN monthly_charges IS NULL THEN 1 ELSE 0 END) AS missing_monthly_charges,
    SUM(CASE WHEN total_charges IS NULL THEN 1 ELSE 0 END) AS missing_total_charges
FROM gold_fact_customer;

