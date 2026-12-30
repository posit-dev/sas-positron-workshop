/* Lab 5a: Hand your SAS dataset to R and Python
   Run Lab 3 first. This saves its dataset to your workshop folder.

   1. Run the program to save the dataset.
   2. Open r_analysis.R and python_analysis.py.
   3. Run the R file, then the Python file, in the same Positron window.
   4. Compare both sets of percentages with your Lab 4 numbers. */

libname shared "/home/&POSIT_USER/sas-positron-workshop";

data shared.heart_risk;
  set work.heart_risk;
run;
