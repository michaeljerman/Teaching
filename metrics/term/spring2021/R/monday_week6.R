library(wooldridge)
library(car)

data(gpa1)

model1 <- lm(colGPA ~ hsGPA + skipped + alcohol, data=gpa1)
summary(model1)

## Test if beta2=beta3
linearHypothesis(model1, "skipped=alcohol")

## Test if beta2=beta3=-0.05
## Note that this is the same as:
## beta2 = -0.05 AND beta3 = -0.05
## Include both statements as a vector
linearHypothesis(model1, c("skipped=-0.05", "alcohol=-0.05"))

## Calculate F by hand for beta2=beta3 test
urmodel <- model1
rmodel <- lm(colGPA ~ hsGPA + I(skipped + alcohol), gpa1)
summary(rmodel)

## Save R-squareds from models
r2ur <- summary(urmodel)$r.squared
r2r <- summary(rmodel)$r.squared

## Calculate F
n <- length(gpa1$colGPA)
k <- 3
F <- ((r2ur - r2r)/(1 - r2ur))*(n-k-1)

## Note that this F is the same as linearHypothesis() F
## The summary() function automatically reports the results of
## an F test of the hypothesis:
## hsGPA = skipped = alcohol = 0
## Same as:
linearHypothesis(model1, c("hsGPA = 0", "skipped = 0", 
                           "alcohol = 0"))