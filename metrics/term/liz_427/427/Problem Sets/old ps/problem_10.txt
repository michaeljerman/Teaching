
// Change the directory 
cd C:\Users\liz.schroeder\Dropbox\Econ427
//cd F:\Users\liz.schroeder\Dropbox\Econ427   //this could be the directory on a different computer

clear

log using "problem_10", replace

use surveyresults16.dta

//  part (i) 
sum

//  part (ii) 
drop if study == -999
drop if creditcards >= 100

sum

// part (iii) 
gen income_high = 0
replace income_high=1 if income == "e"
replace income_high=1 if income == "f"
// note: you could combine the last two lines using an "or" statement:
// replace income_high == 1 if income == "e" | income == "f"

sum

save surveyresults16_edited.dta, replace

// part (iv)

reg study creditcards income_high computer

// White test for heteroskedasticity 
imtest, white


log close
