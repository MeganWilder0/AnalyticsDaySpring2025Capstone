/* Adapted from MeganWilderSpring2025Capstone.sas (PROJECT PART 1, report-reason
   bar charts, source lines ~1474-1596). The original reads capstone.merged
   (built by merging private NCVS extracts capstone.ds4/ds5 via an external
   libname not present in this repo) and recodes V4529 into `crimetype` and
   V4437 into `report_reason` before plotting. Here `merged` is supplied
   directly via DATALINES with the same V4529/V4437 shape, and the recode +
   PROC SGPLOT statements below are unmodified from the source. */

data merged;
	input idper V4529 V4437;
	datalines;
1001 5 1
1002 12 3
1003 35 6
1004 8 9
1005 40 1
1006 22 5
1007 33 6
1008 15 10
1009 45 3
1010 6 2
1011 19 7
1012 38 1
1013 9 4
1014 31 6
1015 24 5
1016 41 9
1017 3 1
1018 44 8
1019 11 2
1020 36 1
;
run;

/* Creating variable for crimes against persons vs crimes against property */
data merged;
	set merged;
	if V4529 <= 20 then crimetype3 = "Property w/out personal";
	else if V4529 <= 30 then crimetype3 = "Property w/ personal";
	else if V4529 >= 31 then crimetype3 = "Persons";
	else crimetype3 = .;
run;

data merged;
	set merged;
	if V4529 <= 23 then crimetype = "Property";
	else if V4529 >= 31 then crimetype = "Persons";
	else crimetype = .;
run;

/* Create labeled variable Report Reason for V4437 */
data mergedreport2; *Narrowed down for plots;
	set merged;
	if V4437 = 1 then report_reason = "Stop Incident";
	else if V4437 = 2 then report_reason = "Other";
	else if V4437 = 3 then report_reason = "Financial";
	else if V4437 = 4 then report_reason = "Financial";
	else if V4437 = 5 then report_reason = "Prevent Crimes";
	else if V4437 = 6 then report_reason = "Catch Offender";
	else if V4437 = 7 then report_reason = "Catch Offender";
	else if V4437 = 8 then report_reason = "Catch Offender";
	else if V4437 = 9 then report_reason = "Improve Police Surv";
	else if V4437 = 10 then report_reason = "Duty to Tell";
	else if V4437 < 15 then report_reason = "Other";
	else delete;
run;

/* Creating bar chart for report reason by crimetype */
proc sgplot data=mergedreport2;
styleattrs datacolors = (lilac bigb);
vbar report_reason / group = crimetype;
run;
