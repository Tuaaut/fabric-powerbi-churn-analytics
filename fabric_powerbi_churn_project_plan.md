# Customer Churn Intelligence Platform

Portfolio project plan for building an end-to-end analytics showcase with Microsoft Fabric, Power BI, SQL, Python, DAX, and a public web portfolio page.

## Project Docs

- [README](README.md)
- [Current progress log](project_progress_log.md)
- [Power BI DAX measures](dax/measures.md)

## Project Goal

Build a credible interview-ready analytics project that demonstrates:

- Microsoft Fabric Lakehouse workflow
- Data ingestion into OneLake / Lakehouse Files
- Bronze, Silver, and Gold data modeling
- Python and SQL transformations
- Power BI semantic modeling
- DAX measures
- Interactive Power BI dashboard
- Portfolio-ready documentation, screenshots, and optional web showcase

The target story:

> I built an end-to-end analytics workflow in Microsoft Fabric and Power BI. The project ingests raw customer churn data, transforms it into curated Lakehouse tables, models it as a star schema, defines business DAX measures, and presents churn and revenue-risk insights in an executive Power BI dashboard.

## Data Source

Use the public IBM Telco Customer Churn dataset.

Dataset:

- Name: Telco Customer Churn
- Source: Kaggle
- URL: https://www.kaggle.com/datasets/blastchar/telco-customer-churn
- Approximate size: 7,043 customer records
- Format: CSV
- Domain: telecom customer churn

Main fields include:

- Customer demographics
- Tenure
- Phone and internet services
- Contract type
- Payment method
- Monthly charges
- Total charges
- Churn flag

This is safe for a public portfolio because it is public sample data.

## Final Deliverables

### 1. Power BI Report

The Power BI report is the main showcase artifact.

Current workflow:

- Build and publish the first report version in Fabric / Power BI Service.
- Download the report as a thin `.pbix` with a live connection to the Fabric semantic model.
- Open it in Power BI Desktop.
- Save as a Power BI project `.pbip`.
- Use the generated PBIR JSON files for code-assisted layout, title, and theme edits.
- Reopen the `.pbip` in Power BI Desktop for visual validation.
- Use the Codex in-app browser for Fabric-side verification and semantic-model edits after the user signs in.

Recommended pages:

- Executive Overview
- Churn Drivers
- Customer Segments
- Data Pipeline / Model Quality

### Codex-Assisted Fabric Workflow

The preferred collaboration pattern is:

- User signs in to Fabric inside the Codex in-app browser.
- Codex uses that shared browser session for navigation, report QA, model inspection, screenshots, and non-sensitive UI updates.
- User keeps control over sensitive or high-impact actions such as credentials, MFA, deletes, permission changes, publishing confirmation, and paid/irreversible steps.
- Fabric semantic-model settings are preferred for reusable formatting, field names, model metadata, and future-chart defaults.
- PBIP/PBIR code edits are preferred for repeatable report layout, theme, visual positioning, and design polish.

This is usually smoother than trying to work through an already-open Edge or Chrome tab because those browser sessions are separate from Codex and may not expose the same automation access. Other routes can also be useful, including REST APIs, CLI tools, XMLA, TMDL, Tabular Editor, and direct project-file edits, but each depends on product support, tenant permissions, authentication, and whether the app exposes the needed operation safely.

### 2. Microsoft Fabric Workspace

Fabric assets to create:

- Workspace: `fabric-churn-analytics`
- Lakehouse: `churn_lakehouse`
- Notebook: `01_bronze_silver_gold_churn`
- Optional pipeline or Dataflow Gen2 later
- Power BI semantic model
- Power BI report

### 3. GitHub Repository

Suggested repo name:

```text
fabric-powerbi-churn-analytics
```

Suggested structure:

```text
fabric-powerbi-churn-analytics/
  README.md
  data/
    sample/
  notebooks/
    01_bronze_silver_gold_churn.ipynb
  sql/
    01_create_gold_model.sql
    02_validation_queries.sql
  dax/
    measures.md
  powerbi/
    Customer Churn Intelligence Dashboard.pbix
    Customer Churn Intelligence Dashboard/
      Customer Churn Intelligence Dashboard.pbip
      Customer Churn Intelligence Dashboard.Report/
  docs/
    architecture.png
    screenshots/
  web/
    portfolio-page/
```

### 4. Portfolio Web Page

The web page is the showroom for the project.

It should include:

- Project title and business problem
- Architecture diagram
- Key screenshots from Fabric and Power BI
- Dashboard embed or demo video
- Data model summary
- DAX examples
- Business insights
- GitHub link

If Power BI Publish to web is available, embed the interactive report. If not, use screenshots and a short demo video.

## Build Plan

## Phase 1: Project Setup

Create a dedicated local folder:

```text
fabric-powerbi-churn-analytics/
```

Inside it, create:

```text
data/
notebooks/
sql/
dax/
docs/
web/
```

Download the Kaggle CSV and place it under:

```text
data/sample/telco_customer_churn.csv
```

## Phase 2: Fabric Workspace and Lakehouse

In Microsoft Fabric:

1. Create a workspace named `fabric-churn-analytics`.
2. Create a Lakehouse named `churn_lakehouse`.
3. Upload the raw CSV into the Lakehouse Files area.

Initial path:

```text
Files/bronze/telco_customer_churn.csv
```

For the first version, manual upload is fine. After the project works, we can improve ingestion using OneLake File Explorer, Dataflow Gen2, a pipeline, or an API script.

## Phase 3: Bronze Layer

Create a Fabric notebook:

```text
01_bronze_silver_gold_churn
```

Bronze goal:

- Read raw CSV from Lakehouse Files
- Preserve source-like data
- Add ingestion timestamp
- Write a Bronze Delta table

Target table:

```text
bronze_telco_churn
```

## Phase 4: Silver Layer

Silver goal:

- Clean column names
- Convert `TotalCharges` to numeric
- Normalize Yes/No fields
- Handle blanks and invalid values
- Create tenure bands
- Create charge bands
- Standardize churn flag

Target table:

```text
silver_customer_churn
```

Example derived fields:

```text
tenure_band
monthly_charge_band
is_churned
is_senior_citizen
has_internet_service
has_phone_service
```

## Phase 5: Gold Layer

Gold goal:

- Build analytics-friendly tables
- Make the model look like a real BI project
- Create a star-schema style structure

Target tables:

```text
gold_fact_customer
gold_dim_customer
gold_dim_service
gold_dim_contract
gold_dim_payment
```

Optional later:

```text
gold_dim_date
gold_fact_customer_month
```

## Phase 6: SQL Validation

Create SQL validation queries to prove the data is trustworthy.

Examples:

```sql
-- Total customers
SELECT COUNT(*) AS total_customers
FROM gold_fact_customer;

-- Churn distribution
SELECT is_churned, COUNT(*) AS customers
FROM gold_fact_customer
GROUP BY is_churned;

-- Revenue by contract type
SELECT contract_type, SUM(monthly_charges) AS monthly_revenue
FROM gold_fact_customer
GROUP BY contract_type;
```

Save validation queries under:

```text
sql/02_validation_queries.sql
```

## Phase 7: Semantic Model

Create a Power BI semantic model from the Gold tables.

Modeling goals:

- Define relationships between fact and dimension tables
- Hide unnecessary technical columns
- Format currency and percentage fields
- Set useful display names
- Organize measures into a measure table if possible

Suggested relationship pattern:

```text
gold_fact_customer
  -> gold_dim_customer
  -> gold_dim_service
  -> gold_dim_contract
  -> gold_dim_payment
```

## Phase 8: DAX Measures

Create a DAX measures file:

```text
dax/measures.md
```

Core measures:

```DAX
Total Customers =
COUNTROWS('gold_fact_customer')

Churned Customers =
CALCULATE(
    [Total Customers],
    'gold_fact_customer'[is_churned] = TRUE()
)

Churn Rate =
DIVIDE(
    [Churned Customers],
    [Total Customers]
)

Monthly Revenue =
SUM('gold_fact_customer'[monthly_charges])

Revenue At Risk =
CALCULATE(
    SUM('gold_fact_customer'[monthly_charges]),
    'gold_fact_customer'[is_churned] = TRUE()
)

Average Tenure =
AVERAGE('gold_fact_customer'[tenure])

Average Monthly Charge =
AVERAGE('gold_fact_customer'[monthly_charges])
```

Additional measures to add later:

```text
ARPU
Retention Rate
Churn Rate by Contract
High-Risk Customer Count
Revenue At Risk %
Average Tenure of Churned Customers
```

## Phase 9: Power BI Report Pages

### Page 1: Executive Overview

Purpose:

Show the business summary quickly.

Visuals:

- Total Customers
- Churn Rate
- Churned Customers
- Monthly Revenue
- Revenue At Risk
- Churn by Contract Type
- Churn by Tenure Band

### Page 2: Churn Drivers

Purpose:

Explain why churn happens.

Visuals:

- Churn rate by contract type
- Churn rate by internet service
- Churn rate by payment method
- Churn rate by tenure band
- Monthly charges distribution

### Page 3: Customer Segments

Purpose:

Show segments that need action.

Visuals:

- High monthly charge customers
- Month-to-month customers
- Senior citizen churn
- Customers with support-sensitive service patterns
- Segment-level revenue at risk

### Page 4: Data Pipeline / Model Quality

Purpose:

Show engineering credibility.

Visuals/content:

- Row count checks
- Last refresh date
- Bronze/Silver/Gold architecture screenshot
- Semantic model screenshot
- Data validation summary
- Key DAX measure examples

## Phase 10: Portfolio Web Page

Build a public project page after the Power BI report is ready.

Suggested sections:

```text
Hero:
Customer Churn Intelligence Platform
Microsoft Fabric + Power BI + SQL + Python

Business Problem:
Which customers are likely to churn, why, and what revenue is at risk?

Architecture:
Raw CSV -> Fabric Lakehouse -> Bronze/Silver/Gold -> Semantic Model -> Power BI

Dashboard:
Embedded Power BI report, demo video, or screenshots

Data Model:
Star schema summary and table relationships

DAX:
Key measures and business definitions

Insights:
Top churn drivers and recommended business actions

Engineering Notes:
Pipeline, validation, refresh, and future improvements

Links:
GitHub repo, Power BI report, demo video
```

## Cost-Safe Approach

Do not create paid Fabric capacity unless specifically needed.

Recommended:

- Use Fabric trial or free-compatible features where possible
- Avoid F2 capacity unless testing Copilot inside Fabric
- If F2 is ever used, run it briefly and pause/delete immediately after testing

For this project, built-in Fabric Copilot is not required. DAX can be created with Codex/ChatGPT and pasted into Power BI/Fabric.

## Later Enhancements

Add these only after the core version works:

- OneLake File Explorer ingestion
- Dataflow Gen2 ingestion
- Fabric pipeline orchestration
- API/script upload from local files to OneLake
- Data quality checks
- Refresh monitoring
- GitHub Actions for documentation or validation
- More realistic synthetic support ticket data
- Customer risk scoring with Python
- Cloud Run portfolio wrapper
- Embedded Power BI report on the public portfolio page

## Interview Talking Points

Use this story:

> I come from a GCP, SQL, and Python background, so I built this project to transfer those skills into the Microsoft analytics ecosystem. I used Microsoft Fabric as the lakehouse platform, transformed raw churn data through Bronze, Silver, and Gold layers, created a semantic model, wrote DAX measures, and built an executive Power BI report to identify churn drivers and revenue at risk.

Key skills demonstrated:

- Data engineering in Fabric
- Lakehouse organization
- Python data cleaning
- SQL transformation and validation
- Star-schema modeling
- Power BI semantic modeling
- DAX
- Dashboard storytelling
- Portfolio documentation

## Immediate Next Steps

1. Create the local project folder.
2. Download the Kaggle Telco Customer Churn CSV.
3. Save it as `data/sample/telco_customer_churn.csv`.
4. Create Fabric workspace `fabric-churn-analytics`.
5. Create Lakehouse `churn_lakehouse`.
6. Upload the CSV to `Files/bronze/`.
7. Start notebook `01_bronze_silver_gold_churn`.
