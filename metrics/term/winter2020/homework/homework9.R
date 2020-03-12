library(exams)

qdir <- ("~/Teaching/metrics/questions/")

q_vec <- c(
    "simple_regression/reg_line2.Rmd",
    "simple_regression/reg_line4.Rmd",
    "simple_regression/reg_line6.Rmd",
    "stats_review/mean_return.Rmd",
    "stats_review/missing.Rmd",
    "multiple_regression/lawsch.Rmd",
    "multiple_regression/lawsch7.Rmd",
    "multiple_regression/ovb.Rmd",
    "inference/dist_assump.Rmd",
    "functional_form/diminshing_returns3.Rmd", # new for 424
    "multiple_regression/wagereg.Rmd",
    "asymptotics/consistency.Rmd",
    "asymptotics/consistency2.Rmd",
    "categorical_data/marginal.Rmd",
    "categorical_data/mw4.Rmd",
    "categorical_data/recordsales.Rmd",
    "categorical_data/r_looks.Rmd",
    "heterskedasticity/figure.Rmd",
    "heterskedasticity/r_vis.Rmd",
    "heterskedasticity/r_hetse.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  n=1, 
  dir="~/Teaching/metrics/term/winter2020/homework", 
  name="homework9",
  maxattempts=100
)


