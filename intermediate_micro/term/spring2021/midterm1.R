library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
  "budget_sets/bc3.Rmd",
  "budget_sets/r_equation.Rmd",
  "budget_sets/r_oc.Rmd",
  "budget_sets/temporal.Rmd",
  "budget_sets/ration.Rmd",
  "budget_sets/quantity.Rmd",
  "budget_sets/composite.Rmd",
  "preferences/rational2.Rmd",
  "preferences/violated1.Rmd",
  "preferences/violated2.Rmd",
  "preferences/violated3.Rmd",
  "preferences/nonconvex.Rmd",
  "preferences/satiated.Rmd",
  "preferences/mt_hood.Rmd",
  "utility/marginal_utility_nocalc.Rmd",
  "utility/interpersonal.Rmd",
  "utility/mrs1.Rmd",
  "utility/mrs2.Rmd",
  "utility/mrs3.Rmd",
  "choice/mu1mu2_mu.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
  q_list, 
  n=10, 
  dir="~/Teaching/intermediate_micro/term/spring2021/exams", 
  name="midterm1",
  maxattempts=1
)

## p1 <- 2
## p2 <- 1
## x <- seq(0, 20, .1)
## y1 <- 30 - p1*x
## y2 <- 20 - p2*x
## y3 <- 30 - 3/2*x
## y <- sapply(1:length(x), function(i) min(y1[i], y2[i]))

## gg <- ggplot(data.frame(x=x, y=y)) + 
##     geom_line(aes(x=x, y=y)) + 
##     scale_x_continuous(expand=c(0,0)) + 
##     scale_y_continuous(expand=c(0,0)) + 
##     xlab("Rice") +
##     ylab("Composite Good") +
##     theme_bw()
## gg

## ggsave(gg, filename="~/Teaching/intermediate_micro/questions/budget_sets/quant4.png",
##        height=2, width=2)

