# Credit Rating Analysis | R & Statistical Modeling

**Exploratory data analysis · Regression modeling · Financial analytics · Reproducible reporting**

## Executive overview

How strongly are financial characteristics associated with credit ratings, and how much explanatory power is gained by using several variables instead of income alone?

In this **academic analytics project**, I used R to explore a 400-record credit dataset, examine distributions, and compare two linear regression models. The emphasis is on analytical rigor, clear communication, and reproducible results rather than a production-ready credit decision system.

## At a glance

| | |
|---|---|
| **Business context** | Financial analytics and credit rating relationships |
| **Dataset** | 400 observations; financial and demographic attributes |
| **Tools** | R (base R), RStudio, Quarto |
| **Techniques** | Data validation, descriptive statistics, boxplots, histograms, Q-Q plots, linear regression |
| **Deliverables** | Reproducible R script and Quarto analytical report |

## Key findings

The original exercise reported these **in-sample** results:

| Model | Predictors | R² |
|---|---|---:|
| Simple linear regression | Income | **0.6263** |
| Multiple linear regression | Income, Limit, Cards, Married, Balance | **0.9958** |

The expanded model explains substantially more variation **within this dataset**. That is not evidence of out-of-sample predictive accuracy, model fairness, or causation. These figures came from my original report and should be checked again when rerunning the project.

## My approach

1. **Prepared the data:** imported the CSV into R, checked required fields and missing values, and standardized category formatting.
2. **Explored distributions:** calculated income summary statistics and created boxplots, a rating histogram, and a Q-Q plot.
3. **Modeled relationships:** fit a simple income-only model and a five-predictor linear regression using `lm()`.
4. **Interpreted results:** compared model fit and documented what the analysis can and cannot establish.

## Explore the work

- **[R analysis script](credit_analysis.R)**: data preparation, statistics, visualizations, and regression code.
- **[Quarto report](credit_analysis.qmd)**: a readable, reproducible walkthrough with narrative and code outputs.
- `Credit.csv`: input data required to execute the analysis; publish only if redistribution is permitted.

## Run locally

1. Install R. Install Quarto if you would like to render the report.
2. Place an authorized copy of `Credit.csv` in the same folder as the script and report.
3. In RStudio, open and run `credit_analysis.R`.
4. To generate the HTML report, run the command below in a terminal:

```bash
quarto render credit_analysis.qmd
```

The code uses base R, with no additional R packages required for the analysis itself.

## What I would improve next

- Evaluate residual diagnostics and potential multicollinearity.
- Compare models using a holdout set or cross-validation.
- Document data lineage and assess model stability and fairness before considering real-world application.

## Responsible analytics and provenance

This is an **educational analysis**, not a credit approval, lending, or underwriting model. The data includes demographic categories; the multiple regression above does **not** use gender or ethnicity as predictors. A credible real-world model requires deeper validation, governance, and legal/fairness review.

Adapted from my January 12, 2026 R refresher coursework. The assignment instructions have been removed for portfolio presentation. **Confirm the dataset's source and redistribution rights before making `Credit.csv` public.**

---

*Alexis Peartree*
