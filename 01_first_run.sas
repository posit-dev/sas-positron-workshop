/* Lab 1: Run SAS in Positron
   The code is ready to go. Your job is to run it and see what Positron does.

   1. Run the program. Find the log in the Console and the table in the Viewer.
   2. Break it on purpose: delete the semicolon at the end of the
      "proc print" line and run it again.
   3. Read the error in the Console, then click Fix below it.
   4. Read what Posit Assistant suggests, apply it, and run the program again. */

title "Hello from SAS";

proc print data=sashelp.class(obs=5);
run;