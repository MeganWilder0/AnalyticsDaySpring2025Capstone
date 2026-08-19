/* Adapted from MeganWilderSpring2025Capstone.sas (PROJECT PART 1: CHI SQUARE TEST).
   Source lines ~1460-1499. The original merges NCVS incident-level extracts
   capstone.ds4/ds5 (external SAS datasets loaded from a private libname, not
   present in this repo) into capstone.merged, then recodes V4399 into
   `reported` and V4529 into `crimetype` before running the chi-square test.
   Here `merged` is supplied directly via DATALINES with a small set of rows
   whose reported/V4529 values match the shape the original script expects,
   so the recode + PROC FREQ logic below is byte-identical to the source. */

data merged;
	input idper V4399 V4529;
	datalines;
1001 1 5
1002 1 12
1003 1 35
1004 2 8
1005 2 40
1006 1 22
1007 2 33
1008 1 15
1009 2 45
1010 1 6
1011 2 19
1012 1 38
1013 1 9
1014 2 31
1015 1 24
1016 2 41
1017 1 3
1018 1 44
1019 2 11
1020 1 36
;
run;

/* Creating binary reported variable */
data merged;
	set merged;
	if V4399 = 1 then reported = "Reported";
	else if V4399 = 2 then reported = "Not Reported";
	else delete;
run;

/* Creating binary variable for crimes against persons vs crimes against property */
data merged;
	set merged;
	if V4529 <= 23 then crimetype = "Property";
	else if V4529 >= 31 then crimetype = "Persons";
	else crimetype = .;
run;

/* Chi-square Test of Independence for crimetype vs reported */
PROC FREQ data=merged;
tables crimetype*reported / chisq relrisk expected cellchi2 or;
RUN;
