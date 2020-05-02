library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
  "demand/demand_fun.Rmd",
  "demand/engel_fun.Rmd",
  "demand/gen_demand_fun.Rmd",
  "demand/regular.Rmd",
  "demand/giffen_graph.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=10, 
  dir="~/Teaching/intermediate_micro/term/winter2020/homework", 
  name="homework4",
  points=1,
  maxattempts=100
)


