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
    "multiple_regression/lawsch4.Rmd",
    ## "multiple_regression/lawsch5.Rmd",
    ## "multiple_regression/lawsch6.Rmd",
    "multiple_regression/lawsch7.Rmd",
    ## "multiple_regression/lawsch8.Rmd",    
    "multiple_regression/ovb.Rmd",
    ## "multiple_regression/marginal.Rmd",
    "multiple_regression/smoke1.Rmd",    
    "simple_regression/bias_assump.Rmd",
    "simple_regression/sums4.Rmd",
    "simple_regression/h_wine_semielast_R2.Rmd",
    "simple_regression/r_wine2.Rmd",
    "simple_regression/r_wine9.Rmd",    
    "inference/dist_assump.Rmd",
    ## "multiple_regression/wagereg3_help.Rmd",
    "multiple_regression/wagereg.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  points=1,
  n=5, 
  dir="~/Teaching/metrics/term/spring2021/exams", 
  name="midterm",
  maxattempts=1
)


 
