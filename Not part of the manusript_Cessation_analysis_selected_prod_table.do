* ARTICLE: THE IMPACT OF TOBACCO CESSATION ON BUCCAL MUCOSA CANCER RISK: A MULTI-CENTRE CASE-CONTROL STUDY IN INDIA *

/*
DESCRIPTION OF FILE
This file consists of the analysis of cessation of individual chewing and smoking tobacco products and the risk of BMC, when compared with current users.
*/

* VARIABLE GENERATION *

*** generating cessation duration variable for chewing tobacco products
gen Incl_BLQT_age_ces = Age- Incl_BLQT_age_at_stop
gen Incl_TQ_age_ces = Age- Incl_TQ_age_at_stop
gen Incl_Gutkha_age_ces = Age- Incl_Gutkha_age_at_stop
gen Incl_Mawa_age_ces = Age- Incl_Mawa_age_at_stop
gen Incl_Mishri_age_ces = Age- Incl_Mishri_age_at_stop

*Age= Age of the study participants at the time of interview
*Incl_BLQT_age_at_stop= Betel Leaf with Quid and Tobacco (Age at cessation of consumption)
*Incl_TQ_age_at_stop= Tobacco with Quid or Tobacco with lime - khaini (Age at cessation of consumption)
*Incl_CTP_age_at_stop= Commercial Tobacco Product - Pan masala (Age at cessation of consumption)
*Incl_Gutkha_age_at_stop= Gutkha (Age at cessation of consumption)
*Incl_Mawa_age_at_stop= Mawa (Age at cessation of consumption)
*Incl_Mishri_age_at_stop= Mishri (Age at cessation of consumption)

*** generating cessation duration variable for smoking tobacco products
gen Incl_Cig_smoke_age_ces = Age- Incl_Cig_smoke_age_at_stop
gen Incl_Bidi_smoke_age_ces = Age- Incl_Bidi_smoke_age_at_stop

*Incl_Cig_age_at_stop= Cigarette (Age at cessation of consumption)
*Incl_Bidi_age_at_stop= Bidi (Age at cessation of consumption)

*SMOKING*

*** cessation duration categories for individual smoking tobacco products (current, former and never)
recode Incl_BLQT_age_ces(min/0=0 "current")(1/max=1 "Former"), gen(BLQT_tob_cessation_cat_5)
replace BLQT_tob_cessation_cat_5=2 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define BLQT_tob_cessation_cat_5 2 "Never",modify

recode Incl_TQ_age_ces(min/0=0 "current")(1/max=1 "Former"), gen(TQ_tob_cessation_cat_5)
replace TQ_tob_cessation_cat_5=2 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define TQ_tob_cessation_cat_5 2 "Never",modify

recode Incl_Gutkha_age_ces(min/0=0 "current")(1/max=1 "Former"), gen(Gutka_tob_cessation_cat_5)
replace Gutka_tob_cessation_cat_5=2 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define Gutka_tob_cessation_cat_5 2 "Never",modify

recode Incl_Mawa_age_ces(min/0=0 "current")(1/max=1 "Former"), gen(Mawa_tob_cessation_cat_5)
replace Mawa_tob_cessation_cat_5=2 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define Mawa_tob_cessation_cat_5 2 "Never",modify

recode Incl_Mishri_age_ces(min/0=0 "current")(1/max=1 "Former"), gen(Mishri_tob_cessation_cat_5)
replace Mishri_tob_cessation_cat_5=2 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define Mishri_tob_cessation_cat_5 2 "Never",modify

*CHEWING*

*** cessation duration categories for individual chewing tobacco products (current, former and never)
recode Incl_Cig_smoke_age_ces(min/0=0 "current")(1/max=1 "Former"), gen(Cig_tob_cessation_cat_5)
replace Cig_tob_cessation_cat_5=2 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define Cig_tob_cessation_cat_5 2 "Never",modify

recode Incl_Bidi_smoke_age_ces(min/0=0 "current")(1/max=1 "Former"), gen(Bidi_tob_cessation_cat_5)
replace Bidi_tob_cessation_cat_5=2 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define Bidi_tob_cessation_cat_5 2 "Never",modify

* ANALYSIS * 

**** Final model after adjusting for confounders
tab BLQT_tob_cessation_cat_5 case_control, m
xi:logistic case_control ib0.BLQT_tob_cessation_cat_5 Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab TQ_tob_cessation_cat_5 case_control, m
xi:logistic case_control ib0.TQ_tob_cessation_cat_5 Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Gutka_tob_cessation_cat_5 case_control, m
xi:logistic case_control ib0.Gutka_tob_cessation_cat_5 Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Mawa_tob_cessation_cat_5 case_control, m
xi:logistic case_control ib0.Mawa_tob_cessation_cat_5 Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Mishri_tob_cessation_cat_5 case_control, m
xi:logistic case_control ib0.Mishri_tob_cessation_cat_5 Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Cig_tob_cessation_cat_5 case_control, m
xi:logistic case_control ib0.Cig_tob_cessation_cat_5 Age Gender max_chew_dur_0 max_smoke_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Bidi_tob_cessation_cat_5 case_control, m
xi:logistic case_control ib0.Bidi_tob_cessation_cat_5 Age Gender max_chew_dur_0 max_smoke_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0




