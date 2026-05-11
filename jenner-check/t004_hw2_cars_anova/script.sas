/* Adapted from HW2 (Exercise 3) — one-way ANOVA of MPG by origin. */
/* Original by Ishita Singh, STAT 448 (UIUC). */
/* Original path /home/u64311722/auto-mpg.txt rewritten to bundle-relative */
/* ./input/auto-mpg.txt with 60 representative rows from the UCI auto-mpg dataset. */

/*Data for Exercises 2, 3, and 4*/
data cars;
	infile './input/auto-mpg.txt' expandtabs;
	input mpg cylinders displacement horsepower weight acceleration model_year origin car_name & $100.;
	format mpg_cat $20.;
	if horsepower=. then delete;
	mpg_cat='inefficient';
	if 20<mpg<=26 then mpg_cat='average';
	if mpg>26 then mpg_cat='efficient';
	originname='Europe';
	if origin=1 then originname='US';
	if origin=3 then originname='Japan';
	drop cylinders displacement weight acceleration model_year origin car_name;
run;



/*Exercise 3a*/
ods text="EXERCISE 3a";
proc anova data=cars;
  class originname;
  model mpg = originname;
  means originname / hovtest cldiff;
run;
ods text="One-way ANOVA of mpg by originname is highly significant.";



/*Exercise 3b*/
ods text="EXERCISE 3b";
proc anova data=cars;
  class originname;
  model mpg = originname;
  means originname / tukey;
run;
ods text="All CIs exclude 0, so all three origins differ significantly.";
