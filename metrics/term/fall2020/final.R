library(exams)

qdir <- ("~/Teaching/metrics/questions/")

q_vec <- c(
    "stats_review/conditional_mean.Rmd",
    "simple_regression/rand_reg.Rmd",
    "simple_regression/rand_reg2.Rmd",
    "simple_regression/rand_reg3.Rmd",
    "simple_regression/rand_regr2.Rmd",
    "multiple_regression/lawsch.Rmd",
    "multiple_regression/lawsch2.Rmd",
    "multiple_regression/lawsch3.Rmd",
    "multiple_regression/lawsch4.Rmd",
    "multiple_regression/lawsch5.Rmd",
    ## "multiple_regression/lawsch6.Rmd",
    "multiple_regression/lawsch7.Rmd",
    "multiple_regression/lawsch8.Rmd",
    "inference/dist_assump.Rmd",
    "functional_form/diminshing_returns3.Rmd", # new for 424
    "asymptotics/sim.Rmd",
    "asymptotics/sim2.Rmd",
    "categorical_data/mw.Rmd",
    "categorical_data/mw5.Rmd",
    "categorical_data/r_looks5.Rmd"
    ## "heterskedasticity/assumption.Rmd",
    ## "heterskedasticity/bptest.Rmd",
    ## "heterskedasticity/coefficients.Rmd",
    ## "heterskedasticity/het_se_size.Rmd",
    ## "heterskedasticity/r_hetse.Rmd"    
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  points=1,
  n=15, 
  dir="~/Teaching/metrics/term/fall2020", 
  name="Final Exam",
  maxattempts=1
)


