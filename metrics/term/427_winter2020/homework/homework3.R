library(exams)

qdir <- ("~/Teaching/metrics/questions/simple_regression/")

q_vec <- c(
  "sums.Rmd",
  "sums2.Rmd",
  "sums3.Rmd",
  "bias.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  points=2,
  n=1, 
  dir="~/Teaching/metrics/term/427_winter2020/homework", 
  name="homework3",
  maxattempts=100
)


