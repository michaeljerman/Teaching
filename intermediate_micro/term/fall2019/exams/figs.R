library(tidyverse)

norm_fun <- function(x){
    x^2
}

p <- ggplot(data.frame(x = c(0.1,10)), aes(x=x)) +
    stat_function(fun=norm_fun) +
    theme_classic() +
    xlab("Quantity of good 1") +
    ylab("Income") +
    scale_x_continuous(expand = c(0, 0), limits=c(0,7)) +
    scale_y_continuous(expand = c(0, 0), limits=c(0,50))
p

ggsave(p, file="images/normal.png", width=4, height=3)


gif_fun <- function(x){
    10/x
}

p1 <- ggplot(data.frame(x = c(0.1,10)), aes(x=x)) +
    stat_function(fun=gif_fun) +
    theme_classic() +
    xlab("Quantity of good 1") +
    ylab("Price of good 1") +
    scale_x_continuous(expand = c(0, 0), limits=c(0,2.5)) +
    scale_y_continuous(expand = c(0, 0), limits=c(0,50))
p1

ggsave(p1, file="images/giffen.png", width=4, height=3)
