library(exams)

qdir <- ("~/Teaching/metrics/questions/inference/")

q_vec <- c(
    "lawsch2.Rmd",
    "lawsch3.Rmd",
    "lawsch4.Rmd",
    "lawsch5.Rmd",
    "lawsch6.Rmd",
    "lawsch7.Rmd",
    "lawsch.Rmd"
    ## "r2.Rmd",
    ## "t_calc.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/metrics/term/ecampus/homework", 
  name="lab4",
  maxattempts=1
)


