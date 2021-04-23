library(exams)

qdir <- ("~/Teaching/metrics/questions/multiple_regression/")

q_vec <- c(
    "coef_interpretation.Rmd",
    "lawsch.Rmd",
    "lawsch2.Rmd",
    "lawsch3.Rmd",
    "lawsch8.Rmd",
    "ovb.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/metrics/term/spring2021/homework",
  name="homework3",
  maxattempts=100
)
