# Lab 5b: Pick up the SAS dataset in Python
from pathlib import Path

import matplotlib.pyplot as plt
import pandas as pd

path = Path.home() / "sas-positron-workshop" / "heart_risk.sas7bdat"
heart = pd.read_sas(path, encoding="utf-8")

by_age = heart.groupby("age_group")["high_chol"].agg(n="size", pct_high="mean")
by_age["pct_high"] *= 100

# Do these percentages match your PROC FREQ output from Lab 4?
print(by_age.round(1))

by_age["pct_high"].plot.bar(color="#447099", rot=0)
plt.title("High cholesterol by age group")
plt.xlabel("Age at start of study")
plt.ylabel("Share with cholesterol of 240 or more (%)")
plt.show()
