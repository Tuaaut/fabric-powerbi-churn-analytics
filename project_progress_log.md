# Customer Churn Intelligence Platform - Progress Log

Last updated: 2026-05-27

This file records the exact project state so work can resume in a new Codex/chat session without needing the full conversation history.

## Project Docs

- [README](README.md)
- [Original project plan](fabric_powerbi_churn_project_plan.md)
- [Power BI DAX measures](dax/measures.md)

## Project Location

Local project folder:

```text
E:\Azure-Fabric-PowerBI\Azure-Fabric-PowerBI
```

## Original Goal

Build an interview-ready analytics portfolio project using:

- Microsoft Fabric
- Fabric Lakehouse
- OneLake Files
- Bronze/Silver/Gold data modeling
- Fabric notebook with PySpark
- SQL validation
- Power BI semantic model
- DAX measures
- Power BI dashboard/report
- Later: documentation, screenshots, portfolio web page, and optional automation

Business story:

```text
Customer Churn Intelligence Platform
```

The report explains:

- How many customers churn
- Churn rate
- Monthly revenue
- Revenue at risk
- Which contract and tenure groups drive churn

## Local Files Created

The project started with one file:

```text
fabric_powerbi_churn_project_plan.md
```

The following local files/folders were created:

```text
README.md
project_progress_log.md
data/sample/telco_customer_churn.csv
notebooks/01_bronze_silver_gold_churn.ipynb
sql/01_create_gold_model.sql
sql/02_validation_queries.sql
dax/measures.md
docs/
web/
powerbi/Customer Churn Intelligence Dashboard.pbix
powerbi/Customer Churn Intelligence Dashboard/Customer Churn Intelligence Dashboard.pbip
powerbi/Customer Churn Intelligence Dashboard/Customer Churn Intelligence Dashboard.Report/
```

## Dataset

Main dataset:

```text
IBM Telco Customer Churn CSV
```

Local file:

```text
data/sample/telco_customer_churn.csv
```

Original Kaggle dataset:

```text
https://www.kaggle.com/datasets/blastchar/telco-customer-churn
```

Because Kaggle credentials were not configured locally, a public raw mirror of the same dataset was downloaded instead.

Downloaded/validated dataset details:

```text
Rows: 7,043 customer records
CSV lines: 7,044 including header
Columns: 21
File size: about 948 KB
Churn distribution:
  No: 5,174
  Yes: 1,869
```

CSV columns:

```text
customerID
gender
SeniorCitizen
Partner
Dependents
tenure
PhoneService
MultipleLines
InternetService
OnlineSecurity
OnlineBackup
DeviceProtection
TechSupport
StreamingTV
StreamingMovies
Contract
PaperlessBilling
PaymentMethod
MonthlyCharges
TotalCharges
Churn
```

## Fabric Workspace

Created in Microsoft Fabric:

```text
Workspace: fabric-churn-analytics
Workspace type/capacity: Fabric Trial
Region/capacity shown: Southeast Asia trial capacity
```

The user selected:

```text
Fabric Trial
Small semantic model storage format initially during workspace creation
Template apps unchecked
```

Note: later the semantic model page showed a banner saying the model is in large semantic model storage format. This did not block progress.

## Fabric Lakehouse

Created Lakehouse:

```text
Lakehouse: churn_lakehouse
Lakehouse schemas: enabled/checked
```

Uploaded CSV to:

```text
Files/bronze/telco_customer_churn.csv
```

Important: the file was initially uploaded directly under `Files/`, then corrected by creating a `bronze` folder and placing the CSV at the expected path.

## Fabric Notebook

Notebook created:

```text
01_bronze_silver_gold_churn
```

Engine:

```text
PySpark (Python)
```

Attached Lakehouse:

```text
churn_lakehouse
```

The notebook read:

```python
raw_path = "Files/bronze/telco_customer_churn.csv"
```

Raw read validation succeeded:

```text
Rows: 7,043
Columns: 21
```

## Lakehouse Tables Created

Total Lakehouse tables created: 7

### Bronze

```text
bronze_telco_churn
```

Purpose:

- Source-like table
- Preserves original CSV columns
- Adds `ingested_at`

Rows:

```text
7,043
```

### Silver

```text
silver_customer_churn
```

Purpose:

- Cleans/standardizes column names
- Converts `TotalCharges` to numeric
- Converts Yes/No fields to booleans
- Creates derived fields

Rows:

```text
7,043
```

Important derived fields:

```text
customer_id
monthly_charges
total_charges
is_churned
is_senior_citizen
has_partner
has_dependents
has_phone_service
has_internet_service
has_paperless_billing
tenure_band
monthly_charge_band
```

Tenure bands:

```text
0-12 months
13-24 months
25-48 months
49+ months
```

Monthly charge bands:

```text
Low
Medium
High
```

### Gold

Gold tables created from `silver_customer_churn`:

```text
gold_fact_customer
gold_dim_customer
gold_dim_service
gold_dim_contract
gold_dim_payment
```

All Gold tables have:

```text
7,043 rows
```

Gold model details:

```text
gold_fact_customer
  customer_id
  tenure
  monthly_charges
  total_charges
  is_churned
  tenure_band
  monthly_charge_band

gold_dim_customer
  customer_id
  gender
  is_senior_citizen
  has_partner
  has_dependents

gold_dim_service
  customer_id
  has_phone_service
  multiple_lines
  has_internet_service
  internet_service
  online_security
  online_backup
  device_protection
  tech_support
  streaming_tv
  streaming_movies

gold_dim_contract
  customer_id
  contract_type
  has_paperless_billing

gold_dim_payment
  customer_id
  payment_method
```

## Validation Results

Notebook validation query output:

```text
Total customers: 7,043
Churned customers: 1,869
Churn rate: 0.2654 / 26.54%
Monthly revenue: 456,116.60
Revenue at risk: 139,130.85
```

Contract churn validation:

```text
Month-to-month:
  Customers: 3,875
  Churned customers: 1,655
  Churn rate: 0.4271 / 42.71%

One year:
  Customers: 1,473
  Churned customers: 166
  Churn rate: 0.1127 / 11.27%

Two year:
  Customers: 1,695
  Churned customers: 48
  Churn rate: 0.0283 / 2.83%
```

Important business insight:

```text
Month-to-month contract customers churn far more than one-year or two-year contract customers.
```

## Semantic Model

Created semantic model:

```text
Churn Analytics Semantic Model
```

Included only the 5 Gold tables:

```text
gold_fact_customer
gold_dim_customer
gold_dim_service
gold_dim_contract
gold_dim_payment
```

Bronze and Silver tables were intentionally excluded from the semantic model/report.

## Semantic Model Relationships

Four relationships were created manually.

All relationships use:

```text
customer_id
Cardinality: One to one (1:1)
Status: Active
Cross-filter direction: Both
Assume referential integrity: unchecked
```

Relationships:

```text
gold_fact_customer[customer_id] -> gold_dim_customer[customer_id]
gold_fact_customer[customer_id] -> gold_dim_service[customer_id]
gold_fact_customer[customer_id] -> gold_dim_contract[customer_id]
gold_fact_customer[customer_id] -> gold_dim_payment[customer_id]
```

Note:

Power BI forced or defaulted `Cross-filter direction` to `Both` for the one-to-one relationships. That is acceptable for this version because each table has one row per customer.

Future improvement:

If the model is normalized further into lookup-style dimensions, relationships can be changed to many-to-one:

```text
Many fact/customer rows -> one contract/payment/service lookup row
```

## DAX Measures

Measures were created under:

```text
gold_fact_customer
```

Earlier, some measures appeared under `gold_dim_contract` because that table was selected when clicking New measure. They were later moved/recreated under `gold_fact_customer`.

Current expected measure list:

```text
Average Monthly Charge
Average Tenure
Churn Rate
Churned Customers
Monthly Revenue
Retained Customers
Retention Rate
Revenue At Risk
Revenue At Risk %
Total Customers
```

Core DAX definitions:

```DAX
Total Customers =
COUNTROWS('gold_fact_customer')
```

```DAX
Churned Customers =
CALCULATE(
    [Total Customers],
    'gold_fact_customer'[is_churned] = TRUE()
)
```

```DAX
Retained Customers =
CALCULATE(
    [Total Customers],
    'gold_fact_customer'[is_churned] = FALSE()
)
```

```DAX
Churn Rate =
DIVIDE(
    [Churned Customers],
    [Total Customers]
)
```

```DAX
Retention Rate =
DIVIDE(
    [Retained Customers],
    [Total Customers]
)
```

```DAX
Monthly Revenue =
SUM('gold_fact_customer'[monthly_charges])
```

```DAX
Revenue At Risk =
CALCULATE(
    SUM('gold_fact_customer'[monthly_charges]),
    'gold_fact_customer'[is_churned] = TRUE()
)
```

```DAX
Revenue At Risk % =
DIVIDE(
    [Revenue At Risk],
    SUM('gold_fact_customer'[monthly_charges])
)
```

```DAX
Average Tenure =
AVERAGE('gold_fact_customer'[tenure])
```

```DAX
Average Monthly Charge =
AVERAGE('gold_fact_customer'[monthly_charges])
```

### DAX Issues Encountered

Issue 1:

`Revenue At Risk` initially caused a circular dependency error:

```text
A circular dependency was detected.
```

Cause:

`Monthly Revenue` was not correctly saved/defined, or Power BI treated the reference as circular.

Fix:

Changed `Revenue At Risk` to use the direct sum expression:

```DAX
Revenue At Risk =
CALCULATE(
    SUM('gold_fact_customer'[monthly_charges]),
    'gold_fact_customer'[is_churned] = TRUE()
)
```

Issue 2:

`Revenue At Risk %` initially errored:

```text
The value for 'Monthly Revenue' cannot be determined.
```

Fix:

Used direct denominator:

```DAX
Revenue At Risk % =
DIVIDE(
    [Revenue At Risk],
    SUM('gold_fact_customer'[monthly_charges])
)
```

## Report

Report created:

```text
Customer Churn Intelligence Dashboard
```

After saving, Power BI switched to reading view and showed a blank page. User clicked/needed to click the pencil icon to return to edit mode.

Current report state:

```text
Page 1 exists
Report is connected to Churn Analytics Semantic Model
KPI cards have been started/created
At least one chart has been started
```

The report canvas currently includes:

```text
KPI cards:
  Total Customers
  Churned Customers
  Churn Rate
  Monthly Revenue
  Revenue At Risk
  Revenue At Risk %

One chart:
  Churn Rate by contract_type
```

Current observed KPI values in report:

```text
Total Customers: about 7K
Churned Customers: about 2K
Churn Rate: 0.27
Monthly Revenue: about 456.12K
Revenue At Risk: about 139.13K
Revenue At Risk %: about 0.31
```

Note:

Percent measures may still need formatting as percentages:

```text
Churn Rate -> Percentage
Retention Rate -> Percentage
Revenue At Risk % -> Percentage
```

Currency measures may still need formatting:

```text
Monthly Revenue -> Currency
Revenue At Risk -> Currency
Average Monthly Charge -> Currency
```

## Report Visual Work In Progress

The user tried to create a chart:

```text
Churn Rate by contract_type
```

They asked why axes could not be swapped.

Explanation:

They were using a line chart. In a line chart, Power BI expects:

```text
X-axis = category/time
Y-axis = numeric measure
```

Recommended visual:

```text
Clustered bar chart
```

Recommended setup:

```text
Y-axis: gold_dim_contract[contract_type]
X-axis: gold_fact_customer[Churn Rate]
```

Alternative vertical setup:

```text
Clustered column chart
X-axis: gold_dim_contract[contract_type]
Y-axis: gold_fact_customer[Churn Rate]
```

## Recommended Page 1 Layout

Page name:

```text
Executive Overview
```

KPI card row:

```text
Total Customers
Churned Customers
Churn Rate
Monthly Revenue
Revenue At Risk
Revenue At Risk %
```

Recommended charts:

```text
1. Churn Rate by Contract Type
   Visual: Clustered bar chart
   Y-axis: gold_dim_contract[contract_type]
   X-axis: gold_fact_customer[Churn Rate]

2. Churn Rate by Tenure Band
   Visual: Clustered column chart or bar chart
   Axis: gold_fact_customer[tenure_band]
   Values: gold_fact_customer[Churn Rate]

3. Revenue At Risk by Contract Type
   Visual: Clustered bar chart
   Y-axis: gold_dim_contract[contract_type]
   X-axis: gold_fact_customer[Revenue At Risk]

4. Customers by Churn Status
   Visual: Donut chart
   Legend: gold_fact_customer[is_churned]
   Values: gold_fact_customer[Total Customers]

5. Monthly Revenue by Contract Type
   Visual: Clustered bar chart
   Y-axis: gold_dim_contract[contract_type]
   X-axis: gold_fact_customer[Monthly Revenue]
```

Do not overload Page 1 beyond these visuals. It should be executive-friendly and easy to scan.

## Immediate Next Step To Resume

Open the report:

```text
Customer Churn Intelligence Dashboard
```

Make sure it is in edit mode:

```text
Click pencil icon if it is in reading view.
```

Then continue building Page 1:

```text
1. Rename Page 1 to Executive Overview if not already done.
2. Format KPI cards.
3. Convert the Churn Rate by Contract Type chart to a clustered bar chart.
4. Add Churn Rate by Tenure Band.
5. Add Revenue At Risk by Contract Type.
6. Add Customers by Churn Status donut chart.
7. Add Monthly Revenue by Contract Type.
8. Format percentages and currencies.
9. Save the report.
```

## Suggested Formatting Next

For KPI cards:

```text
Total Customers:
  Whole number
  Display units: None or Thousands

Churned Customers:
  Whole number
  Display units: None or Thousands

Churn Rate:
  Percentage
  1 decimal place

Monthly Revenue:
  Currency
  Display units: Thousands

Revenue At Risk:
  Currency
  Display units: Thousands

Revenue At Risk %:
  Percentage
  1 decimal place
```

Potential card labels:

```text
Total Customers
Churned Customers
Churn Rate
Monthly Revenue
Revenue At Risk
Revenue At Risk %
```

Suggested chart titles:

```text
Churn Rate by Contract Type
Churn Rate by Tenure Band
Revenue At Risk by Contract Type
Customers by Churn Status
Monthly Revenue by Contract Type
```

## Future Pages

After Page 1 is acceptable, create:

### Page 2: Churn Drivers

Suggested visuals:

```text
Churn Rate by Contract Type
Churn Rate by Internet Service
Churn Rate by Payment Method
Churn Rate by Tenure Band
Churn Rate by Tech Support
Monthly Charges distribution
```

### Page 3: Customer Segments

Suggested visuals:

```text
High monthly charge customers
Month-to-month customers
Senior citizen churn
Segment-level revenue at risk
Churn by monthly_charge_band
Churn by senior citizen status
```

### Page 4: Data Pipeline / Model Quality

Suggested content:

```text
Bronze/Silver/Gold architecture
Row count checks
Semantic model screenshot
Relationship screenshot
DAX measure examples
Validation summary
```

## Automation Topic For Later

The user asked whether Fabric/Power BI setup can be automated like GCP with `gcloud`.

Answer:

Yes, partially. Later enhancement can use:

```text
Fabric CLI: fab
Fabric REST API
Power BI REST API
XMLA/TMSL/TMDL tooling for semantic models
```

Good future automation goals:

```text
1. Use local scripts to deploy/upload notebook.
2. Use Fabric CLI/API to manage workspace/lakehouse assets.
3. Use API/CLI to trigger notebook runs.
4. Use semantic model scripting for relationships/measures if supported.
5. Use deployment pipelines or Git integration if available.
```

For now, the project is intentionally being built through the UI first for learning.

## Power BI Desktop / PBIP Workflow Update

The project moved from browser-only Fabric report editing to a Power BI Desktop project workflow on Windows.

Downloaded from Fabric / Power BI Service:

```text
powerbi/Customer Churn Intelligence Dashboard.pbix
```

This `.pbix` is a thin live-connection report. It does not contain a local copy of the Lakehouse data.

Saved from Power BI Desktop as:

```text
powerbi/Customer Churn Intelligence Dashboard/Customer Churn Intelligence Dashboard.pbip
```

The report folder is:

```text
powerbi/Customer Churn Intelligence Dashboard/Customer Churn Intelligence Dashboard.Report/
```

Connection chain:

```text
Fabric Lakehouse Gold tables
-> Churn Analytics Semantic Model
-> Power BI Desktop live connection report
```

The `.pbip` uses PBIR enhanced report files under:

```text
Customer Churn Intelligence Dashboard.Report/definition/
```

This enables code-assisted report work by editing page and visual JSON files, then reopening the `.pbip` in Power BI Desktop for visual validation.

Important working file:

```text
E:\Azure-Fabric-PowerBI\Azure-Fabric-PowerBI\powerbi\Customer Churn Intelligence Dashboard\Customer Churn Intelligence Dashboard.pbip
```

Temporary `pbi-tools` extraction was removed:

```text
powerbi/Customer Churn Intelligence Dashboard.pbi-tools
```

PBIR edit backups are stored under:

```text
powerbi/_backups/
```

When editing PBIR JSON directly:

```text
1. Close Power BI Desktop first.
2. If Desktop asks to save and no manual changes are needed, choose Don't Save so it does not overwrite JSON edits.
3. Edit PBIR JSON files.
4. Validate JSON.
5. Reopen the .pbip in Power BI Desktop.
6. Visually inspect the report.
```

## Current Executive Overview Design

Current page:

```text
Executive Overview
```

The previous duplicate page was repurposed:

```text
Churn Drivers
```

Design direction:

```text
Dark executive dashboard style
Page background: #0F172A
Normal panel background: #111827
Chart panel background: #0B1220
Panel border: #334155
Primary blue: #3B82F6
Secondary cyan: #38BDF8
Risk accent orange: #F97316
Revenue accent green: #22C55E
Main text: #F8FAFC
Secondary text: #CBD5E1
```

PBIR/JSON design tweaks completed:

```text
1. Split the original scrolling KPI strip into six separate card visuals.
2. Made all six KPI cards visible in one row.
3. Applied orange/risk styling to:
   - Churned Customers
   - Churn Rate
   - Revenue At Risk %
   - Revenue At Risk
4. Standardized chart titles:
   - Churn Rate by Contract Type
   - Churn Rate by Tenure Band
   - Revenue At Risk by Contract Type
   - Monthly Revenue by Contract Type
   - Customers by Churn Status
5. Added bottom-row visuals:
   - Revenue At Risk by Contract Type
   - Monthly Revenue by Contract Type
   - Customers by Churn Status
6. Validated all PBIR JSON files after editing.
```

Current Executive Overview visual map:

```text
KPI row:
  kpiTotalCustomers
  kpiChurnedCustomers
  kpiChurnRate
  kpiMonthlyRevenue
  kpiRevenueAtRiskPct
  kpiRevenueAtRisk

Middle row:
  Churn Rate by Contract Type
  Churn Rate by Tenure Band

Bottom row:
  Revenue At Risk by Contract Type
  Monthly Revenue by Contract Type
  Customers by Churn Status
```

Current Churn Drivers page:

```text
Page title:
  Customer Churn Intelligence
  Churn Drivers: where customer risk concentrates

Story cards:
  Churn Rate
  Revenue At Risk %

Visuals:
  Primary Driver: Contract Type
  Customer Mix by Churn Status
  Internet Service Risk
  Payment Method Friction
  Tech Support Gap
  Tenure Risk Curve
```

Current Customer Segments page:

```text
Page title:
  Customer Churn Intelligence
  Customer Segments: which groups need attention

Story cards:
  Churn Rate
  Revenue At Risk

Visuals:
  Customer Mix by Contract Type
  Churn Rate by Senior Citizen Status
  Monthly Charge Risk Curve
  Support Gap: Churn Rate by Tech Support
  Revenue At Risk by Monthly Charge Band
```

Current Data Pipeline / Model Quality page:

```text
Page title:
  Customer Churn Intelligence
  Data Pipeline / Model Quality: proof the numbers are trustworthy

Story cards:
  Total Customers
  Churned Customers

Panels:
  Bronze / Silver / Gold Flow
  Validation Metrics
  Semantic Model Notes
  Key DAX Definitions
  Portfolio Talking Point
```

Page 2-4 polish completed on 2026-05-28:

```text
1. Increased scorecard height on pages 2-4 from 92 to 118 to avoid clipped labels.
2. Reduced story-card value font size to improve fit.
3. Moved page 2 charts down to account for taller scorecards.
4. Redesigned Page 3 with more visual variety:
   - Donut chart for contract mix
   - Line chart for monthly charge risk curve
   - Column chart for senior citizen status
   - Bar chart for tech support gap
   - Column chart for revenue at risk by monthly charge band
5. Replaced Page 4 bullet glyphs with numbered ASCII lines because bullets rendered as question marks in Power BI Desktop.
6. Moved Page 4 panels down to avoid header/card overlap.
```

## Screenshots

Power BI Desktop was saved with `Ctrl+S` on 2026-05-28 after PBIR edits were loaded.

Screenshots captured from the Power BI Desktop report canvas and saved under:

```text
docs/screenshots/
```

Current screenshot files:

```text
01_executive_overview.png
02_churn_drivers.png
03_customer_segments.png
04_data_pipeline_model_quality.png
```

Note:

```text
The first screenshot attempt included Power BI Desktop authoring UI.
The current files were recaptured/cropped to the report canvas only for portfolio use.
```

Page 1 screenshot/title fix on 2026-05-28:

```text
1. Increased the Executive Overview title textbox height so the subtitle is visible.
2. Moved KPI cards down to avoid crowding the page title.
3. Recaptured 01_executive_overview.png after waiting for charts to finish loading.
4. Used a tighter canvas crop so authoring panes and ribbon are not visible.
```

## Fabric Publish Verification

The Power BI Desktop report was published back to Fabric / Power BI Service successfully on 2026-05-28.

Published report:

```text
Customer Churn Intelligence Dashboard
```

Workspace:

```text
fabric-churn-analytics
```

Report URL:

```text
https://app.fabric.microsoft.com/groups/2091f799-24d0-4989-8d2e-b4ec90ec09df/reports/2a752fb3-9e93-4668-8ed2-74b5cd5a3320/pipelineModelQuality?experience=power-bi
```

Fabric browser verification passed for all four pages:

```text
Executive Overview:
  Churn Rate by Contract Type
  Revenue At Risk by Contract Type
  Customers by Churn Status

Churn Drivers:
  Primary Driver: Contract Type
  Customer Mix by Churn Status
  Tenure Risk Curve

Customer Segments:
  Customer Mix by Contract Type
  Monthly Charge Risk Curve
  Revenue At Risk by Monthly Charge Band

Data Pipeline / Model Quality:
  Bronze / Silver / Gold Flow
  Validation Metrics
  Key DAX Definitions
```

Page URLs:

```text
Executive Overview:
https://app.fabric.microsoft.com/groups/2091f799-24d0-4989-8d2e-b4ec90ec09df/reports/2a752fb3-9e93-4668-8ed2-74b5cd5a3320/7a78b56deacdb399ffd8?experience=power-bi

Churn Drivers:
https://app.fabric.microsoft.com/groups/2091f799-24d0-4989-8d2e-b4ec90ec09df/reports/2a752fb3-9e93-4668-8ed2-74b5cd5a3320/5035b2e33d139ab5b1a7?experience=power-bi

Customer Segments:
https://app.fabric.microsoft.com/groups/2091f799-24d0-4989-8d2e-b4ec90ec09df/reports/2a752fb3-9e93-4668-8ed2-74b5cd5a3320/customerSegments?experience=power-bi

Data Pipeline / Model Quality:
https://app.fabric.microsoft.com/groups/2091f799-24d0-4989-8d2e-b4ec90ec09df/reports/2a752fb3-9e93-4668-8ed2-74b5cd5a3320/pipelineModelQuality?experience=power-bi
```

## Chart Data Labels

Chart data labels were enabled in PBIR JSON on 2026-05-28 so viewers can read values directly from charts without needing separate tables.

Label formatting intent:

```text
Churn Rate visuals:
  show data labels
  1 decimal place
  no display-unit scaling

Revenue/customer count visuals:
  show data labels
  compact display units in thousands where Power BI supports it
```

Applied to bar, column, line, and donut visuals across:

```text
Executive Overview
Churn Drivers
Customer Segments
```

Screenshots were not recaptured immediately after this pass because the report still needs visual QA/refinement.

Churn Drivers layout:

```text
Header:
  Page title and two small story cards

Hero row:
  Large horizontal bar: Primary Driver: Contract Type
  Donut: Customer Mix by Churn Status
  Column chart: Internet Service Risk

Supporting row:
  Horizontal bar: Payment Method Friction
  Column chart: Tech Support Gap
  Line chart: Tenure Risk Curve
```

Important validation note:

Some visuals and page title textboxes were created directly in PBIR JSON. If any of them do not render correctly in Power BI Desktop, recreate that visual once in the Desktop UI and then continue code-side edits from the generated PBIR file.

## Semantic Model Formatting In Fabric

On 2026-05-28, the Fabric semantic model was opened in the in-app browser and switched from Viewing mode to Editing mode. The formatting properties were standardized and saved to Fabric version history.

Verified semantic formats:

```text
Total Customers: Whole number, 0 decimals
Churned Customers: Whole number, 0 decimals
Retained Customers: Whole number, 0 decimals
Churn Rate: Percentage, 1 decimal
Retention Rate: Percentage, 1 decimal
Revenue At Risk %: Percentage, 1 decimal
Monthly Revenue: Currency
Revenue At Risk: Currency
Average Monthly Charge: Currency
Average Tenure: Decimal number, 1 decimal
monthly_charges: Currency
total_charges: Currency
tenure: Whole number, 0 decimals
```

This was a Fabric semantic layer change, not a PBIP report JSON change. Future visuals built from these fields should inherit cleaner default formatting.

Follow-up semantic cleanup on 2026-05-28:

```text
Monthly Revenue: Currency, 1 decimal
Revenue At Risk: Currency, 1 decimal
Average Monthly Charge: Currency, 1 decimal
monthly_charges: Currency, 1 decimal
total_charges: Currency, 1 decimal
```

Reason: Power BI cards were inheriting Currency Auto decimals and rendering values such as `$456.1166K`. After fixing these fields in the semantic model and saving to version history, the Executive Overview cards render as `$456.1K` and `$139.1K`.

## Codex In-App Browser Working Standard

The project now uses the Codex in-app browser as the preferred workflow for Fabric-side collaboration.

Working pattern:

```text
1. User signs in manually inside the Codex in-app browser.
2. Codex uses the shared signed-in browser to navigate Fabric, inspect report/model state, verify changes, and capture screenshots.
3. User keeps control of sensitive steps such as passwords, MFA, deletes, permission changes, and final publish confirmations.
4. Semantic-model settings are changed in Fabric first when they affect future visuals.
5. PBIP/PBIR files remain the code-first path for report layout and theme changes.
```

Why this matters:

```text
The in-app browser gives Codex direct automation access to the same page the user can see.
External Edge/Chrome sessions are separate, so Codex cannot reliably reuse their login cookies or inspect/click as deeply.
API, CLI, XMLA, TMDL, Tabular Editor, and project-file routes are also possible, but they depend on app support, tenant permissions, authentication, and item limitations.
```

## Final Screenshot Pass

On 2026-05-28, final report screenshots were captured from the published Power BI report in full-screen view mode, then cropped to the report canvas for GitHub/portfolio use.

Saved files:

```text
docs/screenshots/01_executive_overview.png
docs/screenshots/02_churn_drivers.png
docs/screenshots/03_customer_segments.png
docs/screenshots/04_data_pipeline_model_quality.png
```

README now embeds all four screenshots and includes the published report URL.

## Public Publish And Presentation

On 2026-05-28, Publish to web was attempted from the Power BI Service report through:

```text
File -> Embed report -> Publish to web (public)
```

First blocker:

```text
Contact your admin to enable embed code creation
```

The tenant setting was then enabled in the Fabric Admin portal:

```text
Admin portal -> Tenant settings -> Export and sharing settings -> Publish to web
Allow users to create new embed codes: enabled
Apply to: The entire organization
```

Fabric confirmed the admin change would apply within 15 minutes.

Second blocker after retrying Publish to web:

```text
You can't create an embed code because the report is not eligible for use with Publish to web.
```

Likely cause: the report is a thin/live-connected report against the Fabric semantic model / Direct Lake source. Microsoft Publish to web does not support reports using live connection data sources. To get a no-auth public interactive report, create a separate public-demo report using Import mode over the public CSV/sample data, then publish that import-mode report to Power BI Service and use Publish to web.

A business-story presentation was created and pushed to GitHub:

```text
docs/presentation/customer-churn-intelligence-business-story.pptx
```

## Immediate Next Step To Resume From Windows

Open the local Power BI project:

```text
E:\Azure-Fabric-PowerBI\Azure-Fabric-PowerBI\powerbi\Customer Churn Intelligence Dashboard\Customer Churn Intelligence Dashboard.pbip
```

Then visually validate the latest Executive Overview page.

Recommended next actions:

```text
1. Confirm all pages render correctly in Power BI Desktop.
2. Check visual/title consistency across the four page tabs.
3. If any direct-PBIR textbox, donut, or line chart fails to render, recreate that item once in Desktop UI and continue from the generated JSON.
4. Save the report after visual validation.
5. Continue with polish: labels, axis formatting, colors, screenshots, and publish/update.
```

## Important User Preferences / Context

- User is learning Fabric/Power BI and compares it to GCP/cloud workflows.
- User prefers clear step-by-step guidance.
- User originally preferred visual/pointer-style guidance, but later asked Codex to automate where possible.
- Codex cannot control the native Power BI Desktop UI directly; JSON/PBIR edits are the practical automation path.
- User may close this session and resume from this log.
- If resuming in a new session, first read this file and then continue from "Immediate Next Step To Resume".
