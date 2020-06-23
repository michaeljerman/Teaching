## Set parameters
## Edit these based on numbers from problem
mu <- -3.9 # From null hypothesis
xbar <- -6.9
n <- 10000
sd <- 150

## Draw distribution
x <- seq(mu - 5, mu + 5, .01)
f <- function(x) dnorm(x, mean=mu, sd=sd/sqrt(n))
curve(f(x), xlim=c(mu-5, mu+5),
      main=paste0("X ~ N(", mu, ",", sd/sqrt(n), ")"))
abline(v=c(mu, xbar, mu+(mu-xbar)), lty=2)
text(x=c(mu, xbar, mu+(mu-xbar)), y=f(c(mu, xbar, mu+(mu-xbar)))/2,
     labels=c(mu, xbar, round(mu+(mu-xbar), digits=2)), pos=c(4,4,2))

## Shade tails
## Lower tail
min <- mu - 5
max <- xbar
shade.x <- c(min, seq(min, max, 0.01), max)
shade.y <- c(0, f(seq(min, max, 0.01)), 0)
polygon(shade.x, shade.y, col="blue")
## Upper tail
min.u <- mu+(mu-xbar)
max.u <- mu+5
shade.x.up <- c(min.u, seq(min.u, max.u, 0.01), max.u)
shade.y.up <- c(0, f(seq(min.u, max.u, 0.01)), 0)
polygon(shade.x.up, shade.y.up, col="blue")



