library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "budget_sets/r_equation.Rmd",    
    "budget_sets/mercado.Rmd",
    "budget_sets/composite.Rmd",
    "preferences/rational2.Rmd",
    "utility/interpersonal.Rmd",
    "utility/mrs1.Rmd",
    "utility/mrs2.Rmd",
    "choice/corner.Rmd",
    "choice/price.Rmd",
    "choice/price1.Rmd",
    "choice/income.Rmd",
    "demand/demand_fun.Rmd",
    "demand/engel_fun.Rmd",
    "demand/gen_demand_fun.Rmd",
    "demand/giffen_graph.Rmd",
    "demand/engel_slope.Rmd",
    "demand/demand_slope.Rmd",
    "demand/cross_slope.Rmd",
    "demand/inf_giffen.Rmd",
    "slutsky/normal_inf.Rmd",
    "demand/slutsky_text1_final.Rmd",
    "demand/slutsky_text2_final.Rmd",
    "demand/slutsky_text3_final.Rmd",
    "demand/slutsky_text4_final.Rmd",
    "demand/slutsky_text5_final.Rmd",
    "demand/slutsky_text6_final.Rmd",
    "competition/quantity.Rmd",
    "competition/price.Rmd",
    ## "competition/short_run_eq.Rmd",
    ## "competition/short-long.Rmd",
    "monopoly/output_comp.Rmd",
    "monopoly/p_comp.Rmd",
    "monopoly/c_comp.Rmd",    
    "monopoly/pi_comp.Rmd"
    ## "oligopoly/ne.Rmd",
    ## "oligopoly/ne_deviate.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=15, 
  dir="~/Teaching/intermediate_micro/term/calc_fall2020/exams", 
  name="final",
  maxattempts=1
)

exams2nops(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/calc_fall2020/exams", 
  name="final"
)


