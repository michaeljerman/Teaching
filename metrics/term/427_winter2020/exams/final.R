library(exams)

qdir <- ("~/Teaching/metrics/questions/")

q_vec <- c(
    "stats_review/conditional_mean.Rmd",
    "multiple_regression/stargazer1.Rmd",
    "multiple_regression/stargazer2.Rmd",
    "multiple_regression/stargazer3.Rmd",
    "multiple_regression/stargazer4.Rmd",
    "multiple_regression/stargazer5.Rmd",

    "multiple_regression/stargazer6.Rmd",
    "multiple_regression/stargazer7.Rmd",
    "multiple_regression/stargazer8.Rmd",
    "multiple_regression/stargazer9.Rmd",

)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  points=1,
  n=1, 
  dir="~/Teaching/metrics/term/427_winter2020/exams", 
  name="midterm",
  maxattempts=1
)


