/* This do file computes the results for problems 1 and 2 on 
Problem Set 5. In addition to including the Stata output, Please make 
sure you still write out the answers to the problems before you hand them in! */

clear
cd  "\\Client\C$\Users\Liz\Box Sync\Teaching\Econometrics II\data"

/* Problem 1:
I'm going to use the VOTE1 Excel spreadsheet, but you can feel 
free to use the .dta file, as we did in lab. */

import excel "VOTE1.xlsx", sheet("Sheet1") firstrow

/* You can also execute the above command through the windows: 
File -> Import -> Excel spreadhseet, making sure to click the box for 
"import first row as variable names. */

// Part (iii)
reg voteA lexpendA lexpendB prtystrA

// Part (iv)
lincom lexpendA + lexpendB

// Part (v)
test lexpendA  lexpendB

/* Suppose I wanted to save the dataset as a .dta file. The command would
be:  */ 

save vote1, replace

/* Problem 2 */

clear

use surveyresults.dta

// Part (i)
sum

// Part (ii)
drop if study == -999
drop if creditcards == -999
drop if creditcards >= 100

sum



// Part (iii)
gen income_high = 0
replace income_high=1 if income >75000

// Part (iv)
reg study creditcards income_high computer

// Part (v)
// Note: Stata uses _n to denote the observation/row number
drop if _n > 30
reg study creditcards income_high computer

// Part (vi)
sum dow
describe dow

destring dow, replace

sum dow
describe dow

// Part (vii)
drop bball
sum
drop temp handed
sum
keep study creditcards income_high computer
sum

