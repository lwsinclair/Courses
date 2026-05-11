/* Adapted from HW2 Exercise 1 — skincare serum vs outcome chi-square */
/* Original by Ishita Singh, STAT 448 (UIUC). */
/* Tests whether serum use is associated with skin outcome. */

/* Data for Exercise 1*/
data skincare;
 input outcome $9. serumyn $1. count;
cards;
normal   N 20
normal   Y 12
improved N 32
improved Y 60
; run;



/*Exercise 1a*/
ods text="EXERCISE 1a";
proc freq data=skincare order=data;
  weight count;
  tables serumyn*outcome / expected norow nocol nopercent;
run;

ods text="Since the expected values on the diagonal is more than the observed values & the expected
values are less than the observed values in off diagonal cells, there is an association
between the variables.";



/*Exercise 1b*/
ods text="EXERCISE 1b";
ods select ChiSq CMH;
proc freq data=skincare order=data;
  tables serumyn*outcome / chisq;
  weight count;
run;
ods select all;
ods text="The p value for the chi-sq test < 0.05 so we reject the null hypothesis. Therefore,
there is significant association between both the variables. The p - value for MH test is also
< 0.05 so we again reject the null hypothesis. Therefore, there is a linear trend between
the variables.";



/*Exercise 1c*/
ods text="EXERCISE 1c";
proc freq data=skincare order=data;
  tables serumyn*outcome / riskdiff;
  weight count;
  ods select RiskDiffCol2;
run;
ods text="Since the difference (Row 1 - Row 2) is negative and its 95% CI does not include 0,
serum users (Row 2 = Y) have a significantly higher probability of improved skin.";
