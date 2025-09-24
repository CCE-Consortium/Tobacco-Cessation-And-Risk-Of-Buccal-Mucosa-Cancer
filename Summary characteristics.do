* ARTICLE: THE IMPACT OF TOBACCO CESSATION ON BUCCAL MUCOSA CANCER RISK: A MULTI-CENTRE CASE-CONTROL STUDY IN INDIA *

********* Selected characteristics of study participants *********

***** Age of the study participants as continuous, (for obtaining mean and S.D)
** case_control = binary variable for cases and controls

ttest Age, by(case_control)

**** For Age in categories
tab age_cat case_control, m chi col

**** For gender (male/female) in categories
tab Gender case_control, m chi col

**** For education (> 5 years, < 5 years of education) in categories
tab edu_5yrs case_control, m chi col

****** Current residential zone of the study participants (West, North, South, East and North-East)
tab Cur_res_Zone case_control, m chi col

******* Alcohol consumption as continuous
*** Alcohol_YN = Alcohol yes (1) or no (0)
sum total_alc_gm_day_0 if case_control==0 & Alcohol_YN ==1
sum total_alc_gm_day_0 if case_control==1 & Alcohol_YN ==1

***** Alcohol consumption as continuous
ttest total_alc_gm_day_0 if Alcohol_YN ==1, by(case_control)

***** Body mass index in categories *****
tab BMI_cat_international_miss case_control, m chi col

**** Maximum duration of tobacco chewing as continous  
ttest Any_tobacco_chewing_duration, by(case_control)

**** Maximum duration of tobacco smoking as continous  
ttest Any_smoke_duration, by(case_control)

****** Frequency of fruit intake per week in categories
tab any_fruit_per_day_miss case_control, chi col m

****** Frequency of vegetables intake per week in categories
tab any_veg_per_day_miss case_control, chi col m


