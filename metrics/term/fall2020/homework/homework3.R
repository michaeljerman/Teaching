library(exams)

qdir <- ("~/Teaching/metrics/questions/simple_regression/")

q_vec <- c(
    "r_wine7.Rmd",
    "r_wine8.rmd",
    "h_wine_loginterp.Rmd",
    "h_wine_semielast.Rmd",
    "h_wine_semielast_R2.Rmd"
)

## q_vec <- c(
##   "cov.Rmd",
##   "cov2.Rmd",
##   "beta.Rmd",
##   "r_wine.Rmd",
##   "r_wine2.Rmd",
##   "r_wine3.Rmd",
##   "r_wine4.Rmd",
##   "r_wine6.Rmd",
##   "r_wine9.Rmd",
##   "sums_xbar.Rmd"
## )

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=1,
  points=2,
  dir="~/Teaching/metrics/term/fall2020/homework", 
  name="Homework 3",
  maxattempts=100
)


