library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "demand/cross_slope.Rmd",
    "demand/demand_graph.Rmd",
    "demand/engel_fun.Rmd",
    "demand/regular_calc.Rmd",
    "demand/engel_slope_calc.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/calc_fall2020/homework", 
  name="Homework5",
  points=2,
  maxattempts=100
)


