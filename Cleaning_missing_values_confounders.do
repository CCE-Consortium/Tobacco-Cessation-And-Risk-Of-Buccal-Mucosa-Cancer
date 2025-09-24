* ARTICLE: THE IMPACT OF TOBACCO CESSATION ON BUCCAL MUCOSA CANCER RISK: A MULTI-CENTRE CASE-CONTROL STUDY IN INDIA *

******** Potential confounder variable management **********

******* The missing values in the confounders were coded as '9' and was incorporated in the model. 


**** Frequency of fruit consumption
recode any_fruit_per_day (0=0 "<2")(1=0 "<2")(2/max=1 ">=2")(.=9 "missing"), gen (any_fruit_per_day_miss)

**** Frequency of vegetable consumption
recode any_veg_per_day (0=0 "<2")(1=0 "<2")(2/max=1 ">=2")(.=9 "missing"), gen (any_veg_per_day_miss)

**** Body mass index
encode BMI_cat_international, gen (BMI_cat_international_miss)
replace BMI_cat_international_miss =9 if BMI_cat_international_miss == .



