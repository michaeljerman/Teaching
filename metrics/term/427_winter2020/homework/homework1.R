library(exams)

qdir <- ("~/Teaching/metrics/questions/stats_review/")

q_vec <- c(
  "sampling_distribution.Rmd",
  "sample2.Rmd",
  "sample.Rmd",
  "r_sd2.Rmd",
  "r_rand_subset.Rmd",
  "r_rand_mean.Rmd",
  "r_mean.Rmd",
  "binary_mean.Rmd",
  "r_rand_sd.Rmd",
  "r_rand_pvalue.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=10, 
  dir="~/Teaching/metrics/term/427_winter2020/homework", 
  name="homework1",
  maxattempts=100
)


