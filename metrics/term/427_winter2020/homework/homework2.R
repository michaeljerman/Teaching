library(exams)

qdir <- ("~/Teaching/metrics/questions/simple_regression/")

q_vec <- c(
  "cov.Rmd",
  "cov2.Rmd",
  "beta.Rmd",
  "r_wine9.Rmd",
  "r_wine2.Rmd",
  "r_wine3.Rmd",
  "r_wine4.Rmd",
  "r_wine5.Rmd",
  "r_wine6.Rmd",
  "nocons_deriv.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/metrics/term/427_winter2020/homework", 
  name="homework2",
  maxattempts=100
)


