library(wooldridge)
library(ggplot2)

data(wage2)

qplot(x=educ, y=wage, data=wage2)

## Calculate beta1hat
x <- wage2$educ
y <- wage2$wage
beta1hat <- cov(x, y)/var(x)

## Calculate beta0hat
beta0hat <- mean(y) - (beta1hat*mean(x))

## Calculate OLS estimates
lm(wage ~ educ, data=wage2)

## Estimate a log-log model
## First, create a new leduc variable
wage2$log_educ <- log(wage2$educ)

loglogmodel <- lm(lwage ~ log_educ, data=wage2)
summary(loglogmodel)
