
// Problem 8
use "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\data\SLEEP75.DTA", clear

reg sleep totwrk educ age agesq yngkid male

predict uhat, resid
gen uhat2 = uhat^2
reg uhat2 male

//Problem 9
clear
use "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\data\hprice1.dta", clear

reg price lotsize sqrft bdrms

// White test for heteroskedasticity
imtest, white
// reject the null of homoskedasticity, since p-value is less than 0.05

// since we have heteroskedasticity, we must re-do the regression, using 
// the heteroskedasticity-robust standard errors.
reg price lotsize sqrft bdrms, robust




reg lprice lotsize sqrft bdrms

imtest, white
// fail to reject the null of homoskedasticity, sinc the p-value is greater than 0.05.
// Therefore we do not have to re-run the regression with robust standard errors. 

