library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
  "choice/h_optimal_1_rand.Rmd",
  "choice/h_optimal_2_rand.Rmd",
  "choice/monotonic.Rmd",
  "choice/price_mu.Rmd",
  "demand/engel_fun.Rmd",
  "demand/demand_fun.Rmd",
  "demand/giffen_graph.Rmd",
  "demand/engel_slope.Rmd",
  "demand/cd_slope.Rmd",
  "slutsky/subs_effect_direct.Rmd",
  "slutsky/inc_effect_direct.Rmd",
  "slutsky/subs_sign.Rmd",
  "slutsky/normal_inf.Rmd",
  "demand/slutsky_text1.Rmd",
  "demand/slutsky_text2.Rmd",
  "demand/slutsky_text3.Rmd",
  "demand/slutsky_text4.Rmd",
  "demand/slutsky_text5.Rmd",
  "demand/slutsky_text6.Rmd",
  "technology/trs_nolecture.Rmd",
  "technology/trs_nolecture2.Rmd",
  "technology/rts.Rmd",
  "cost_min/costmin_K.Rmd",
  "cost_min/costmin_L.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/spring2021/exams", 
  name="midterm2",
  maxattempts=1
)


