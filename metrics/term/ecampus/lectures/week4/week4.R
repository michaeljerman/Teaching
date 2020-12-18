library(wooldridge)
library(car)

## Load the data
data(lawsch85)

## View the variable descriptions
?lawsch85

## Estimate model
lm1 <- lm(lsalary ~ LSAT + GPA + rank, data=lawsch85) 
summary(lm1)

## Find critical value for one-sided test
qt(0.95, 138)

## Find critical value for two-sided test
qt(0.975, 138)

## Test non-zero hypothesis
library(car)
linearHypothesis(lm1, "GPA = 1")

## Find confidence intervals
confint(lm1, level=0.95)
confint(lm1, level=0.99)

## Multiple hypothesis test
linearHypothesis(lm1, "LSAT = GPA")
