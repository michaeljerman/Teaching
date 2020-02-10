library(exams)

qdir <- ("~/Teaching/metrics/questions/")

q_vec <- c(
    "simple_regression/reg_line1.Rmd",
    "simple_regression/reg_line2.Rmd",
    "simple_regression/reg_line3.Rmd",
    "simple_regression/reg_line4.Rmd",
    "simple_regression/reg_line5.Rmd",
    "simple_regression/reg_line6.Rmd",
    "stats_review/mean_return.Rmd",
    "stats_review/missing.Rmd",
    "stats_review/log_mean.Rmd",        
    "multiple_regression/lawsch.Rmd",
    "multiple_regression/lawsch2.Rmd",
    "multiple_regression/lawsch3.Rmd",
    "multiple_regression/lawsch4.Rmd",
    "multiple_regression/lawsch5.Rmd",
    "multiple_regression/lawsch6.Rmd",
    "multiple_regression/lawsch7.Rmd",
    "multiple_regression/lawsch8.Rmd",
    ## "multiple_regression/stargazer1.Rmd",
    ## "multiple_regression/stargazer2.Rmd",
    ## "multiple_regression/stargazer3.Rmd",
    ## "multiple_regression/stargazer4.Rmd",
    ## "multiple_regression/stargazer5.Rmd",
    ## "multiple_regression/stargazer6.Rmd",
    ## "multiple_regression/stargazer7.Rmd",
    ## "multiple_regression/stargazer8.Rmd",
    ## "multiple_regression/stargazer9.Rmd",
    "multiple_regression/ovb.Rmd",
    "simple_regression/bias_assump.Rmd",
    ## "simple_regression/sums4.Rmd",
    "inference/dist_assump.Rmd",
    "functional_form/diminshing_returns3.Rmd", # new for 424
    "functional_form/elasticity2.Rmd",
    "functional_form/elasticity3.Rmd",
    "functional_form/interact3.Rmd",
    "multiple_regression/wagereg.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  points=1,
  n=20, 
  dir="~/Teaching/metrics/term/winter2020/exams", 
  name="midterm",
  maxattempts=1
)


