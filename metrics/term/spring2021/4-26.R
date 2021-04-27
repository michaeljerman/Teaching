library(wooldridge)
library(car)
# install.packages("car")

model1 <- lm(wage ~ educ + exper, data=wage2)
summary(model1)

# Test H0: b1 = 50
linearHypothesis(model1, "educ = 50")

# Test H0: b2 = 0
linearHypothesis(model1, "exper = 0")
