* ARTICLE: THE IMPACT OF TOBACCO CESSATION ON BUCCAL MUCOSA CANCER RISK: A MULTI-CENTRE CASE-CONTROL STUDY IN INDIA *

/*
DESCRIPTION OF FILE
(Figure 1 a and b) This file consists of the analysis conducted to generate the Floating Absolute Risks (FARs) for the cessation of overall chewing and smoking tobacco and BMC, when compared with current users
*/

* VARIABLE GENERATION *

*** generating cessation duration variable for any smoking tobacco
gen Any_tobacco_chewing_age_ces= Age - Any_tobacco_chewing_age_at_stop
*Any_tobacco_chewing_age_at_stop = Age of the participant when quit chewing

*** generating cessation duration variable for any smoking tobacco
gen Any_smoke_age_ces = Age - Any_smoke_age_at_stop
*Any_smoke_age_at_stop = Age of the participant when quit smoking

*** cessation duration categories for any tobacco smoking
recode Any_smoke_age_ces(min/0=0 "current")(1/4=1 "<5 years")(5/9=2 "5-<10 years")(10/max=3 ">=10 years"), gen(smk_tob_cessation_cat_5)
replace smk_tob_cessation_cat_5=4 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define smk_tob_cessation_cat_5 4 "Never",modify

*** cessation duration categories for any tobacco chewing
recode Any_tobacco_chewing_age_ces (min/0=0 "current")(1/4=1 "<5 years")(5/9=2 "5-<10 years")(10/max=3 ">=10 years"), gen(chew_tob_cessation_cat_5)
replace chew_tob_cessation_cat_5=4 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define chew_tob_cessation_cat_5 4 "Never",modify



* ANALYSIS * 

**** Final model after adjusting for confounders
tab chew_tob_cessation_cat_5 case_control, m
xi:logistic case_control ib0.chew_tob_cessation_cat_5 Age Gender max_smoke_dur_0 ib1.any_fruit_per_day_miss ib1.any_veg_per_day_miss ib1.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0
tab smk_tob_cessation_cat_5 case_control, m
xi:logistic case_control ib0.smk_tob_cessation_cat_5 Age Gender max_chew_dur_0 ib1.any_fruit_per_day_miss ib1.any_veg_per_day_miss ib1.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0 

*** For calculating floating absolute risks (FAR)
fvfar, floatvar( smk_tob_cessation_cat_5 ) nofreq
fvfar, floatvar( chew_tob_cessation_cat_5 ) nofreq
