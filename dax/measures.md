# Power BI DAX Measures

Create these measures against the Gold model after connecting Power BI to the Fabric Lakehouse tables.

## Project Docs

- [README](../README.md)
- [Original project plan](../fabric_powerbi_churn_project_plan.md)
- [Current progress log](../project_progress_log.md)

## Core Measures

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
ARPU =
DIVIDE(
    [Monthly Revenue],
    [Total Customers]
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

```DAX
Average Tenure of Churned Customers =
CALCULATE(
    [Average Tenure],
    'gold_fact_customer'[is_churned] = TRUE()
)
```

## Suggested Formatting

- `Churn Rate`, `Retention Rate`, and `Revenue At Risk %`: Percentage, 1 decimal place
- `Monthly Revenue`, `Revenue At Risk`, `ARPU`, and `Average Monthly Charge`: Currency
- `Total Customers`, `Churned Customers`, and `Retained Customers`: Whole number
