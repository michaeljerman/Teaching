log using "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\problem_set_1_2014.smcl", replace

use "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\Data for problem sets\surveyresults14.dta", clear

tab study if study > -999
histogram study if study > -999

sum study if study > -999, detail

sum study, detail

gen junior = 0

replace junior = 1 if class == "c"

su junior

corr income_min study if study > -999

clear

use "C:\Users\liz.schroeder\Documents\TEACHING\ECONOMETRICS II\DATA FOR PROBLEM SETS\orings.dta"

su failures if failures > 0

su temp if failures > 0

corr temp failures if failures > 0, cov 

corr temp failures if failures > 0

su failures

su temp

corr temp failures, cov

corr temp failures

log close

