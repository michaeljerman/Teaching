
// begin log file (in lab, we did this through the menus).
log using "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\problem_set_1_q6.smcl", replace

// open dataset (in lab, we did this through the menus).
use "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\data\surveyresults.dta", clear

//frequency distribution table
tab study if study > -999

//frequency histogram
histogram study if study > -999

// mean, median, variance, standard deviation, range, IQR
sum study if study > -999, detail

// what if you mistakenly include non-responses?
sum study, detail

// create an indicator of a student being a junior
gen junior = 0
replace junior = 1 if class == "c"

// mean of "junior"
sum junior

// correlation between income_min and study
corr income_min study if study > -999
// covariance between income_min and study
corr income_min study if study > -999, covariance

// note - if we did not exclude the non-responses, these would be:
corr income_min study
corr income_min study, covariance

// end and save log file
log close

