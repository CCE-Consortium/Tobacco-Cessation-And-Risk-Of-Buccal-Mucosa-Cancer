* ARTICLE: THE IMPACT OF TOBACCO CESSATION ON BUCCAL MUCOSA CANCER RISK: A MULTI-CENTRE CASE-CONTROL STUDY IN INDIA *

/*
DESCRIPTION OF FILE
This file consists of the analysis of individual chewing and smoking tobacco products and the risk of BMC, when compared with current users.
*/


* ANALYSIS * 

**** Final model after adjusting for confounders where the reference group is now the Ever-users of each tobacco product

* CHEWING *

tab Tobacco_chewing_YN case_control, m
xi:logistic case_control ib1.Tobacco_chewing_YN Age Gender max_smoke_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Incl_BLQT_YN case_control, m
xi:logistic case_control ib1.Incl_BLQT_YN Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Incl_TQ_YN case_control, m
xi:logistic case_control ib1.Incl_TQ_YN Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Incl_Gutkha_YN case_control, m
xi:logistic case_control ib1.Incl_Gutkha_YN Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Incl_Mawa_YN case_control, m
xi:logistic case_control ib1.Incl_Mawa_YN Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Incl_Mishri_YN case_control, m
xi:logistic case_control ib1.Incl_Mishri_YN Age Gender max_smoke_dur_0 max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0


* SMOKING *

tab Smoking_YN case_control, m
xi:logistic case_control ib1.Smoking_YN Age Gender max_chew_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Incl_Cig_smoking_YN case_control, m
xi:logistic case_control ib1.Incl_Cig_smoking_YN Age Gender max_chew_dur_0 max_smoke_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

tab Incl_Bidi_smoking_YN case_control, m
xi:logistic case_control ib1.Incl_Bidi_smoking_YN Age Gender max_chew_dur_0 max_smoke_dur_0 i.any_fruit_per_day_miss i.any_veg_per_day_miss i.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0




