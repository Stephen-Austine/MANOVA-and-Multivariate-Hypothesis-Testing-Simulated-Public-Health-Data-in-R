# Installs the CRAN packages used in this repository.
pkgs <- c("Hotelling", "MASS", "MVN", "biotools", "car", "dplyr", "ggplot2", "ggpubr", "mvnormtest", "summarytools", "tidyverse")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)
