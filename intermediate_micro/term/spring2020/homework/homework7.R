library(exams)

qdir <- ("~/Teaching/intermediate_micro/questions/")

q_vec <- c(
    "oligopoly/br.Rmd",
    "oligopoly/ne_deviate.Rmd",
    "oligopoly/ne.Rmd",
    "competition/price.Rmd",
    "competition/quantity.Rmd"
)


q_list <- as.list(paste0(qdir, q_vec))


exams2canvas(
  q_list, 
  n=1, 
  dir="~/Teaching/intermediate_micro/term/spring2020/homework", 
  name="homework6",
  points=2,
  maxattempts=100
)


