/* Lab 3: Create a dataset and find it in Positron
   This program groups people by age and flags high cholesterol.
   You don't need to know how it works to use it.

   1. Run the program.
   2. Find WORK.HEART_RISK in the Variables pane and open it.
   3. Select the code and ask Posit Assistant: "What does this program do?"

   Extra: ask Posit Assistant to add a column that flags high blood pressure
   (Systolic of 140 or more) to a copy of the dataset named work.heart_bp. */

data work.heart_risk;
  set sashelp.heart;
  where not missing(Cholesterol);

  length age_group $ 5;
  if AgeAtStart < 40 then age_group = "28-39";
  else if AgeAtStart < 50 then age_group = "40-49";
  else age_group = "50-62";

  high_chol = (Cholesterol >= 240);

  keep Sex AgeAtStart age_group Cholesterol high_chol Systolic;
run;

title "First rows of our new dataset";
proc print data=work.heart_risk(obs=5);
run;