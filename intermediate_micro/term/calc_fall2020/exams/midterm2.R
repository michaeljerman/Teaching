library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
  "demand/engel_fun.Rmd",
  "demand/demand_fun.Rmd",
  "demand/gen_demand_fun.Rmd",
  "demand/giffen_graph.Rmd",
  "demand/demand_slope.Rmd",
  "demand/engel_slope.Rmd",
  "demand/cross_slope.Rmd",
  "demand/inf_giffen.Rmd",
  "demand/cd_slope.Rmd",
  "demand/cd_engel_slope.Rmd",  
  "slutsky/subs_sign.Rmd",
  "slutsky/normal_inf.Rmd",
  "demand/slutsky_text1.Rmd",
  "demand/slutsky_text2.Rmd",
  "demand/slutsky_text3.Rmd",
  "demand/slutsky_text4.Rmd",
  "demand/slutsky_text5.Rmd",
  "demand/slutsky_text6.Rmd",  
  "technology/mp1.Rmd",
  "technology/trs.Rmd",
  "cost_min/r_costmin_K.Rmd",
  "cost_min/r_costmin_L.Rmd",
  "cost_min/r_tc.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=20, 
  dir="~/Teaching/intermediate_micro/term/calc_fall2020/exams", 
  name="midterm2",
  maxattempts=1
)


