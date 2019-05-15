library(tidyverse)
library(pwt9)




clm <- function(Kt, Lt){
    kt <- Kt/Lt
    kt + 0.5*kt^(1/3) - 0.05*kt
}

K <- rep(100, 100)
L <- rep(100, 100)
for (t in 2:100){
    L[t] <- L[t-1]*(1 + 0.03)
    kt <- clm(K[t-1], L[t-1])
    K[t] <- kt*L[t]
}

df <- data_frame(labor = L, capital = K)
summary(df)

df$capital_perworker <- df$capital/df$labor
df$output <- df$capital^(1/3)*df$labor^(2/3)
df$output_perworker <- df$output/df$labor

square <- function(x) x^2
double <- function(x) 2*x

y <- square(3)
z <- double(y)

z <- double(square(3))

z <- square(3) %>% double()

df <- data_frame(L = L, K = K)
df1 <- mutate(df, k = K/L, Y = K^(1/3)*L^(2/3), y = Y/L)

df <- data_frame(labor = L, capital = K) %>%
    mutate(capital_perworker = capital/labor,
           output = capital^(1/3)*labor^(2/3),
           output_perworker = output/labor)

data("pwt9.0")

unique(pwt9.0$country)

usa <- pwt9.0 %>%
    filter(isocode == "USA" | isocode == "CAN") %>%
    rename(gdp = rgdpna,
           capital = rkna,
           workers = emp,
           cons = rconna) %>%
    mutate(alpha = 1 - labsh) %>% 
    select(gdp, capital, workers, pop, delta, alpha, cons, year, hc, country) %>%
    mutate(gdp_percap = gdp/pop,
           gdp_perworker = gdp/workers,
           gdp_growth = gdp/lag(gdp) - 1,
           gdp_growth_log = log(gdp/lag(gdp)))
    

n <- 65
ytpn <- usa$gdp[n]
yt <- usa$gdp[1]
(ytpn/yt)^(1/n) - 1

log(ytpn/yt)/65


p <- ggplot(usa)

p + geom_line(aes(x=year, y=log(gdp/workers), color=country)) +
    theme_bw()

