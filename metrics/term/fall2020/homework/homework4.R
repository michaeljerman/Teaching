library(exams)

qdir <- ("~/Teaching/metrics/questions/multiple_regression/")

q_vec_1 <- c(
    "assumptions_bias.Rmd",
    "ovb.Rmd",
    "wagereg.Rmd",
    "wagereg3_help.Rmd",
    "wagereg4.Rmd"
)

q_list_1 <- as.list(paste0(qdir, q_vec_1))

exams2canvas(
  q_list_1, 
  n=1, 
  dir="~/Teaching/metrics/term/fall2020/homework", 
  name="Homework 4",
  maxattempts=100
)


