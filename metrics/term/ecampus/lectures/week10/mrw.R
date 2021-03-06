library(pwt10)
library(car)
df85 <- pwt10.0[pwt10.0$year == 1985, ]

Y <- df85$rgdpna
L <- df85$emp

logYL <- log(Y/L)


I <- df85$cda - df85$ccon

logs <- log(I/df85$cgdpe)


df60 <- pwt10.0[pwt10.0$year == 1960, ]
emp60 <- df60$emp

emp85 <- df85$emp

n <- (log(emp85) - log(emp60))/25


logngdelta <- log(n + 0.05)



h <- df85$hc
