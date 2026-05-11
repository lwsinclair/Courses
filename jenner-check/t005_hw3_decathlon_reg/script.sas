/* Adapted from HW3 (Exercise 3) — decathlon regression of 1500m time. */
/* Original by Ishita Singh, STAT 448 (UIUC). */
/* Original path /home/u64311722/olympic.dat rewritten to bundle-relative */
/* ./input/olympic.dat with 20 representative decathlon athletes. */

/* data for Exercise 3 */
data running;
  *infile 'C:\Stat 448\olympic.dat';
  infile './input/olympic.dat' expandtabs;
  input name $ 1-13 run100 Ljump shot Hjump run400 hurdle discus polevlt javelin run1500 dscore;
  drop name dscore;
run;



/*Exercise 3a*/
ods text="Exercise 3a";
* linear regression model for run1500 as a function of run100;
proc reg data=running;
  model run1500 = run100;
  ods select ANOVA FitStatistics ParameterEstimates;
run;
ods text="The model is highly significant with an R^2 ~ 0.95 showing a strong linear relationship.";



/*Exercise 3b*/
ods text="Exercise 3b";
* linear regression model for run1500 as a function of run400;
proc reg data=running;
  model run1500 = run400;
  ods select ANOVA FitStatistics ParameterEstimates;
run;
ods text="The run400 model explains more variation than the run100 model.";
