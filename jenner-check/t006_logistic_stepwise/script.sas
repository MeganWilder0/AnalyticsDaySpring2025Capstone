/* Adapted from MeganWilderSpring2025Capstone.sas (PROJECT PART 2, stepwise
   logistic regression, source lines ~1735-1745 for the age_binned recode
   and ~2343-2348 for the model). The original reads capstone.merged2imp (a
   random-imputed version of the private NCVS extract, built from ~34
   already-recoded predictors and a set of categorical CLASS variables with
   reference levels), and fits reported2 with SELECTION=STEPWISE and the
   same SLENTRY/SLSTAY thresholds; age_binned itself is produced from raw
   V3014 by the same if/then bins used in the source. Here `merged2imp` is
   supplied via DATALINES with a representative subset of the numeric
   predictors plus `sex`, and age_binned is derived from V3014 with the
   original's own binning logic (rather than typed in as a literal
   containing a hyphen) so it matches how the source actually produces the
   value. The PROC LOGISTIC CLASS/MODEL statement is unmodified in
   structure and options from the source (only the predictor list is
   shortened to fit a small sample). */

data merged2imp;
	input idper V3014 active_duty occur_mult hit_att famfriend_prob anxious angry
	      depressed vuln sex $ reported2;
	datalines;
1001 55 0 0 1 0 0 0 0 0 Male 0
1002 52 1 0 0 0 0 0 0 0 Female 0
1003 60 1 0 1 1 0 0 1 1 Male 1
1004 32 0 0 1 0 0 1 0 1 Female 0
1005 37 1 0 1 0 1 0 1 1 Male 1
1006 51 0 0 0 0 1 0 0 0 Female 0
1007 39 1 1 1 0 1 1 0 1 Male 1
1008 59 0 0 0 0 1 1 1 0 Female 0
1009 58 1 0 0 0 1 1 1 0 Male 1
1010 28 1 0 1 1 1 0 1 0 Female 1
1011 30 1 1 1 1 0 0 1 0 Male 1
1012 63 0 0 0 0 1 0 1 1 Female 0
1013 53 1 1 0 0 1 1 0 1 Male 1
1014 42 0 1 0 1 0 0 1 0 Female 0
1015 24 1 0 0 1 1 0 0 1 Male 1
1016 66 1 0 0 0 0 0 1 0 Female 0
1017 63 0 0 1 0 1 1 0 0 Male 0
1018 60 1 1 1 1 1 0 0 0 Female 1
1019 19 1 0 0 0 0 0 0 0 Male 0
1020 19 0 1 0 0 1 1 0 0 Female 0
1021 61 1 0 1 1 0 0 0 1 Male 1
1022 37 1 1 1 0 0 0 1 1 Female 1
1023 66 0 0 0 0 1 0 1 0 Male 0
1024 32 1 0 0 1 0 0 0 0 Female 0
1025 63 0 0 1 1 1 0 1 0 Male 1
1026 25 1 0 1 1 1 1 1 1 Female 1
1027 24 0 1 0 0 0 1 0 0 Male 0
1028 52 1 0 0 0 0 0 0 0 Female 0
1029 40 0 0 0 0 1 1 1 0 Male 0
1030 57 1 0 1 1 0 1 1 1 Female 1
;
run;

/* Age - binned */
data merged2imp;
set merged2imp;
	if V3014 < 25 then age_binned = "12-24";
	else if V3014 < 40 then age_binned = "25-39";
	else if V3014 < 62 then age_binned = "40-61";
	else age_binned = .;
run;

/* Running logistic regression with reported vs nonreported crimes as dependent variable and stepwise selection */
proc logistic data = merged2imp plots(only)=roc;
	class age_binned (ref = "40-61") sex / param=ref;
	model reported2 = V3014 active_duty occur_mult hit_att famfriend_prob anxious angry depressed vuln
	age_binned sex / selection=stepwise slentry=0.25 slstay=0.1;
run;
