# define shaded region
from.z <- 50
## to.z <- qnorm(.025)
to.z <- 70

S.x  <- c(from.z, seq(from.z, to.z, 0.01), to.z)
S.y  <- c(0, dnorm(seq(from.z, to.z, 0.01), 61, 9), 0)


png("x.png", height=300, width=600)
curve(dnorm(x,61,9), xlim=c(31,91), main="Distribution of Race Times X", xlab="x", ylab="f(x)", ylim=c(0,0.05), yaxs="i")
polygon(S.x,S.y, col="red")
dev.off()


# define shaded region
from.z <- -1.22
## to.z <- qnorm(.025)
to.z <- 1

S.x  <- c(from.z, seq(from.z, to.z, 0.01), to.z)
S.y  <- c(0, dnorm(seq(from.z, to.z, 0.01), 0, 1), 0)


png("z.png", height=300, width=600)
curve(dnorm(x,0,1), xlim=c(-3,3), main="Distribution of Standard Normal Z", xlab="z", ylab="f(z)", ylim=c(0,0.45), yaxs="i")
polygon(S.x,S.y, col="red")
dev.off()


# define shaded region
from.z <- -3
## to.z <- qnorm(.025)
to.z <- 1

S.x  <- c(from.z, seq(from.z, to.z, 0.01), to.z)
S.y  <- c(0, dnorm(seq(from.z, to.z, 0.01), 0, 1), 0)


png("z_1.png", height=300, width=600)
curve(dnorm(x,0,1), xlim=c(-3,3), main="P(Z < 1)", xlab="z", ylab="f(z)", ylim=c(0,0.45), yaxs="i")
polygon(S.x,S.y, col="green")
dev.off()


# define shaded region
from.z <- -3
## to.z <- qnorm(.025)
to.z <- -1.22

S.x  <- c(from.z, seq(from.z, to.z, 0.01), to.z)
S.y  <- c(0, dnorm(seq(from.z, to.z, 0.01), 0, 1), 0)


png("z_n122.png", height=300, width=600)
curve(dnorm(x,0,1), xlim=c(-3,3), main="P(Z < -1.22)", xlab="z", ylab="f(z)", ylim=c(0,0.45), yaxs="i")
polygon(S.x,S.y, col="blue")
dev.off()
