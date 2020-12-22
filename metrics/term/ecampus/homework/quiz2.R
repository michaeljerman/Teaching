library(exams)

qdir <- ("~/Teaching/metrics/questions/")

q_vec <- c(
    "inference/dist_assump.Rmd",
    "inference/hypoth_intution.Rmd",
    "inference/r2.Rmd",
    "inference/t_calc.Rmd",
    "asymptotics/1.Rmd",
    "asymptotics/consistency2.Rmd",
    "asymptotics/consistency.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  n=1, 
  dir="~/Teaching/metrics/term/ecampus/homework", 
  name="Quiz2",
  maxattempts=1
)


