clear
use "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\data\wage1.dta", clear
drop if educ < 6

reg wage educ
predict wagehat

twoway (scatter wage educ) (line wagehat educ)

twoway (scatter wage educ if female == 0) (scatter wage educ if female == 1) (line wagehat educ)

reg wage educ if female == 0
predict wagehat_male
label var wagehat_male "predicted male"

reg wage educ if female == 1
predict wagehat_female
label var wagehat_female "predicted female"

twoway (scatter wage educ if female == 0) (line wagehat_male educ if female == 0) (scatter wage educ if female == 1) (line wagehat_female educ if female == 1)

clear
use "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\data\wage1.dta", clear

reg wage exper
predict wagehat

twoway (scatter wage exper) (line wagehat exper)

reg wage exper if female == 0
predict wagehat_male
label var wagehat_male "predicted male"

reg wage exper if female == 1
predict wagehat_female
label var wagehat_female "predicted female"

twoway  (line wagehat_male exper if female == 0)  (line wagehat_female exper if female == 1)

