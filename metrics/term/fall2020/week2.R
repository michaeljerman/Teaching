library(wooldridge)
library(ggplot2)

data(wage2)

## get summaries of the variables
summary(wage2)

## Look at a plot of wage vs education
## Use qplot() -- "quick plot"
qplot(x=educ, y=wage, data=wage2)

## Calculate beta1hat
x <- wage2$educ
y <- wage2$wage
beta1hat <- cov(x, y)/var(x)

## Calculate beta0hat
beta0hat <- mean(y) - (beta1hat*mean(x))

## Plot our estimated line
qplot(x=educ, y=wage, data=wage2) +
  geom_abline(intercept=beta0hat, slope=beta1hat, color="blue")
