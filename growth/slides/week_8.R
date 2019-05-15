library(tidyverse)
library(pwt9)

data("pwt9.0")

df <- pwt9.0 %>%
    filter(isocode == "USA" | isocode == "MEX") %>%
    rename(Y = rgdpna,
           L = emp,
           K = rkna,
           d = delta,
           C_plus_G = rconna,
           C_plus_G_plus_I = rdana,
           h = hc) %>%
    mutate(I = C_plus_G_plus_I - C_plus_G,
           s = I/Y,
           a = 1 - labsh,
           A = Y/(K^a*(h*L)^(1-a)),
           Z = A^(1/(1-a)),
           productivity = log(Z),
           capital = a*log(K),
           labor = (1-a)*log(L),
           human_capital = (1-a)*log(h),
           y = Y/L,
           k = K/L)

usa <- df %>% filter(isocode=="USA")

mex <- df %>% filter(isocode=="MEX")

y_ratio <- mex$y/usa$y

k_ratio <- mex$k^mex$a/usa$k^usa$a
h_ratio <- mex$h^(1-mex$a)/usa$h^(1-usa$a)

A_ratio <- y_ratio/(k_ratio*h_ratio)


y_hat_usa <- log(usa$y[65]/usa$y[1])/65
A_hat_usa <- log(usa$A[65]/usa$A[1])/65
k_hat_usa <- log(usa$k[65]/usa$k[1])/65
h_hat_usa <- log(usa$h[65]/usa$h[1])/65

a_mean_usa <- mean(usa$a)

A_hat_usa
a_mean_usa*k_hat_usa
(1-a_mean_usa)*h_hat_usa


y_hat_mex <- log(mex$y[65]/mex$y[1])
A_hat_mex <- log(mex$A[65]/mex$A[1])
k_hat_mex <- log(mex$k[65]/mex$k[1])
h_hat_mex <- log(mex$h[65]/mex$h[1])

a_mean_mex <- mean(mex$a)

A_hat_mex
a_mean_mex*k_hat_mex
(1-a_mean_mex)*h_hat_mex



usa <- df %>%
    filter(isocode=="USA") %>%
    select(productivity, capital, labor, human_capital, year) %>%
    gather(key="component", value="share", -year)

ggplot(usa) + geom_area(aes(x=year, y=share, fill=component))


mex <- df %>%
    filter(isocode=="MEX") %>%
    select(productivity, capital, labor, human_capital, year) %>%
    gather(key="component", value="share", -year)

ggplot(mex) + geom_area(aes(x=year, y=share, fill=component))




