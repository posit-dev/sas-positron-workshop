/* Lab 2: Explore SAS data
   1. Run the program for a quick summary of the heart study data.
   2. In the Data Connections pane, open SASHELP, then open HEART
      in the Data Explorer.
   3. Look at the summary panel. How many Cholesterol values are missing?
   4. Filter Cholesterol to 240 or more. How many rows are left?
   5. Choose Convert to Code. Positron writes the SAS code for you. */

title "A quick look at sashelp.heart";

proc means data=sashelp.heart n nmiss mean min max maxdec=1;
  var AgeAtStart Cholesterol Systolic;
run;