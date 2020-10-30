library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "demand/demand_fun.Rmd",
    "demand/demand_graph.Rmd",
    "demand/engel_fun.Rmd",
    "demand/regular.Rmd",
    "demand/engel_slope.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/fall2020/homework", 
  name="Homework4",
  points=2,
  maxattempts=100
)


