library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "demand/inf_giffen_nocalc.Rmd",
    "slutsky/normal_inf.Rmd",
    "slutsky/subs_sign.Rmd",
    "technology/mp1_nocalc.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/fall2020/homework", 
  name="homework5",
  points=2.5,
  maxattempts=100
)
