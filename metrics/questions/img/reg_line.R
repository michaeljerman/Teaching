library(tidyverse)
library(latex2exp)

set.seed(5)
x <- runif(10)*10
u <- rnorm(10)*3

y <- 20 - 2*x + u

p <- ggplot(data.frame(x=x, y=y)) +
    geom_point(aes(x=x, y=y)) +
    theme_bw() +
    geom_abline(slope=-2, intercept=20) +
    scale_x_continuous(limits=c(0,12), expand=c(0,0), breaks=c(0, round(x[6],2), 10)) +
    scale_y_continuous(limits=c(0,25), expand=c(0,0), breaks=c(0, round(y[6] - u[6],2), round(y[6],2), 20)) +
    geom_segment(x=x[6], y=0, xend=x[6], yend=(y[6]-u[6]), linetype="dotted", color="red") +
    geom_segment(x=x[6], y=y[6], xend=x[6], yend=(y[6] - u[6]), linetype="dotted", color="red") +
    geom_segment(x=0, y=y[6], xend=x[6], yend=y[6], linetype="dotted", color="red") +
    geom_segment(x=0, y=y[6]-u[6], xend=x[6], yend=y[6]-u[6], linetype="dotted", color="red") +
    geom_segment(x=2, y=16, xend=2.3, yend=16, linetype="solid", size=.2, color="blue") +
    geom_segment(x=2.3, y=16, xend=2.3, yend=15.4, linetype="solid", size=.2, color="blue") +
    annotate("text", x=2.6, y=16.5, label="-2", color="blue") +
    geom_point(x=x[6], y=y[6], color="red", size=2) +
    annotate("text", x=x[6], y=y[6]+1.5, label="observation i", color="red") 
    
ggsave(filename="reg_line.png", p, scale=.5)
