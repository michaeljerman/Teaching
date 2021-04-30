library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "choice/corner.Rmd",
    "choice/h_optimal1.Rmd",
    "choice/h_optimal2.Rmd",
    "choice/h_optimal3.Rmd",
    "choice/h_optimal4.Rmd",
    "demand/demand_fun.Rmd",
    "demand/demand_fun.Rmd"    
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/spring2021/homework", 
  name="Homework 4",
  points=1,
  maxattempts=100
)


