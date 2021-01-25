library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "preferences/rational.Rmd",
    "preferences/rational2.Rmd",
    "preferences/violated2.Rmd",
    "preferences/nonconvex.Rmd",
    "preferences/satiated.Rmd"    
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/winter2021/homework", 
  name="homework2",
  points=2,
  maxattempts=100
)


