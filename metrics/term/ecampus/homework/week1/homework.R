library(exams)

qdir <- ("~/Teaching/metrics/term/ecampus/homework/week1/")

q_vec <- c(
    ## "h_sampling_dist.Rmd",
    ## "h_mean.Rmd",
    ## "h_sd.Rmd",
    ## "h_log_mean.Rmd",
    ## "h_sd2.Rmd",
    ## "h_ci.Rmd",
    ## "h_ci2.Rmd",
    ## "h_ttest.Rmd",
    "h_hyp_test.Rmd",
    "h_hyp_test.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=1, 
  dir=qdir,
  name="homework_week1"
)

