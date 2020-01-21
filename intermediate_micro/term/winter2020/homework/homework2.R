library(exams)

qdir_bc <- ("~/Teaching/intermediate_micro/questions/budget_sets/")

q_vec_bc <- c(
  "equation.Rmd",
  "quantity.Rmd",
  "slope.Rmd"
)

qdir_pref <- ("~/Teaching/intermediate_micro/questions/preferences/")

q_vec_pref <- c(
  "rational.Rmd",
  "violated1.Rmd"
)

q__list_bc <- as.list(paste0(qdir_bc, q_vec_bc))
q_list_pref <- as.list(paste0(qdir_pref, q_vec_pref))

qlist <- c(q_list_bc, q_list_pref)

exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate__micro/term/winter2020/homework", 
  name="homework2",
  points=2,
  maxattempts=100
)


