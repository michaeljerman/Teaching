library(exams)

qdir <- ("~/Teaching/metrics/questions/")

q_vec <- c(
    "functional_form/diminshing_returns2.Rmd",
    "functional_form/diminshing_returns.Rmd",
    "categorical_data/intercept.Rmd",
    "categorical_data/joint.Rmd",
    "categorical_data/lpm.Rmd",
    "heterskedasticity/assumption.Rmd",
    "heterskedasticity/bptest.Rmd",
    "heterskedasticity/coefficients.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/metrics/term/spring2021/homework",
  name="homework5",
  maxattempts=100
)
