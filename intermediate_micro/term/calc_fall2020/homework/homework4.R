library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "utility/h_mrs.Rmd",
    "utility/h_mrs2.Rmd",
    "choice/corner.Rmd",
    "choice/h_optimal1.Rmd",
    "choice/h_optimal2.Rmd",
    "choice/h_optimal3.Rmd",
    "choice/h_optimal4.Rmd",
    "choice/h_optimal5.Rmd",
    "choice/h_optimal6.Rmd",
    "choice/h_optimal7.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/calc_fall2020/homework", 
  name="Homework 4",
  points=1,
  maxattempts=100
)


