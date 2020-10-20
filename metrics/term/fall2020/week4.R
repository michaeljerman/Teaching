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
