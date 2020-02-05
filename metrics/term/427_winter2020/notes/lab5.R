library(tidyverse)
library(wooldridge)
library(car)
library(stargazer)

data("lawsch85")



## Multiple linear regression
lm1 <- lm(lsalary ~ LSAT + GPA + rank, data=lawsch85)
stargazer(lm1, type="text")

## Test the hypothesis that beta_lsat = beta_gpa
linearHypothesis(lm1, "LSAT = GPA")

## Test beta_gpa = 1
summary(lm1)

## Find critical t-value
qt(0.025, df=138)

linearHypothesis(lm1, "GPA = 1")

## Test beta_gpa = beta_lsat = 0
r2ur <- summary(lm1)$r.squared

## Estimate restricted model
lmr <- lm(lsalary ~ rank, data=lawsch85)
r2r <- summary(lmr)$r.squared

f <- ((r2ur - r2r)/r2ur)*(138/2)

## Find critical F
qf(0.95, df1 = 2, df2=138)

## Using linearHypothesis()
linearHypothesis(lm1, c("LSAT=0", "GPA=0"))

ggplot(lawsch85) + 
  geom_point(aes(x=LSAT, y=lsalary, color=GPA)) +
  scale_color_gradientn(colors=rainbow(8)[7:8]) +
  theme_bw()

qplot(x=LSAT, y=lsalary, color=GPA, data=lawsch85)
