library(exams)

qdir <- ("~/Teaching/metrics/questions/")

q_vec <- c(
    "stats_review/conditional_mean.Rmd",
    "simple_regression/rand_reg.Rmd",
    "simple_regression/rand_reg2.Rmd",
    "simple_regression/rand_reg3.Rmd",
    "simple_regression/rand_regr2.Rmd",

    "simple_regression/bias_assump.Rmd",
    "inference/dist_assump.Rmd",    
    "multiple_regression/stargazer1.Rmd",
    "multiple_regression/stargazer2.Rmd",
    "multiple_regression/stargazer3.Rmd",

    "multiple_regression/stargazer4.Rmd",
    "multiple_regression/stargazer5.Rmd",
    "multiple_regression/stargazer6.Rmd",
    "multiple_regression/stargazer7.Rmd",
    "multiple_regression/stargazer8.Rmd",

    "multiple_regression/stargazer9.Rmd",
    "asymptotics/sim.Rmd",
    "asymptotics/sim2.Rmd",
    "categorical_data/mw.Rmd",
    "categorical_data/mw5.Rmd",
    "categorical_data/r_looks5.Rmd",

    "heterskedasticity/assumption.Rmd",
    "heterskedasticity/bptest.Rmd",
    "heterskedasticity/coefficients.Rmd",
    "heterskedasticity/het_se_size.Rmd",
    "heterskedasticity/r_hetse.Rmd",    

    "iv/2sls.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  points=1,
  n=15, 
  dir="~/Teaching/metrics/term/427_winter2020/exams", 
  name="Final Exam",
  maxattempts=1
)


