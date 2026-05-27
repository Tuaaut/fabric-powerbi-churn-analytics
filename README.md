# Customer Churn Intelligence Platform

End-to-end analytics portfolio project using Microsoft Fabric, Power BI, SQL, Python, and DAX.

## Project Docs

- [Original project plan](fabric_powerbi_churn_project_plan.md)
- [Current progress log](project_progress_log.md)
- [Power BI DAX measures](dax/measures.md)
- [GitHub ready checklist](docs/github_ready_checklist.md)
- [Business story presentation](docs/presentation/customer-churn-intelligence-business-story.pptx)

## Goal

Build a Fabric Lakehouse workflow that ingests public telecom churn data, cleans and enriches it through Bronze, Silver, and Gold layers, then powers a Power BI dashboard focused on churn drivers and revenue at risk.

## Dataset

- Source: IBM Telco Customer Churn dataset
- Original listing: https://www.kaggle.com/datasets/blastchar/telco-customer-churn
- Local file: `data/sample/telco_customer_churn.csv`
- Rows: 7,043 customers
- Columns: 21

## Local Structure

```text
data/
  sample/
    telco_customer_churn.csv
notebooks/
  01_bronze_silver_gold_churn.ipynb
sql/
  01_create_gold_model.sql
  02_validation_queries.sql
dax/
  measures.md
docs/
web/
powerbi/
  Customer Churn Intelligence Dashboard.pbix
  Customer Churn Intelligence Dashboard/
    Customer Churn Intelligence Dashboard.pbip
    Customer Churn Intelligence Dashboard.Report/
```

## Fabric Assets To Create

- Workspace: `fabric-churn-analytics`
- Lakehouse: `churn_lakehouse`
- Notebook: `01_bronze_silver_gold_churn`
- Tables:
  - `bronze_telco_churn`
  - `silver_customer_churn`
  - `gold_fact_customer`
  - `gold_dim_customer`
  - `gold_dim_service`
  - `gold_dim_contract`
  - `gold_dim_payment`

## Current Power BI Workflow

Fabric ingestion and Gold modeling have been completed. The report is now being developed through Power BI Desktop as a `.pbip` project connected live to the Fabric semantic model.

```text
powerbi/Customer Churn Intelligence Dashboard/Customer Churn Intelligence Dashboard.pbip
```

The `.pbip` uses PBIR report JSON files, so layout and theme tweaks can be inspected and edited in code, then reopened in Power BI Desktop for visual validation.

Published report:

```text
https://app.fabric.microsoft.com/groups/2091f799-24d0-4989-8d2e-b4ec90ec09df/reports/2a752fb3-9e93-4668-8ed2-74b5cd5a3320/7a78b56deacdb399ffd8?experience=power-bi
```

Public embed status:

```text
Publish to web admin setting is enabled, but this Fabric semantic-model/live-connected report is not eligible for Publish to web.
For a no-auth public interactive link, build a separate Import-mode public demo report from the public sample CSV.
```

## Dashboard Screenshots

Screenshots were captured from Power BI full-screen view mode.

Business story deck:

```text
docs/presentation/customer-churn-intelligence-business-story.pptx
```

### Executive Overview

![Executive Overview](docs/screenshots/01_executive_overview.png)

### Churn Drivers

![Churn Drivers](docs/screenshots/02_churn_drivers.png)

### Customer Segments

![Customer Segments](docs/screenshots/03_customer_segments.png)

### Data Pipeline / Model Quality

![Data Pipeline / Model Quality](docs/screenshots/04_data_pipeline_model_quality.png)

## Codex + Fabric Working Standard

For Fabric browser work, use the Codex in-app browser when possible.

Recommended workflow:

```text
1. User signs in manually to Fabric in the Codex in-app browser.
2. Codex navigates Fabric, verifies pages, inspects model/report state, and takes screenshots.
3. Sensitive actions stay user-confirmed: credentials, MFA, permissions, deletes, publishing, and final approvals.
4. Semantic-model formatting should be done in Fabric when available.
5. Report layout/design edits can be done through PBIP/PBIR code, then validated in Power BI Desktop or Fabric.
```

Why this helps:

```text
The in-app browser is shared with Codex automation, so Codex can inspect and click inside the same signed-in session.
Edge/Chrome sessions are separate, so Codex usually cannot reuse those cookies or control them as deeply.
APIs, CLI tools, XMLA, and project-file edits are also useful, but support varies by app, tenant permission, API coverage, and item type.
```
