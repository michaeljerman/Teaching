/* Do-file for PS 3 */

// Problem 5

clear

cd "C:\Users\schroede\Desktop"

use meap93.dta

reg math10 lexpend lnchprg

reg math10 lexpend

corr lnchprg lexpend, cov

// Problem 4

clear 

use wage2.dta

reg lwage educ IQ

reg lwage educ

reg IQ educ

display 0.0058631*3.533829 

display 0.0391199+0.02071919









