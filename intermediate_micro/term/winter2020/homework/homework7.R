library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/competition/")

q_vec <- c(
    "atc.Rmd",
    "avc.Rmd",
    "fc.Rmd",
    "mc.Rmd",
    "quantity.Rmd",
    "price.Rmd",
    "profit.Rmd",
    "short_run_eq.Rmd",
    "short_run_eq2.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/winter2020/homework", 
  name="homework7",
  points=1,
  maxattempts=100
)


