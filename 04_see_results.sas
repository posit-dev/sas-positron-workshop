/* Lab 4: See your results
   Run Lab 3 first. This lab uses the dataset it creates.

   1. Run the program. Find the table in the Viewer and the graph in Plots.
   2. In the table, find the row percentage for high_chol = 1 in each
      age group. Write down all three. You'll need them in Lab 5.
   3. Ask Posit Assistant: "Describe the plot from my last SAS run."
      Do you agree with its answer? */

title "High cholesterol by age group";
proc freq data=work.heart_risk;
  tables age_group * high_chol / nocol nopercent;
run;

title "Cholesterol by age group";
proc sgplot data=work.heart_risk;
  vbox Cholesterol / category=age_group;
  yaxis label="Cholesterol (mg/dL)";
  xaxis label="Age at start of study";
run;