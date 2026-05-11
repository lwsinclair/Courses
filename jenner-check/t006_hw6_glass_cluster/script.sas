/* Adapted from HW6 (Exercise 1a) — hierarchical clustering on glass oxides. */
/* Original by Ishita Singh, STAT 448 (UIUC). */
/* Original path /home/u64311722/glass-1.data rewritten to bundle-relative */
/* ./input/glass-1.data with 30 representative rows from the UCI glass dataset. */

data glassid;
	infile './input/glass-1.data' dlm=',' missover;
	input id RI Na Mg Al Si K Ca Ba Fe type;
	groupedtype = "buildingwindow";
	if type in(3,4) then groupedtype="vehiclewindow";
	if type = 5 then groupedtype="containers";
    if type = 6 then groupedtype="tableware";
	if type = 7 then groupedtype="headlamps";
	drop id type;
run;


/*EXERCISE 1a*/

ods text="Exercise 1a";
proc cluster data=glassid method=average std ccc pseudo print=15 outtree=glassavg;
    var Na Mg Al Si K Ca Ba Fe;
    copy RI groupedtype;
run;

ods text="Average linkage on the standardized oxide levels produces a clustering history with CCC, Pseudo F, and Pseudo T-squared statistics for choosing the number of clusters.";
