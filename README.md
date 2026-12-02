# E-commerce Checkout A/B Testing

## Project Overview

This project evaluates whether a redesigned e-commerce checkout experience improves purchase conversion compared with the existing checkout experience.

A simulated A/B testing dataset containing 20,000 visitors was analyzed using SQL Server and Python. The analysis covers data validation, conversion performance, statistical hypothesis testing, and business impact.

**Tools & Technologies:** SQL Server, Python, Pandas, NumPy, Statsmodels, Jupyter Notebook

## Business Problem

An e-commerce business wants to determine whether a redesigned checkout experience (Variant B) performs better than the existing checkout experience (Variant A).

The primary objective is to evaluate whether the redesigned experience leads to a statistically significant improvement in purchase conversion rate without introducing potential checkout or performance issues.

## Experiment Design

| Attribute | Description |
|---|---|
| Experiment type | A/B test |
| Control group | Variant A – Existing checkout |
| Treatment group | Variant B – Redesigned checkout |
| Total visitors | 20,000 |
| Visitors per variant | 10,000 |
| Experiment duration | October 1–14, 2026 |
| Primary metric | Conversion rate |
| Supporting metrics | Average order value, revenue per visitor, checkout error rate, page-load time |

The dataset is simulated for portfolio and learning purposes. It does not represent actual customer or production business data.

## Dataset

The dataset contains one record per visitor and includes:

- `visitor_id`: Unique visitor identifier
- `experiment_date`: Date of experiment participation
- `variant`: Control (A) or Treatment (B)
- `device_type`: Visitor's device category
- `traffic_source`: Marketing or acquisition source
- `country`: Visitor's country
- `converted`: Whether the visitor completed a purchase (0/1)
- `order_value`: Purchase amount
- `checkout_error`: Whether a checkout error occurred (0/1)
- `page_load_seconds`: Checkout page-load time in seconds

See the data dictionary in the `data` folder for additional details.

## Analysis Workflow

### 1. SQL Server – Data Validation and Analysis

SQL was used to:

- Validate total record counts and unique visitor IDs.
- Check for duplicate records and missing values.
- Verify the distribution of visitors across control and treatment groups.
- Calculate conversion counts and conversion rates.
- Compare checkout error rates and average page-load time.
- Calculate average order value, total revenue, and revenue per visitor.

### 2. Python – Statistical Analysis

Python libraries including Pandas, NumPy, and Statsmodels were used to:

- Calculate conversion rates for both variants.
- Formulate the null and alternative hypotheses.
- Conduct a two-proportion z-test.
- Calculate the z-statistic and p-value.
- Calculate the 95% confidence interval for the conversion-rate difference.
- Interpret the statistical results in a business context.

**Hypotheses:**

- Null hypothesis (H0): There is no difference in conversion rates between Variant A and Variant B.
- Alternative hypothesis (H1): There is a difference in conversion rates between Variant A and Variant B.

A two-sided test was conducted at a 5% significance level.

## Experiment Results

### Conversion Performance

| Metric | Control A | Treatment B |
|---|---:|---:|
| Visitors | 10,000 | 10,000 |
| Conversions | 551 | 643 |
| Conversion rate | 5.51% | 6.43% |
| Checkout error rate | 2.41% | 2.38% |
| Average page-load time | 2.40 sec | 2.25 sec |

### Statistical Results

| Metric | Result |
|---|---:|
| Absolute conversion lift | +0.92 percentage points |
| Relative conversion lift | +16.7% |
| Z-statistic | 2.75 |
| P-value | 0.006 |
| 95% confidence interval | +0.26 to +1.58 percentage points |

The p-value is below the 0.05 significance level, and the confidence interval excludes zero. Therefore, the conversion-rate improvement is statistically significant.

### Business Performance

| Metric | Control A | Treatment B |
|---|---:|---:|
| Average order value | $92.70 | $93.30 |
| Total revenue | $51,076.46 | $59,993.09 |
| Revenue per visitor | $5.11 | $6.00 |

Variant B generated 92 additional conversions and $8,916.63 more observed revenue across its 10,000 visitors compared with Variant A.

The observed AOV and revenue improvements are descriptive results; they have not been independently tested for statistical significance.

## Business Recommendation

Based on the simulated experiment, Variant B is the preferred checkout experience. It demonstrated a statistically significant improvement in conversion rate, alongside higher observed average order value and revenue per visitor.

A controlled rollout would be recommended, with continued monitoring of conversion rate, revenue per visitor, average order value, checkout errors, and page-load performance.

## Repository Structure

- `data/` – Simulated experiment dataset and data dictionary
- `sql/` – SQL scripts for data validation and experiment analysis
- `python/` – Jupyter Notebook containing statistical analysis
- `results/` – Consolidated experiment results and business interpretation

## Limitations

- The dataset is simulated and does not represent a real production experiment.
- Statistical significance was evaluated for conversion rate.
- AOV and revenue differences were not independently tested for statistical significance.
- Segment-level analysis and additional statistical checks are outside the current scope.
