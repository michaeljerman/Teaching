library(wooldridge)
library(car)

## Create fake major data
set.seed(1234)
wage2$major <- sample(c("arts", "soc", "stem"), length(wage2$lwage), replace=T)

## Look at the data
head(wage2)

## Estimate OLS
## Tell R to treat major as a factor variable
model1 <- lm(lwage ~ factor(major) + educ, data=wage2)
summary(model1)

## Test that soc and stem have the same wage
linearHypothesis(model1, "factor(major)soc = factor(major)stem")

## Do it the hard way
wage2$arts <- ifelse(wage2$major == "arts", 1, 0)
wage2$soc <- ifelse(wage2$major == "soc", 1, 0)
wage2$stem <- ifelse(wage2$major == "stem", 1, 0)

## Reproduce model1
model2 <- lm(lwage ~ soc + stem + educ, data=wage2)
summary(model2)

## test if stem and soc have the same wage
## choose soc as the baseline
model3 <- lm(lwage ~ arts + stem + educ, data=wage2)
summary(model3)
