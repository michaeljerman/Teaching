library(wooldridge)
library(ggplot2)
data(wage2)

## Simple regression model
slr <- lm(wage ~ educ, data=wage2)
summary(slr)

## Scatter plots
qplot(y=wage, x=educ, data=wage2) +
  geom_smooth(method="lm")

qplot(y=wage, x=IQ, data=wage2)
qplot(y=educ, x=IQ, data=wage2)

qplot(y=wage2$wage, x=wage2$IQ)

## Multiple regression model
mlr <- lm(wage ~ educ + IQ, data=wage2)
summary(mlr)

###########################################
############################################
## Calculate OVB

## Extract the coefficients
beta1tilde <- coefficients(slr)["educ"]
beta2hat <- coefficients(mlr)["IQ"]
beta1hat <- coefficients(mlr)["educ"]

## delta1
delta1hat <- (beta1tilde - beta1hat)/beta2hat

## OVB:
delta1hat*beta2hat

## Calculate delta1hat by OLS
x2regression <- lm(IQ ~ educ, data=wage2)
summary(x2regression)
