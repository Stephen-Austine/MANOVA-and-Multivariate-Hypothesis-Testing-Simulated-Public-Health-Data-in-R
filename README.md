# MANOVA & Multivariate Hypothesis Testing in R: Simulated Public-Health Data

> Do blood pressure, cholesterol and BMI differ across income brackets, urban/rural residence and age groups? This project explores the question with a multivariate testing workflow in R.

**Author:** Stephen Austine  
**Language:** R / R Markdown  
**Project type:** Statistical analysis

## Table of contents

- [Overview](#overview)
- [Key features](#key-features)
- [Results & figures](#results--figures)
- [Analysis notebooks](#analysis-notebooks)
- [Repository structure](#repository-structure)
- [Data](#data)
- [Requirements & setup](#requirements--setup)
- [How to reproduce](#how-to-reproduce)
- [License](#license)
- [Citation](#citation)

## Overview

This repository contains an R-based multivariate analysis of simulated public-health data. It evaluates differences in blood pressure, cholesterol level and BMI across income brackets, urban/rural residence and age groups.

The analysis checks assumptions first, including multivariate normality with `MVN` and equality of covariance matrices with Box's M, then runs MANOVA followed by univariate ANOVAs for each outcome.

## Key features

- Assumption checks: Shapiro-Wilk normality, multivariate normality (`MVN`), Box's M (`biotools`), correlation matrix and VIF.
- MANOVA with Pillai/Wilks statistics, followed by one-way ANOVAs per outcome.
- Boxplots comparing outcomes by income bracket, residence and age group.
- Additional examples of linear transformations of multivariate normal vectors and MANOVA using simulated data.

## Results & figures

> **About the figures.** Figures were produced by running the code in this repository or are included in the rendered analysis report.

### Outcomes by income bracket

![Blood pressure by income bracket](images/blood_pressure_by_income_bracket.png)

*Blood pressure by income bracket.*

![Cholesterol by income bracket](images/cholesterol_by_income_bracket.png)

*Cholesterol by income bracket.*

![BMI by income bracket](images/bmi_by_income_bracket.png)

*BMI by income bracket.*

### Outcomes by residence (urban vs rural)

![Blood pressure by residence](images/blood_pressure_by_residence.png)

*Blood pressure by residence.*

![Cholesterol by residence](images/cholesterol_by_residence.png)

*Cholesterol by residence.*

![BMI by residence](images/bmi_by_residence.png)

*BMI by residence.*

### Outcomes by age group

![Blood pressure by age group](images/blood_pressure_by_age_group.png)

*Blood pressure by age group.*

![Cholesterol by age group](images/cholesterol_by_age_group.png)

*Cholesterol by age group.*

![BMI by age group](images/bmi_by_age_group.png)

*BMI by age group.*

## Analysis notebooks

The R Markdown notebooks in `notebooks/` cover assumption checks, MANOVA, Hotelling's T-squared, one-way ANOVA, data visualizations, interpretation of results and multivariate transformations. A rendered HTML report is available in `rendered-reports/`.

## Repository structure

```text
├── data/
├── images/
├── notebooks/
├── rendered-reports/
├── install_packages.R
├── LICENSE
└── README.md
```

## Data

The notebooks read `Simulated_Public_Health_Dataset.csv` (with columns such as `Blood_Pressure`, `Cholesterol_Level`, `BMI`, `Income_Bracket`, `Urban_Rural` and `Age_Group`), `MANOVA Example copy.csv` and `simulated_hsb_data.csv`. These data files are not included. The figures shown are available in the repository.

## Requirements & setup

- R >= 4.2 (RStudio recommended) and, for the notebooks, `rmarkdown`/`knitr`
- CRAN packages used by this repository:

```r
source("install_packages.R")
```

The package list was detected from the `library()` / `require()` calls in the code (`Hotelling, MASS, MVN, biotools, car, dplyr, ggplot2, ggpubr, mvnormtest, summarytools, tidyverse`).

## How to reproduce

1. Clone the repository and open the folder in RStudio (or start R in the project root).
2. Install the packages with `source("install_packages.R")`.
3. Put any required data file in `data/` and update the `read.csv()` / `read_excel()` path near the top of the relevant notebook (some original paths pointed to a local computer).
4. Knit a notebook with `rmarkdown::render("notebooks/<notebook-name>.Rmd")`.

## License

This project is released under the [MIT License](LICENSE). You are free to use, modify and share the code under the terms of that license.

## Citation

If you use this project, please reference this repository and consider starring it:

> Stephen Austine, *MANOVA & Multivariate Hypothesis Testing in R: Simulated Public-Health Data*, https://github.com/Stephen-Austine/MANOVA-and-Multivariate-Hypothesis-Testing-Simulated-Public-Health-Data-in-R

A star is appreciated, but is not a condition of the MIT License.
