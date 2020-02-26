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
  "slutsky/subs_effect.Rmd",
  "slutsky/inc_effect.Rmd",
  "slutsky/subs_sign.Rmd",
  "slutsky/normal_inf.Rmd",
  "cost_min/r_costmin_K.Rmd",
  "cost_min/r_costmin_L.Rmd",
  "cost_min/r_tc.Rmd",
  "cost_min/r_atc.Rmd",
  "monopoly/r_revenue.Rmd",
  "monopoly/r_mr.Rmd",
  "monopoly/r_cost.Rmd",
  "monopoly/r_output.Rmd",
  "monopoly/r_atc.Rmd",
  "monopoly/r_price.Rmd",
  "monopoly/r_profit.Rmd",
  "oligopoly/br.Rmd",
  "oligopoly/ne.Rmd",
  "oligopoly/bertrand.Rmd",
  "oligopoly/monopoly.Rmd",
  "oligopoly/ninfty.Rmd",
  "oligopoly/collusion.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=10, 
  dir="~/Teaching/intermediate_micro/term/winter2020/exams", 
  name="midterm2",
  maxattempts=1
)


