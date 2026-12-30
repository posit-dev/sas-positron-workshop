/* Lab 5a: Hand your SAS dataset to R or Python
   Run Lab 3 first. This saves its dataset to your home folder.

   1. Run the program to save the dataset.
   2. Open this lab's R or Python file. Try the one you don't usually use.
   3. Run it in the same Positron window and compare your Lab 4 numbers. */

libname shared "/home/&POSIT_USER/sas-positron-workshop";

data shared.heart_risk;
  set work.heart_risk;
run;
