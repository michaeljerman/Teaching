library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/math/")

q_vec <- c(
    "deriv1.Rmd",
    "deriv2.Rmd",
    "deriv3.Rmd",
    "deriv4.Rmd",
    "deriv5.Rmd",
    "deriv6.Rmd",
    "deriv7.Rmd",
    "deriv8.Rmd",
    "deriv_9.Rmd",
    "deriv_10.Rmd"    
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
    q_list, 
    n=1, 
    dir="~/Teaching/intermediate_micro/term/calc_fall2020/homework", 
    name="homework1",
  maxattempts=100
)


