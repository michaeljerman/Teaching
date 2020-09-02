library(exams)

qdir <- ("~/Teaching/metrics/term/ecampus/homework/week1/")

q_vec <- c(
    "p_sampling_dist.Rmd",
    "p_mean.Rmd",
    "p_sd.Rmd",
    "p_ci.Rmd",
    "p_ttest.Rmd",
    "p_hyp_test.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=1, 
  dir=qdir,
  name="practice_week1"
)


