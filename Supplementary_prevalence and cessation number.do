* ARTICLE: THE IMPACT OF TOBACCO CESSATION ON BUCCAL MUCOSA CANCER RISK: A MULTI-CENTRE CASE-CONTROL STUDY IN INDIA *

***** Supplementary table 4: Prevalence of users and quitters among different kinds of tobacco products 

*** generating cessation duration variable for any chewing tobacco
gen Any_tobacco_chewing_age_ces = Age - Any_tobacco_chewing_age_at_stop

*Age = Age of the participants at the time of enrolment
*Any_tobacco_chewing_age_at_stop = Age of the participant when quit chewing

*** generating cessation duration variable for any smoking tobacco
gen Any_smoke_age_ces = Age - Any_smoke_age_at_stop

*Any_smoke_age_at_stop = Age of the participant when quit smoking

* CHEWING *

*** For total users of any chewing tobacco product (all types, Yes or No) 
tab Tobacco_chewing_YN case_control, m col
***quitters among the users in cases and controls 
tab Tobacco_chewing_YN case_control if Any_tobacco_chewing_age_ces >0 & Any_tobacco_chewing_age_ces !=.

*** For total users of Tobacco with lime among cases and controls (Yes or No)
tab Incl_TQ_YN
tab Incl_TQ_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen TQ_ces=Age-Incl_TQ_age_at_stop if Incl_TQ_YN==1
tab Incl_TQ_YN case_control if TQ_ces>0 & TQ_ces!=.

*** For total users of Gutkha among cases and controls (Yes or No)
tab Incl_Gutkha_YN
tab Incl_Gutkha_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen Gutkha_ces=Age-Incl_Gutkha_age_at_stop if Incl_Gutkha_YN==1
tab Incl_Gutkha_YN case_control if Gutkha_ces>0 & Gutkha_ces!=.

*** For total users of Betel quid with tobacco among cases and controls (Yes or No)
tab Incl_BLQT_YN
tab Incl_BLQT_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen BLQT_ces=Age-Incl_BLQT_age_at_stop if Incl_BLQT_YN==1
tab Incl_BLQT_YN case_control if BLQT_ces>0 & BLQT_ces!=.

*** For total users of Mawa among cases and controls (Yes or No)
tab Incl_Mawa_YN
tab Incl_Mawa_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen Mawa_ces=Age-Incl_Mawa_age_at_stop if Incl_Mawa_YN==1
tab Incl_Mawa_YN case_control if Mawa_ces>0 & Mawa_ces!=.

*** For total users of Mishri among cases and controls (Yes or No)
tab Incl_Mishri_YN
tab Incl_Mishri_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen Mishri_ces=Age-Incl_Mishri_age_at_stop if Incl_Mishri_YN==1
tab Incl_Mishri_YN case_control if Mishri_ces>0 & Mishri_ces!=.

*** For total users of Zarda among cases and controls (Yes or No)
tab Incl_Zarda_YN
tab Incl_Zarda_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen Zarda_ces=Age-Incl_Zarda_age_at_stop if Incl_Zarda_YN==1
tab Incl_Zarda_YN case_control if Zarda_ces>0 & Zarda_ces!=.

*** For total users of Gul among cases and controls (Yes or No)
tab Incl_Gul_YN
tab Incl_Gul_YN case_control if Tobacco_chewing_YN==1, m col
gen Gul_ces=Age-Incl_Gul_age_at_stop if Incl_Gul_YN==1
tab Incl_Gul_YN case_control if Gul_ces>0 & Gul_ces!=.

*** For total users of Panmasala: commercially in packets among cases and controls (Yes or No)
tab Incl_CTP_YN
tab Incl_CTP_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen CTP_ces=Age-Incl_CTP_age_at_stop if Incl_CTP_YN==1
tab Incl_CTP_YN case_control if CTP_ces>0 & CTP_ces!=.

*** For total users of Dry Snuff among cases and controls (Yes or No)
tab Incl_snuff_YN
tab Incl_snuff_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen snuff_ces=Age-Incl_snuff_age_at_stop if Incl_snuff_YN==1
tab Incl_snuff_YN case_control if snuff_ces>0 & snuff_ces!=.

*** For total users of Dohra among cases and controls (Yes or No)
tab Incl_Dohra_YN
tab Incl_Dohra_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen Dohra_ces=Age-Incl_Dohra_age_at_stop if Incl_Dohra_YN==1
tab Incl_Dohra_YN case_control if Dohra_ces>0 & Dohra_ces!=.

*** For total users of Kharra among cases and controls (Yes or No)
tab Incl_Kharra_YN
tab Incl_Kharra_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen Kharra_ces=Age-Incl_Kharra_age_at_stop if Incl_Kharra_YN==1
tab Incl_Kharra_YN case_control if Kharra_ces>0 & Kharra_ces!=.

*** For total users of Gudakhu among cases and controls (Yes or No)
tab Incl_Gudakhu_YN
tab Incl_Gudakhu_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen Gudakhu_ces=Age-Incl_Gudakhu_age_at_stop if Incl_Gudakhu_YN==1
tab Incl_Gudakhu_YN case_control if Gudakhu_ces>0 & Gudakhu_ces!=.

*** For total users of Toothpowder/toothpaste with tobacco among cases and controls (Yes or No)
replace Incl_Toothpowder_YN=1 if Incl_Toothpaste_YN==1
tab Incl_Toothpowder_YN
tab Incl_Toothpowder_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen Toothpowder_ces=Age-Incl_Toothpowder_age_at_stop if Incl_Toothpowder_YN==1
gen Toothpaste_ces=Age-Incl_Toothpaste_age_at_stop if Incl_Toothpaste_YN==1
egen Toothpowder_ces_1=rmax(Toothpowder_ces Toothpaste_ces) if Incl_Toothpowder_YN==1
tab Incl_Toothpowder_YN case_control if Toothpowder_ces_1>0 & Toothpowder_ces_1!=.

*** For total users of Kiwam among cases and controls (Yes or No)
tab Incl_Khiwam_YN
tab Incl_Khiwam_YN case_control if Tobacco_chewing_YN==1, m col
***quitters among the users in cases and controls 
gen Khiwam_ces=Age-Incl_Khiwam_age_at_stop if Incl_Khiwam_YN==1
tab Incl_Khiwam_YN case_control if Khiwam_ces>0 & Khiwam_ces!=.

* SMOKING *

*** For total users of any smoking tobacco product (all types, Yes or No)
tab Smoking_YN case_control, m col
***quitters among the users in cases and controls 
tab Smoking_YN case_control if Any_smoke_age_ces >0 & Any_smoke_age_ces !=.

*** For total users of cigarette among cases and controls (Yes or No)
tab Incl_Cig_smoking_YN
tab Incl_Cig_smoking_YN case_control if Smoking_YN==1, m col
***quitters among the users in cases and controls 
gen Cig_smoking_ces=Age-Incl_Cig_smoke_age_at_stop if Incl_Cig_smoking_YN==1
tab Incl_Cig_smoking_YN case_control if Cig_smoking_ces>0 & Cig_smoking_ces!=.

*** For total users of Bidi among cases and controls (Yes or No)
tab Incl_Bidi_smoking_YN
tab Incl_Bidi_smoking_YN case_control if Smoking_YN==1, m col
***quitters among the users in cases and controls 
gen Bidi_smoking_ces=Age-Incl_Bidi_smoke_age_at_stop if Incl_Bidi_smoking_YN==1
tab Incl_Bidi_smoking_YN case_control if Bidi_smoking_ces>0 & Bidi_smoking_ces!=.

*** For total users of Chillum among cases and controls (Yes or No)
tab Incl_Chillum_smoking_YN
tab Incl_Chillum_smoking_YN case_control if Smoking_YN==1, m col
***quitters among the users in cases and controls 
gen Chillum_smoking_ces=Age-Incl_Chillum_smoke_age_at_stop if Incl_Chillum_smoking_YN==1
tab Incl_Chillum_smoking_YN case_control if Chillum_smoking_ces>0 & Chillum_smoking_ces!=.

*** For total users of Hukka among cases and controls (Yes or No)
tab Incl_Hukka_smoking_YN
tab Incl_Hukka_smoking_YN case_control if Smoking_YN==1, m col
***quitters among the users in cases and controls 
gen Hukka_smoking_ces=Age-Incl_Hukka_smoke_age_at_stop if Incl_Hukka_smoking_YN==1
tab Incl_Hukka_smoking_YN case_control if Hukka_smoking_ces>0 & Hukka_smoking_ces!=.

*** For total users of Cigar among cases and controls (Yes or No)
tab Incl_Cigar_smoking_YN
tab Incl_Cigar_smoking_YN case_control if Smoking_YN==1, m col
***quitters among the users in cases and controls 
gen Cigar_smoking_ces=Age-Incl_Cigar_smoke_age_at_stop if Incl_Cigar_smoking_YN==1
tab Incl_Cigar_smoking_YN case_control if Cigar_smoking_ces>0 & Cigar_smoking_ces!=.

*** For total users of Dhuranti among cases and controls (Yes or No)
tab Incl_Dhuranti_smoking_YN
tab Incl_Dhuranti_smoking_YN case_control if Smoking_YN==1, m col
***quitters among the users in cases and controls 
gen Dhuranti_smoking_ces=Age-Incl_Dhuranti_smoke_age_at_stop if Incl_Dhuranti_smoking_YN==1
tab Incl_Dhuranti_smoking_YN case_control if Dhuranti_smoking_ces>0 & Dhuranti_smoking_ces!=.

