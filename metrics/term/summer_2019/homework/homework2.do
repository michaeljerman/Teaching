clear
set more off

import excel "O:\Tipping Data.xlsx", sheet("Sheet1") firstrow

summarize PercentTip, detail

regress PercentTip ServiceQuality

gen logpercenttip = log(PercentTip)

regress logpercenttip ServiceQuality


