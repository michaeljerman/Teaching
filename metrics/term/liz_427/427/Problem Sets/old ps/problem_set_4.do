clear
cd "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\data"
log using problem_set_4, replace

* Problem 7
use wage1.dta

reg wage educ exper tenure
predict uhat_wage, resid
hist uhat_wage

reg lwage educ exper tenure
predict uhat_lwage, resid
hist uhat_lwage

* Problem 8

reg lwag educ exper tenure

reg lwage educ exper

cor exper tenure

* Problem 9

clear
use bwght

reg bwght cigs faminc motheduc fatheduc male white

reg bwght cigs faminc male white

log close
