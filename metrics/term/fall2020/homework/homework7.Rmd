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
  "r_looks5.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  n=1, 
  dir="~/Teaching/metrics/term/winter2020/homework", 
  name="homework7",
  maxattempts=100
)


