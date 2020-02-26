library(exams)

qdir <- ("~/Teaching/metrics/questions/asymptotics/")

q_vec <- c(
  "1.Rmd",
  "a6.Rmd",
  "consistency.Rmd",
  "consistency2.Rmd",
  "simulation.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  n=1, 
  dir="~/Teaching/metrics/term/winter2020/homework", 
  name="homework6",
  maxattempts=100
)


