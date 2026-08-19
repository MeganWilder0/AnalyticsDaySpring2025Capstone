/* Adapted from MeganWilderSpring2025Capstone.sas (PROJECT PART 2, missing-data
   diagnostics, source lines ~1804-2249). The original reads capstone.merged2
   (private NCVS extract, external libname not present in this repo), recodes
   dozens of raw NCVS item codes (V3086, V3087, V4016, ... V4485) into binary
   0/1 analysis variables, then runs PROC MEANS N NMISS over the resulting
   variable list to check completeness before imputation. Here `merged2` is
   supplied via DATALINES with the same raw-variable shape (including some
   sentinel/missing codes, matching the original data's mix), and the recode
   chain + PROC MEANS statement below are unmodified from the source. */

data merged2;
	input idper V3014 V3086 V3087 V4016 V4025 V4041C V4060 V4062 V4064 V4111 V4127
	      V4139 V4140B2 V4140B4 V4140B5 V4140B6 V4140B7 V4140B8 V4140B9 V4140B10
	      V4140B12 V4140B21 V4140B22 V4140B23 V4140B24 V4140B25 V4140B26 V4140B27
	      V4140B28 V4142 V4175 V4184 V4194 V4203 V4210 V4234 V4244 V4245 V4479 V4485;
	datalines;
1001 19 1 1 1 1 1 1 2 2 0 1 1 1 2 1 2 1 2 1 1 2 2 2 1 2 1 1 2 1 1 2 1 2 1 2 1 2 1 1 1
1002 27 2 4 2 2 2 2 1 1 1 2 2 2 1 2 1 2 1 2 2 1 1 1 2 1 2 2 1 2 2 1 2 1 2 1 2 1 8 2 2
1003 45 4 1 3 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9 9
1004 61 1 2 1 1 2 1 2 2 1 1 2 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 1 2
1005 22 2 1 30 2 1 2 1 1 0 2 1 2 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 12 2 1 1 2 2 1
1006 33 5 3 1 1 1 1 2 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 3 1 1 1 1
1007 58 1 1 2 2 2 2 1 1 0 2 2 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 6 2 1 2 1 2 2
1008 15 2 4 5 1 2 1 2 2 1 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 20 1 2 2 1 1
1009 41 1 1 1 1 1 1 2 2 0 1 1 1 2 1 2 1 2 1 1 2 2 2 1 2 1 1 2 1 1 2 1 2 1 2 1 2 1 1 1
1010 66 2 2 2 2 2 2 1 1 1 2 2 2 1 2 1 2 1 2 2 1 1 1 2 1 2 2 1 2 2 1 2 1 2 1 2 1 8 2 2
;
run;

/* Transgender status */
data merged2;
set merged2;
	if V3086 < 3 then transgender = 0;
	else if V3086 < 5 then transgender = 1; * Yes or other;
	else transgender = .;
run;

/* Ever served in active duty? */
data merged2;
set merged2;
	if V3087 = 1 then active_duty = 0;
	else if V3087 < 5 then active_duty = 1;
	else active_duty = .;
run;

/* US Citizenship status */
data merged2;
set merged2;
	if V4025 < 5 then cit_stat = 1;
	if V4025 = 5 then cit_stat = 0;
	else cit_stat = .;
run;

/* Incident occur more than once in last 6 months? */
data merged2;
set merged2;
	if V4016 = 1 then occur_mult = 0;
	else if V4016 < 31 then occur_mult = 1;
	else occur_mult =.;
run;

/* Did offender have a right to be at the location of the incident? */
data merged2;
set merged2;
	if V4025 = 1 then off_right_loc = 1;
	else if V4025 = 2 then off_right_loc = 0;
	else off_right_loc = .;
run;

/* Was the area of the incident open to the public? */
data merged2;
set merged2;
	if V4041C = 1 then pub_loc = 1;
	else if V4041C = 2 then pub_loc = 0;
	else pub_loc = .;
run;

/* Did the offender hit or attack you? */
data merged2;
set merged2;
	if V4060 = 1 then hit_att = 1;
	else if V4060 = 2 then hit_att = 0;
	else hit_att = .;
run;

/* Did the offender TRY to hit/attack you? */
data merged2;
set merged2;
	if V4062 = 1 then try_hit_att = 1;
	else if V4062 = 2 then try_hit_att = 0;
	else try_hit_att = .;
run;

/* Did the offender THREATEN to hit/attack you? */
data merged2;
set merged2;
	if V4064 = 1 then threat_hit_att = 1;
	else if V4064 = 2 then threat_hit_att = 0;
	else threat_hit_att = .;
run;

/* Injured? */
data merged2;
set merged2;
	if V4111 = 0 then injured = 0;
	else if V4111 = 1 then injured = 1;
	else injured = .;
run;

/* Received medical care for injuries? */
data merged2;
set merged2;
	if V4127 = 1 then med_care = 1;
	else if V4127 = 2 then med_care = 0;
	else med_care = .;
run;

/* At time of incident, were you covered by medical insurance or eligible for other benefits? */
data merged2;
set merged2;
	if V4139 = 1 then insured = 1;
	else if V4139 = 2 then insured = 0;
	else insured = .;
run;

/* Did being a victim lead to problems with work/school? */
data merged2;
set merged2;
	if V4140B2 = 1 then work_prob = 1;
	else if V4140B2 = 2 then work_prob = 0;
	else work_prob = .;
run;

/* Did being a victim lead to problems with family/friends? */
data merged2;
set merged2;
	if V4140B2 = 1 then famfriend_prob = 1;
	else if V4140B2 = 2 then famfriend_prob = 0;
	else famfriend_prob = .;
run;

/* Did being a victim make you worried/anxious? */
data merged2;
set merged2;
	if V4140B4 = 1 then anxious = 1;
	else if V4140B4 = 2 then anxious = 0;
	else anxious = .;
run;

/* Did being a victim make you angry? */
data merged2;
set merged2;
	if V4140B5 = 1 then angry = 1;
	else if V4140B5 = 2 then angry = 0;
	else angry = .;
run;

/* Did being a victim make you sad/depressed? */
data merged2;
set merged2;
	if V4140B6 = 1 then depressed = 1;
	else if V4140B6 = 2 then depressed = 0;
	else depressed = .;
run;

/* Did being a victim make you feel vulnerable? */
data merged2;
set merged2;
	if V4140B7 = 1 then vuln = 1;
	else if V4140B7 = 2 then vuln = 0;
	else vuln = .;
run;

/* Did being a victim make you feel violated? */
data merged2;
set merged2;
	if V4140B8 = 1 then violated = 1;
	else if V4140B8 = 2 then violated = 0;
	else violated = .;
run;

/* Did being a victim make you feel mistrust? */
data merged2;
set merged2;
	if V4140B9 = 1 then mistrust = 1;
	else if V4140B9 = 2 then mistrust = 0;
	else mistrust = .;
run;

/* Did being a victim make you feel unsafe? */
data merged2;
set merged2;
	if V4140B10 = 1 then unsafe = 1;
	else if V4140B10 = 2 then unsafe = 0;
	else unsafe = .;
run;

/* Did you seek any kind of professional help for feelings from being a victim? */
data merged2;
set merged2;
	if V4140B12 = 1 then seek_help = 1;
	else if V4140B12 = 2 then seek_help = 0;
	else seek_help = .;
run;

/* Did being a victim make you experience trouble sleeping for a month or more? */
data merged2;
set merged2;
	if V4140B21 = 1 then sleep_troub = 1;
	else if V4140B21 = 2 then sleep_troub = 0;
	else sleep_troub = .;
run;

/* Did being a victim make you have trouble eating/drinking for a month or more? */
data merged2;
set merged2;
	if V4140B22 = 1 then eat_troub = 1;
	else if V4140B22 = 2 then eat_troub = 0;
	else eat_troub = .;
run;

/* Did being a victim make you experience problems with an upset stomach for a month or more? */
data merged2;
set merged2;
	if V4140B23 = 1 then upset_stom = 1;
	else if V4140B23 = 2 then upset_stom = 0;
	else upset_stom = .;
run;

/* Did being a victim make you feel fatigued for a month or more? */
data merged2;
set merged2;
	if V4140B24 = 1 then fatigue = 1;
	else if V4140B24 = 2 then fatigue = 0;
	else fatigue = .;
run;

/* Did being a victim make you experience high blood pressure for a month or more? */
data merged2;
set merged2;
	if V4140B25 = 1 then highbp = 1;
	else if V4140B25 = 2 then highbp = 0;
	else highbp = .;
run;

/* Did being a victim make you experience muscle tension for a month or more? */
data merged2;
set merged2;
	if V4140B26 = 1 then tension = 1;
	else if V4140B26 = 2 then tension = 0;
	else tension = .;
run;

/* Did being a victim make you experience any other physical problems? */
data merged2;
set merged2;
	if V4140B27 = 1 then phys_prob_oth = 1;
	else if V4140B27 = 2 then phys_prob_oth = 0;
	else phys_prob_oth = .;
run;

/* Did you seek professional/medical help for any physical problems related to being a victim? */
data merged2;
set merged2;
	if V4140B28 = 1 then phys_seek_help = 1;
	else if V4140B28 = 2 then phys_seek_help = 0;
	else phys_seek_help = .;
run;

/* Did you do anything to try protecting yourself during the incident? */
data merged2;
set merged2;
	if V4142 = 1 then prot_action = 1;
	else if V4142 = 2 then prot_action = 0;
	else prot_action = .;
run;

/* Did any of your actions make the situation worse in any way? */
data merged2;
set merged2;
	if V4175 = 1 then action_worse = 1;
	else if V4175 = 2 then action_worse = 0;
	else action_worse = .;
run;

/* Were any other people present besides you or the offender? */
data merged2;
set merged2;
	if V4184 = 1 then other_pres = 1;
	else if V4184 = 2 then other_pres = 0;
	else other_pres = .;
run;

/* Did the actions of others worsen the situation? */
data merged2;
set merged2;
	if V4194 = 1 then other_worse = 1;
	else if V4194 = 2 then other_worse = 0;
	else other_pres = .;
run;

/* Were any other people harmed or threatened besides you? */
data merged2;
set merged2;
	if V4203 = 1 then other_harm = 1;
	else if V4203 = 2 then other_harm = 0;
	else other_harm = .;
run;

/* Do you know any identifying information about the offender(s)? */
data merged2;
set merged2;
	if V4210 = 1 then ident_info = 1;
	else if V4210 = 2 then ident_info = 0;
	else ident_info = .;
run;

/* Was there more than one offender? */
data merged2;
set merged2;
	if V4234 = 1 then mult_off = 0;
	else if V4234 = 2 then mult_off = 1;
	else mult_off = .;
run;

/* Would you have been able to tell police where to find the offender? */
data merged2;
set merged2;
	if V4244 = 1 then off_knew_loc = 1;
	else if V4244 = 2 then off_knew_loc = 0;
	else off_knew_loc = .;
run;

/* Was the offender family other than a spouse? */
data merged2;
set merged2;
	if V4245 < 3  then off_fam = 0;
	else if V4245 < 7 then off_fam = 1;
	else if V4245 < 19 then off_fam = 0;
	else off_fam = .;
run;

/* Was the offender someone you have ever been in a relationship with? */
data merged2;
set merged2;
	if V4245 < 3  then off_rel = 1;
	else if V4245 < 7 then off_rel = 0;
	else if V4245 = 7 then off_rel = 1;
	else if V4245 < 19 then off_rel = 0;
	else off_rel = .;
run;

/* Did you have a job at the time of the incident? */
data merged2;
set merged2;
	if V4479 = 1 then employed = 1;
	else if V4479 = 2 then employed = 0;
	else employed = .;
run;

/* Did you lose time at work due to this incident? */
data merged2;
set merged2;
	if V4485 = 1 then lose_work_time = 1;
	else if V4485 = 2 then lose_work_time = 0;
	else lose_work_time = .;
run;

/* Check how much missing data in variables */
proc means data = merged2 n nmiss;
	var idper V3014 cit_stat transgender active_duty occur_mult off_right_loc
	pub_loc hit_att try_hit_att threat_hit_att injured med_care insured work_prob
	famfriend_prob anxious angry depressed vuln violated mistrust unsafe seek_help
	sleep_troub eat_troub upset_stom fatigue highbp tension phys_prob_oth phys_seek_help
	prot_action action_worse other_pres other_worse other_harm ident_info
	mult_off off_knew_loc off_fam off_rel employed lose_work_time;
run;
