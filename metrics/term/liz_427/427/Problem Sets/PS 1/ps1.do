/* This file answers the survey results question for Problem Set 1. 
   Edited 1/8/2019 */
   

clear
// clears out any data that's already loaded into Stata

cd "\\Client\C$\Users\schroede\Box Sync\Teaching\Econometrics II\data"
// changes the directory to the folder where you've saved the data

capture log close
// Closes any exiting log file that might be open
log using "problem_set_1.log", replace
// begins a new log file 

use surveyresults.dta
// opens the dataset

/******************** Problem Set 1, Problem 5 *******/ 

// Part a: frequency distribution table and frequency histogram

tab study if study > -999

histogram study if study > -999

// Part a: summary statistics. 

sum study if study > -999, detail

sum study, detail   // forgetting to exclude non-response

// Part b: create an indicator variable for being a junior
gen junior = 0
replace junior = 1 if class == "c"

// The mean of this variable will be the percentage of juniors in the class
sum junior

// Part d: Correlation between income and study hours
corr income study if study > -999

save surveyresults_edited, replace  
// saving with a different name because added a variable

/******************** Problem Set 1, Problem 6 *******/ 

clear

use orings

sum failures if failures > 0

sum temp if failures > 0

corr temp failures if failures > 0, cov

corr temp failures if failures > 0

sum failures

sum temp

corr temp failures, cov

corr temp failures

log close

