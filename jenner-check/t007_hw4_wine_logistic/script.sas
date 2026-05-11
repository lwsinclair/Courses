/* Adapted from HW4 (Exercise 1a) — logistic regression of good wines. */
/* Original by Ishita Singh, STAT 448 (UIUC). */
/* Original path /home/u64311722/red_wine.csv rewritten to bundle-relative */
/* ./input/red_wine.csv with 60 representative rows from the UCI red wine dataset. */

data redwine;
	infile './input/red_wine.csv' dlm=';' expandtabs firstobs=2;
	input fixed_acidity	volatile_acidity citric_acid residual_sugar	chlorides
	free_sulfur_dioxide total_sulfur_dioxide density pH sulphates alcohol quality;
	good_wine = quality>=7;
	below_avg_wine= quality<=5;
	drop quality;
run;



/*Exercise 1a*/
ods text="Exercise 1a";
proc logistic data=redwine descending;
  model good_wine =
        fixed_acidity volatile_acidity citric_acid residual_sugar chlorides
        free_sulfur_dioxide total_sulfur_dioxide density pH sulphates alcohol;
  ods select OddsRatios ParameterEstimates GlobalTests Type3 ModelInfo FitStatistics;
run;
ods text="The global tests show the model is significant. Higher alcohol and sulphates increase the odds of a wine being rated good; higher volatile acidity decreases the odds.";
