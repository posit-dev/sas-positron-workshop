# Lab 5b: Pick up the SAS dataset in R
library(haven)
library(dplyr)
library(ggplot2)

heart <- read_sas("~/sas-positron-workshop/heart_risk.sas7bdat")

by_age <- heart |>
  summarise(n = n(), pct_high = 100 * mean(high_chol), .by = age_group) |>
  arrange(age_group)

# Do these percentages match your PROC FREQ output from Lab 4?
by_age

ggplot(by_age, aes(age_group, pct_high)) +
  geom_col(fill = "#447099") +
  labs(
    title = "High cholesterol by age group",
    x = "Age at start of study",
    y = "Share with cholesterol of 240 or more (%)"
  )
