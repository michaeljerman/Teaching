library(exams)

qdir <- ("~/Teaching/discrimination/questions/")

q_vec <- c(
    "becker/market_type.Rmd",
    "becker/profit.Rmd",
    "covid/cycles.Rmd",
    "covid/observe.Rmd",
    "covid/tele.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
    q_list, 
    n=1, 
    dir="~/Teaching/discrimination/term/spring2020/homework", 
    name="homework1",
    maxattempts=100
)


