library(exams)

qdir <- ("~/Teaching/game_theory/questions/exam/")

q_vec <- c(
)

q_list <- as.list(paste0(qdir, q_vec))

exams2canvas(
    q_list, 
    n=1, 
    dir="~/Teaching/game_theory/term/spring2020/exams", 
    name="homework2",
    maxattempts=1,
    points=1
)


