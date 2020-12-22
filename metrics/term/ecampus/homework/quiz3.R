library(exams)

qdir <- ("~/Teaching/metrics/questions/")

q_vec <- c(
    "functional_form/diminshing_returns.Rmd",
    "functional_form/diminshing_returns2.Rmd",
    "functional_form/elasticity2.Rmd",
    "functional_form/elasticity3.Rmd",
    "functional_form/scaling.Rmd",
    "functional_form/zscore.Rmd",
    "categorical_data/intercept.Rmd",
    "categorical_data/intercept.Rmd",
    "categorical_data/joint.Rmd",
    "categorical_data/lpm.Rmd",
    "categorical_data/marginal.Rmd",
    "categorical_data/mw.Rmd",
    "categorical_data/mw4.Rmd",
    "categorical_data/recordsales.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list,
  n=1, 
  dir="~/Teaching/metrics/term/ecampus/homework", 
  name="Quiz3",
  maxattempts=1
)


