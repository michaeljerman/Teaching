/* Professor Schroeder
   Date: 3/2/2018
   Notes: This do file estimates the regressions for my final paper
	for Econ 427. 
*/ 

// Change the directory. You can re-run my whole do-file by changing this line
cd  "\\Client\C$\Users\schroede\Box Sync\Teaching\Econometrics II\data"

// Create a log file 
capture log close
log using samplepaper, replace text

// Open the dataset. Note that I'm using a dataset from the textbook, but
// students are not allowed to do that!
use wage1.dta, clear

// Clean data
/* Here is where you will make any changes to your dataset
   before doing the regressions. */

gen lexper = ln(exper)
gen ltenure = ln(tenure+1) 
/* Added 1 because tenure has some zeros, and you cant ln(0)*/

   
/* You don't have to use interactions or dummy variables, if 
it's not appropriate to your project. But it could be interesting! */
gen educ_fem = educ*female
gen educ_nonwhite = educ*nonwhite


// Most general regression, using all the variables in my model
reg wage educ exper expersq tenure tenursq nonwhite female educ_nonwhite educ_fem married numdep northcen south west

// Checking to see if logged x's produce a higher adjusted R-squared than polynomials
reg wage educ lexper ltenure nonwhite female educ_nonwhite educ_fem married numdep northcen south west
 


// test for heteroskedasticity
/* Recall that the test will apply to the most recent regression run, 
so I need to run my main regression again before doign the test. */

reg wage educ exper expersq tenure tenursq nonwhite female educ_nonwhite educ_fem married numdep northcen south west

imtest, white

// with robust standard errors
reg wage educ exper expersq tenure tenursq nonwhite female educ_nonwhite educ_fem married numdep northcen south west, robust 

test northcen south west

// start refining the model

reg wage educ exper expersq tenure tenursq nonwhite female educ_nonwhite educ_fem  northcen south west, robust

test female educ_fem

test nonwhite educ_nonwhite

test northcen south west // double checking result is the same

// Preferred model
reg wage educ exper expersq tenure tenursq female educ_fem  northcen south west, robust

test female educ_fem // double checking result is the same

hist educ

// Close log file
log close


