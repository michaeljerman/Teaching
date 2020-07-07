library(exams)

qdir <- ("~/Teaching/metrics/questions/multiple_regression/")

q_vec_1 <- c(
    "assumptions_bias.Rmd",
    "ovb.Rmd",
    "wagereg.Rmd",
    "wagereg2.Rmd",
    "wagereg3.Rmd",
    "wagereg4.Rmd"        
)

q_list_1 <- as.list(paste0(qdir, q_vec_1))

exams2canvas(
  q_list_1, 
  n=10, 
  dir="~/Teaching/metrics/term/summer2020/homework", 
  name="homework2",
  maxattempts=100
)


