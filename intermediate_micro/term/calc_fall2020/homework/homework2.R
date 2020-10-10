library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "preferences/nonconvex.Rmd",
    "preferences/satiated.Rmd",
    "preferences/violated1.Rmd",
    "utility/interpersonal.Rmd",
    "utility/marginal_utility.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/calc_fall2020/homework", 
  name="homework3",
  points=2,
  maxattempts=100
)


