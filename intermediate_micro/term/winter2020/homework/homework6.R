library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(

)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/winter2020/homework", 
  name="homework6",
  points=1,
  maxattempts=100
)


