library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/budget_sets/")

q_vec <- c(
    "slope.Rmd",
    "r_equation.Rmd",
    "ration.Rmd",
    "mercado.Rmd",
    "composite.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/winter2021/homework", 
  name="Homework 1",
  points=1,
  maxattempts=100
)


