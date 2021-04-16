library(exams)

qdir <- ("~/Teaching/metrics/questions/")

q_vec <- c(
  ## "stats_review/sampling_distribution.Rmd",
  ## "stats_review/sample2.Rmd",
  ## "stats_review/sample.Rmd",
  ## "stats_review/r_sd2.Rmd",
  "stats_review/r_rand_subset.Rmd",
  ## "stats_review/r_rand_mean.Rmd",
  ## "stats_review/r_mean.Rmd",
  ## "stats_review/binary_mean.Rmd",
  "stats_review/r_rand_sd.Rmd",
  "simple_regression/r_wine8.Rmd",
  ## "stats_review/r_rand_pvalue.Rmd"
  ## "simple_regression/beta.Rmd",
  ## "simple_regression/cov.Rmd",
  ## "simple_regression/h_wine_loginterp.Rmd",
  ## "simple_regression/r_wine5.Rmd"
  "simple_regression/sums.Rmd",
  "simple_regression/sums2.Rmd",  
  "simple_regression/sums3.Rmd",
  "simple_regression/sums4.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/metrics/term/spring2021/homework",
  name="homework2",
  maxattempts=100
)
