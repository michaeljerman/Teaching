library(exams)

qdir <- ("~/Teaching/metrics/questions/functional_form/")

q_vec <- c(
  "diminshing_returns2.Rmd",
  "diminshing_returns.Rmd",
  "elasticity.Rmd",
  "interact2.Rmd",
  "r_exper.Rmd",
  "r_interact.Rmd",
  "r_rts.Rmd",
  "r_turning.Rmd",
  "scaling.Rmd",
  "zscore.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  n=1, 
  dir="~/Teaching/metrics/term/winter2020/homework", 
  name="homework5",
  maxattempts=100
)


