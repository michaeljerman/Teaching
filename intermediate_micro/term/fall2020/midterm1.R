library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
  "budget_sets/bc3.Rmd",
  "budget_sets/r_equation.Rmd",
  "budget_sets/r_oc.Rmd",
  "budget_sets/temporal.Rmd",
  "budget_sets/ration.Rmd",
  "budget_sets/coffee-suger.Rmd",
  "budget_sets/composite.Rmd",
  "preferences/rational2.Rmd",
  "preferences/violated1.Rmd",
  "preferences/violated2.Rmd",
  "preferences/violated3.Rmd",
  "preferences/nonconvex.Rmd",
  "preferences/satiated.Rmd",
  "utility/interpersonal.Rmd",
  ## "utility/mrs1.Rmd",
  ## "utility/mrs2.Rmd",
  "utility/mrs3.Rmd",
  "choice/monotonic.Rmd",
  "choice/corner.Rmd",
  "choice/mu1mu2_mu.Rmd",
  "choice/price_mu.Rmd",
  "choice/income_mu.Rmd",
  "choice/price1.Rmd",
  "choice/mrs.Rmd",
  "choice/h_optimal_1_rand.Rmd",
  "choice/h_optimal_2_rand.Rmd"
  ## "choice/h_optimal_3_rand.Rmd"  
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=10, 
  dir="~/Teaching/intermediate_micro/term/fall2020/exams", 
  name="midterm1",
  maxattempts=1
)


