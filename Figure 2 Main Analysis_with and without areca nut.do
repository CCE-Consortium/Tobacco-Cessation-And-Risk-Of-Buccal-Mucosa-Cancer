* ARTICLE: THE IMPACT OF TOBACCO CESSATION ON BUCCAL MUCOSA CANCER RISK: A MULTI-CENTRE CASE-CONTROL STUDY IN INDIA *

/*
DESCRIPTION OF FILE
(Figure 2) This file consists of the analysis of cessation of chewing tobacco with and without areca and the risk of BMC, and generating Floating Absolute Risks (FARs), when compared with current chewers without areca nut.
*/

* VARIABLE GENERATION *

**** Generating a common yes or no variable for chewing tobacco products consumed with areca nut
gen with_areca_YN=0 if Tobacco_chewing_YN!=.
*with_areca_YN= Consumption of tobacco with areca nut - Yes (1) or No (0)
*Tobacco_chewing_YN= Whether the study participant has ever chewed  tobacco or tobacco products regularly - - Yes (1) or No (0)

replace with_areca_YN=1 if Tobacco_chewing_YN==1 & (Incl_BLQT_YN==1 | Incl_Gutkha_YN==1 | Incl_Manipuri_YN==1| Incl_Mawa_YN==1 | Incl_Dohra_YN==1| Incl_Kharra_YN==1) & (Incl_TQ_YN!=1 & Incl_CTP_YN!=1 & Incl_Gudakhu_YN!=1 & Incl_Gul_YN!=1& Incl_Khiwam_YN!=1 & Incl_Mishri_YN!=1 & Incl_snuff_YN!=1 & Incl_Toothpowder_YN!=1 & Incl_Toothpaste_YN!=1 & Incl_Tuibur_YN!=1 & Incl_Zarda_YN!=1)
*Incl_BLQT_YN= Betel Leaf with Quid and Tobacco (Yes or No)
*Incl_TQ_YN= Tobacco with Quid or Tobacco with lime - khaini (Yes or No)
*Incl_CTP_YN= Commercial Tobacco Product - Pan masala (Yes or No)
*Incl_Dohra_YN= Dohra (Yes or No)
*Incl_Gudakhu_YN= Gudakhu (Yes or No)
*Incl_Gul_YN= Gul (Yes or No)
*Incl_Gutkha_YN= Gutkha (Yes or No)
*Incl_Kharra_YN= Kharra (Yes or No)
*Incl_Khiwam_YN= Khiwam (Yes or No)
*Incl_Manipuri_YN= Manipuri (Yes or No)
*Incl_Mawa_YN= Mawa (Yes or No)
*Incl_Mishri_YN= Mishri (Yes or No)
*Incl_snuff_YN=	Snuff (Yes or No)
*Incl_Toothpowder_YN= Tooth powder that contains tobacco (Yes or No)
*Incl_Toothpaste_YN= Tooth paste that contains tobacco (Yes or No)
*Incl_Zarda_YN=	Zarda (Yes or No)

**** Generating a common age at cessation variable for chewing tobacco products consumed with areca

egen with_areca_age_at_stop=rmax( Incl_Gutkha_age_at_stop Incl_BLQT_age_at_stop Incl_Mawa_age_at_stop Incl_Dohra_age_at_stop Incl_Kharra_age_at_stop Incl_Manipuri_age_at_stop) if with_areca_YN==1

*Incl_BLQT_age_at_stop= Betel Leaf with Quid and Tobacco (Age at cessation of consumption)
*Incl_TQ_age_at_stop= Tobacco with Quid or Tobacco with lime - khaini (Age at cessation of consumption)
*Incl_CTP_age_at_stop= Commercial Tobacco Product - Pan masala (Age at cessation of consumption)
*Incl_Dohra_age_at_stop= Dohra (Age at cessation of consumption)
*Incl_Gudakhu_age_at_stop= Gudakhu (Age at cessation of consumption)
*Incl_Gul_age_at_stop= Gul (Age at cessation of consumption)
*Incl_Gutkha_age_at_stop= Gutkha (Age at cessation of consumption)
*Incl_Kharra_age_at_stop=	Kharra (Age at cessation of consumption)
*Incl_Khiwam_age_at_stop=	Khiwam (Age at cessation of consumption)
*Incl_Manipuri_age_at_stop= Manipuri (Age at cessation of consumption)
*Incl_Mawa_age_at_stop= Mawa (Age at cessation of consumption)
*Incl_Mishri_age_at_stop= Mishri (Age at cessation of consumption)
*Incl_snuff_age_at_stop=	Snuff (Age at cessation of consumption)
*Incl_Toothpowder_age_at_stop= Tooth powder that contains tobacco (Age at cessation of consumption)
*Incl_Toothpaste_age_at_stop= Tooth paste that contains tobacco (Age at cessation of consumption)
*Incl_Zarda_age_at_stop=	Zarda (Age at cessation of consumption)

gen with_areca_ces= Age- with_areca_age_at_stop if with_areca_YN==1

***** Generating a common yes or no variable for chewing tobacco products consumed with out areca nut

gen wo_areca_YN=0 if Tobacco_chewing_YN!=.
replace wo_areca_YN=1 if Tobacco_chewing_YN==1 & (Incl_BLQT_YN!=1 & Incl_Gutkha_YN!=1 & Incl_Manipuri_YN!=1 & Incl_Mawa_YN!=1 & Incl_Dohra_YN!=1 & Incl_Kharra_YN!=1) & (Incl_TQ_YN==1 | Incl_CTP_YN==1 | Incl_Gudakhu_YN==1 | Incl_Gul_YN==1 | Incl_Khiwam_YN==1 | Incl_Mishri_YN==1 | Incl_snuff_YN==1 | Incl_Toothpowder_YN==1 | Incl_Toothpaste_YN==1 | Incl_Tuibur_YN==1 | Incl_Zarda_YN==1)

**** Generating a common age at cessation variable for chewing tobacco products consumed with out areca

egen wo_areca_age_at_stop=rmax( Incl_TQ_age_at_stop Incl_CTP_age_at_stop Incl_Gudakhu_age_at_stop Incl_Gul_age_at_stop Incl_Khiwam_age_at_stop Incl_Mishri_age_at_stop Incl_snuff_age_at_stop Incl_Toothpowder_age_at_stop Incl_Toothpaste_age_at_stop Incl_Tuibur_age_at_stop Incl_Zarda_age_at_stop ) if wo_areca_YN==1

*Incl_BLQT_age_at_stop= Betel Leaf with Quid and Tobacco (Age at cessation of consumption)
*Incl_TQ_age_at_stop= Tobacco with Quid or Tobacco with lime - khaini (Age at cessation of consumption)
*Incl_CTP_age_at_stop= Commercial Tobacco Product - Pan masala (Age at cessation of consumption)
*Incl_Dohra_age_at_stop= Dohra (Age at cessation of consumption)
*Incl_Gudakhu_age_at_stop= Gudakhu (Age at cessation of consumption)
*Incl_Gul_age_at_stop= Gul (Age at cessation of consumption)
*Incl_Gutkha_age_at_stop= Gutkha (Age at cessation of consumption)
*Incl_Kharra_age_at_stop= Kharra (Age at cessation of consumption)
*Incl_Khiwam_age_at_stop= Khiwam (Age at cessation of consumption)
*Incl_Manipuri_age_at_stop= Manipuri (Age at cessation of consumption)
*Incl_Mawa_age_at_stop= Mawa (Age at cessation of consumption)
*Incl_Mishri_age_at_stop= Mishri (Age at cessation of consumption)
*Incl_snuff_age_at_stop= Snuff (Age at cessation of consumption)
*Incl_Toothpowder_age_at_stop= Tooth powder that contains tobacco (Age at cessation of consumption)
*Incl_Toothpaste_age_at_stop= Tooth paste that contains tobacco (Age at cessation of consumption)
*Incl_Zarda_age_at_stop= Zarda (Age at cessation of consumption)

gen wo_areca_ces= Age- wo_areca_age_at_stop if wo_areca_YN ==1

****Generating categories of cessation - (current, <5 years, 5-<10 years, >=10 years and never) ********

** With areca nut

recode with_areca_ces (min/0=0 "current")(1/4=1 "<5 years")(5/9=2 "5-<10 years")(10/max=3 ">=10 years"), gen(with_areca_ces_dur_cat3)
replace with_areca_ces_dur_cat3=4 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define with_areca_ces_dur_cat3 4 "Never",modify

** Without areca nut

recode wo_areca_ces (min/0=0 "current")(1/4=1 "<5 years")(5/9=2 "5-<10 years")(10/max=3 ">=10 years"), gen(wo_areca_ces_dur_cat3)
replace wo_areca_ces_dur_cat3=4 if Tobacco_chewing_YN==0 & Smoking_YN==0 
label define wo_areca_ces_dur_cat3 4 "Never",modify

*********** Making a combined model for analysis of tobacco with and without areca nut **********

gen areca_ces_combined =.
replace areca_ces_combined = 0 if wo_areca_ces_dur_cat3 == 0
replace areca_ces_combined = 1 if with_areca_ces_dur_cat3 == 0
replace areca_ces_combined = 2 if wo_areca_ces_dur_cat3 == 1
replace areca_ces_combined = 3 if with_areca_ces_dur_cat3 == 1
replace areca_ces_combined = 4 if wo_areca_ces_dur_cat3 == 2
replace areca_ces_combined = 5 if with_areca_ces_dur_cat3 == 2
replace areca_ces_combined = 6 if wo_areca_ces_dur_cat3 == 3
replace areca_ces_combined = 7 if with_areca_ces_dur_cat3 == 3
replace areca_ces_combined = 8 if wo_areca_ces_dur_cat3 == 4
replace areca_ces_combined = 8 if with_areca_ces_dur_cat3 == 4

recode areca_ces_combined (0=0 "Current wo areca")(1=1 "Current with areca")(2=2 "< 5 years wo areca")(3=3 "< 5 years with areca")(4=4 "5-<10 years wo areca")(5=5 "5-<10 years with areca")(6=6 ">=10 years wo areca")(7=7 ">=10 years with areca")(8=8 "Never"), gen ( areca_ces_combined_cat)

xi:logistic case_control ib0.areca_ces_combined_cat Age Gender max_smoke_dur_0 max_chew_dur_0 ib1.any_fruit_per_day_miss ib1.any_veg_per_day_miss ib1.BMI_cat_international_miss edu_5yrs total_alc_gm_day_0

**** For obtaining the floating absolute risks ****

fvfar, floatvar( areca_ces_combined_cat ) nofreq
fvfar, floatvar( areca_ces_combined_cat )


************************************************************


