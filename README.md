# Concrete Strength Statistical Analysis in R

This project uses R to analyse concrete compressive strength data and build linear regression models. The goal is to understand how mixture ingredients and curing age relate to the final compressive strength of concrete.

The main analysis is contained in `concrete_strength_analysis.R`.

## Project Highlights

- Loads and explores a concrete compressive strength dataset.
- Renames columns into clear, readable variable names.
- Checks data structure, summary statistics, and missing values.
- Uses correlation analysis to examine relationships between concrete ingredients and compressive strength.
- Visualises important relationships with scatter plots, boxplots, and a correlation heatmap.
- Builds multiple linear regression models step by step.
- Compares models using Adjusted R-squared, AIC, and standard error.
- Checks regression assumptions including residual behaviour, normality, homoscedasticity, and multicollinearity.
- Produces an actual vs predicted plot for the final model.

## Why This Matters

Concrete compressive strength is an important engineering property. It helps determine whether a concrete mixture is suitable for construction use. Statistical analysis can help identify which ingredients or curing conditions have the strongest relationship with strength.

## Problem Statement

The goal of this project is to answer the question:

> Which concrete mixture features are most useful for explaining or predicting compressive strength?

This is treated as a regression analysis problem because the target variable, compressive strength, is numerical.

## Project Files

| File | Purpose |
| --- | --- |
| `concrete_strength_analysis.R` | Main R script containing data loading, exploratory analysis, visualisation, regression modelling, model comparison, and diagnostics. |
| `concrete compressive strength.xlsx` | Dataset used for the statistical analysis. |
| `README.md` | Project documentation. |
| `.gitignore` | Files and folders that should not be committed to GitHub. |

## Dataset Overview

The dataset contains concrete mixture variables and compressive strength. The script renames the columns to:

- `Cement`
- `FurnaceSlag`
- `FlyAsh`
- `Water`
- `Plasticizer`
- `CoarseAggregate`
- `FineAggregate`
- `Age`
- `Category`
- `ContainsFlyAsh`
- `CompressiveStrength`

The main target variable is:

```text
CompressiveStrength
```

## What The Script Does

The R script follows these main steps:

1. Loads the concrete compressive strength dataset from Excel.
2. Renames columns into shorter and clearer names.
3. Reviews the dataset structure, dimensions, summary statistics, and missing values.
4. Selects numeric variables for statistical analysis.
5. Creates a correlation matrix and correlation heatmap.
6. Plots important variables against compressive strength.
7. Uses boxplots to inspect possible outliers.
8. Calculates descriptive statistics.
9. Builds a simple linear regression model using cement.
10. Builds multiple linear regression models by adding more predictors.
11. Compares models using Adjusted R-squared, AIC, and standard error.
12. Selects the best model based on the comparison metrics.
13. Checks model assumptions.
14. Generates predicted values and plots actual vs predicted compressive strength.

## Methodology

| Stage | What Happens |
| --- | --- |
| Data loading | The Excel dataset is loaded with `readxl`. |
| Exploration | The script checks structure, dimensions, missing values, and summary statistics. |
| Correlation analysis | Numeric variables are compared using a correlation matrix and heatmap. |
| Visual analysis | Scatter plots and boxplots are used to inspect patterns and outliers. |
| Regression modelling | Several linear regression models are built incrementally. |
| Model comparison | Models are compared using Adjusted R-squared, AIC, and standard error. |
| Diagnostics | Residual plots, QQ plots, scale-location plots, and VIF are used to check assumptions. |
| Prediction check | Actual compressive strength is plotted against predicted strength. |

## Model Features

The script compares several models, starting with cement alone and then adding variables such as:

- Water
- Age
- Plasticizer
- FurnaceSlag
- FlyAsh
- FineAggregate

The final selected model in the script is `model_6`, which uses:

```text
Cement + Water + Age + Plasticizer + FurnaceSlag + FlyAsh
```

## How To Run This Project

You need R and RStudio installed on your computer.

### 1. Clone or download the project

If using Git:

```bash
git clone https://github.com/ibisoris/concrete-strength-statistical-analysis-r.git
cd concrete-strength-statistical-analysis-r
```

### 2. Install the required R packages

Run this once in the R console:

```r
install.packages(c(
  "readxl",
  "tidyverse",
  "GGally",
  "psych",
  "corrplot",
  "car",
  "ggpubr",
  "lmtest",
  "performance"
))
```

### 3. Run the script

Open `concrete_strength_analysis.R` in RStudio and run the script from top to bottom.

The dataset file must remain in the same folder as the script:

```text
concrete compressive strength.xlsx
```

## Technologies Used

- R
- RStudio
- readxl
- tidyverse
- ggplot2
- dplyr
- psych
- corrplot
- car
- ggpubr
- lmtest
- performance

## Important Terms In Plain English

**Compressive strength**: The amount of pressure concrete can withstand before failure.

**Regression analysis**: A statistical method used to study how one or more variables relate to a numerical outcome.

**Adjusted R-squared**: A score that shows how much variation the model explains while accounting for the number of predictors.

**AIC**: A model comparison measure. Lower AIC usually indicates a better balance between fit and complexity.

**Standard error**: A measure of the typical size of prediction errors.

**VIF**: A check for multicollinearity, which happens when predictor variables are strongly related to each other.

## Limitations

This project is a statistical analysis script, not a production prediction system.

Possible limitations include:

- The analysis uses linear regression, which may not capture complex non-linear relationships.
- The model is evaluated mainly with in-sample diagnostics rather than a separate test set.
- Dataset source details should be added if the project is shared publicly.
- Some engineering interpretation may require domain expertise in concrete materials.

## Future Work

Useful next improvements would be:

- Add the exact dataset source link.
- Add screenshots of key plots to the README.
- Split the data into training and testing sets for predictive evaluation.
- Compare linear regression with non-linear models such as Random Forest or Gradient Boosting.
- Save important plots into a `figures/` folder.
- Add a license file if the project is intended for reuse.
