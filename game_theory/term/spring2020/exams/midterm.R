library(exams)

qdir <- ("~/Teaching/game_theory/questions/exam/")

q_vec <- c(
    "cournot.Rmd",
    "dominance.Rmd",
    "nim.Rmd",
    "rollback.Rmd",
    "sequential_strategies.Rmd",    
    "sequential_strategic.Rmd",
    "trade.Rmd",
    "trade_threat.Rmd",
    "vickrey.Rmd",
    "cuba.Rmd"
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
    q_list, 
    n=1, 
    dir="~/Teaching/game_theory/term/spring2020/exams", 
    name="midterm",
    maxattempts=1,
    points=10
)


