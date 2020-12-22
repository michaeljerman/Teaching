library(exams)

qdir <- ("~/Teaching/metrics/questions/heterskedasticity/")

q_vec <- c(
    "assumption.Rmd",
    "bptest.Rmd",
    "coefficients.Rmd",
    "figure.Rmd",
    "het_se_size.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  n=1, 
  dir="~/Teaching/metrics/term/ecampus/homework", 
  name="Quiz4",
  maxattempts=1
)


