/* Adapted from MeganWilderSpring2025Capstone.sas (PROJECT PART 2, income and
   age recoding, source lines ~1720-1745). The original reads
   capstone.merged2 (subset of the merged NCVS extract, built from private
   libname-backed datasets not present in this repo) and bins SC214A into a
   household-income bracket and V3014 into an age bracket. Here `merged2` is
   supplied directly via DATALINES with the same SC214A/V3014 shape, and the
   binning + PROC SGPLOT statements below are unmodified from the source. */

data merged2;
	input idper SC214A V3014;
	datalines;
1001 3 19
1002 8 27
1003 14 45
1004 17 61
1005 5 22
1006 11 33
1007 16 58
1008 2 15
1009 9 41
1010 15 66
1011 7 29
1012 18 50
1013 4 21
1014 12 36
1015 6 24
1016 13 44
1017 1 17
1018 16 55
1019 10 38
1020 17 70
;
run;

/* Household income - binned using estimations of 2021 US tax brackets */
data merged2;
set merged2;
	if SC214A < 6 then income = "<15,000";
	else if SC214A < 13 then income = "15,000-49,999";
	else if SC214A < 16 then income = "50,000-99,999";
	else if SC214A >= 16 then income = ">100,000";
	else SC214A = .;
run;

proc sgplot data=merged2;
	vbar income;
run;

/* Age - binned */
data merged2;
set merged2;
	if V3014 < 25 then age_binned = "12-24";
	else if V3014 < 40 then age_binned = "25-39";
	else if V3014 < 62 then age_binned = "40-61";
	else age_binned = .;
run;

proc sgplot data=merged2;
	vbar age_binned;
run;
