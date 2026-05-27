-- Gold model reference script for Microsoft Fabric SQL endpoint.
-- The notebook creates these tables with Spark. Use this file as documentation
-- for the intended analytics model and as a guide for SQL exploration.

-- Fact table grain: one row per customer.
SELECT
    customer_id,
    tenure,
    monthly_charges,
    total_charges,
    is_churned,
    tenure_band,
    monthly_charge_band
FROM gold_fact_customer;

-- Customer dimension.
SELECT
    customer_id,
    gender,
    is_senior_citizen,
    has_partner,
    has_dependents
FROM gold_dim_customer;

-- Service dimension.
SELECT
    customer_id,
    has_phone_service,
    multiple_lines,
    has_internet_service,
    internet_service,
    online_security,
    online_backup,
    device_protection,
    tech_support,
    streaming_tv,
    streaming_movies
FROM gold_dim_service;

-- Contract dimension.
SELECT
    customer_id,
    contract_type,
    has_paperless_billing
FROM gold_dim_contract;

-- Payment dimension.
SELECT
    customer_id,
    payment_method
FROM gold_dim_payment;

