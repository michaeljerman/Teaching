library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "budget_sets/r_equation.Rmd",    
    "budget_sets/mercado.Rmd",
    "budget_sets/composite.Rmd",
    "preferences/rational2.Rmd",
    "utility/interpersonal.Rmd",
    ## "utility/mrs1.Rmd",
    ## "utility/mrs2.Rmd",
    "choice/corner.Rmd",
    "choice/price_mu.Rmd",
    "choice/price1.Rmd",
    "choice/income_mu.Rmd",
    "demand/demand_fun.Rmd",
    "demand/engel_fun.Rmd",
    ## "demand/gen_demand_fun.Rmd",
    "demand/giffen_graph.Rmd",
    "demand/engel_slope.Rmd",
    "demand/demand_slope_nocalc.Rmd",
    "demand/cross_slope_nocalc.Rmd",
    "demand/inf_giffen_nocalc.Rmd",
    "slutsky/normal_inf.Rmd",
    "slutsky/subs_effect_direct_2.Rmd",
    "slutsky/inc_effect_direct_2.Rmd",    
    ## "slutsky/table_subs.Rmd",
    ## "slutsky/table_normal_inf1.Rmd",
    "slutsky/table_normal_inf2_2.Rmd",
    ## "slutsky/inc_effect_direct_positive.Rmd",
    ## "slutsky/subs_effect_direct_positive.Rmd",        
    ## "competition/quantity.Rmd",
    ## "competition/price.Rmd",
    ## "competition/short_run_eq.Rmd",
    ## "competition/short-long.Rmd",
    "monopoly/output_comp.Rmd",
    "monopoly/p_comp.Rmd",
    "monopoly/c_comp.Rmd",    
    "monopoly/pi_comp.Rmd",
    "oligopoly/ne.Rmd",
    "oligopoly/ne_deviate.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=15, 
  dir="~/Teaching/intermediate_micro/term/winter2021/exams", 
  name="final",
  maxattempts=1
)


