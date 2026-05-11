/* Adapted from HW1 (Exercises 1, 4) — descriptive stats and correlation */
/* on UCI wheat seeds (Kama / Rosa / Canadian varieties). */
/* Original by Ishita Singh, STAT 448 (UIUC). */
/* Original path /home/u64311722/seeds_dataset.txt rewritten to bundle-relative */
/* ./input/seeds_dataset.txt with 30 representative rows (10 per variety). */

data seeds;
	infile './input/seeds_dataset.txt' expandtabs;
	input area perimeter compactness length width
		asymmetry groovelength variety $;
	if variety = '1' then variety = 'Kama';
	if variety = '2' then variety = 'Rosa';
 	if variety = '3' then variety = 'Canadian';
run;



/* Exercise 1 */
ods text="Exercise 1a";
title "Basic descriptives for LENGTH";
ods select Moments BasicMeasures;
proc univariate data=seeds;
  var length;
run;
ods text="Seed lengths center around 5.6 with moderate spread.";


ods text="Exercise 1b";
title "Basic descriptives for LENGTH by VARIETY";
ods select Moments BasicMeasures;
proc univariate data=seeds;
  class variety;
  var length;
run;
ods text="Canadian seeds are the shortest, Rosa are the longest, Kama in between.";



/* Exercise 4 */
ods text="Exercise 4a";
title "Correlation analysis for area, compactness, and length";
proc corr data=seeds pearson spearman;
  var area compactness length;
run;
ods text="Area and length are strongly correlated.";


ods text="Exercise 4b";
title "Correlation analysis by variety";
proc sort data=seeds;
  by variety;
run;
proc corr data=seeds pearson spearman;
  by variety;
  var area compactness length;
run;
ods text="Within each variety, area and length move together strongly.";
