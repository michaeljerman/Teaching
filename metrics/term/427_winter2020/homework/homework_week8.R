library(exams)

qdir <- ("~/Teaching/metrics/questions/categorical_data/")

q_vec <- c(
  "intercept.Rmd",
  "joint.Rmd",
  "lpm.Rmd",
  "marginal.Rmd",
  "mw4.Rmd",
  "recordsales.Rmd",
  "r_looks.Rmd",
  "r_looks2.Rmd",
  "looks3.Rmd",
  "looks4.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  n=1, 
  dir="~/Teaching/metrics/term/427_winter2020/homework", 
  name="homework_week8",
  maxattempts=100
)


