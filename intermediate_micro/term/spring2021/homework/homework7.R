library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/monopoly")

q_vec <- c(
    "r_mr.Rmd",
    "r_output.Rmd",
    "r_price.Rmd",
    "r_revenue.Rmd",
    "r_profit.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/spring2021/homework", 
  name="Homework 7",
  points=1,
  maxattempts=100
)


