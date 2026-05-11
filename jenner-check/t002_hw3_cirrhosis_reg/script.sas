/* Adapted from HW3 Exercise 2 — log(cirrhosis deaths) vs alcohol consumption */
/* Original by Ishita Singh, STAT 448 (UIUC). */
/* Linear regression on log-transformed mortality data, with Cook's distance */
/* diagnostics to identify France as an influential point. */

/* data for Exercise 2 */
/* based on data from Chapter 6 of A Handbook of Statistical Analyses Using SAS, Third Edition */
data drinking;
 input country $ 1-12 alcohol cirrhosis;
cards;
France        24.7  46.1
Italy         15.2  23.6
W.Germany     12.3  23.7
Austria       10.9   7.0
Belgium       10.8  12.3
USA            9.9  14.2
Canada         8.3   7.4
E&W            7.2   3.0
Sweden         6.6   7.2
Japan          5.8  10.6
Netherlands    5.7   3.7
Ireland        5.6   3.4
Norway         4.2   4.3
Finland        3.9   3.6
Israel         3.1   5.4
;
data logdrinking;
	set drinking;
	logcir = log(cirrhosis);
	drop cirrhosis;
run;



/*Exercise 2a*/
ods text="Exercise 2a";
proc reg data=logdrinking;
  model logcir = alcohol;
  ods select ANOVA FitStatistics ParameterEstimates;
run;
ods text="Cook's distance is huge as seen in the diagnostic plot which shows the presence of
influential points.";

* Cook distances to identify highly influential points;
proc reg data=logdrinking noprint;
	model logcir = alcohol;
	output out=diagnostics cookd= cd;
run;
proc print data=diagnostics;
run;


* points with Cook distance greater than 1;
proc print data=diagnostics;
	where cd > 1;
run;
ods text="France has a really high cook's distance. Therefore, it is a highly influential point.";


* fit using output data set and removing influential point;
proc reg data=diagnostics;
	model logcir = alcohol;
	where cd < 1;
	ods select ANOVA FitStatistics ParameterEstimates;
run;
ods text="The diagnostic plots look correct after removing the influential point.";
