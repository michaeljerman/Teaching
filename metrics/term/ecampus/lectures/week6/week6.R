library(wooldridge)
library(stargazer)
library(lm.beta)

## Load the data
data(bwght)

## estimate the baseline model
model1 <- lm(bwght ~ cigs + faminc, data=bwght)

## Display the results as a table
stargazer(model1, type="text")

## estimate the lbs model
model2 <- lm(bwghtlbs ~ cigs + faminc, data=bwght)
stargazer(model2, type="text")

## estimate the packs model
model3 <- lm(bwght ~ packs + faminc, data=bwght)
stargazer(model3, type="text")

## Display all three models on same table
stargazer(model1, model2, model3, type="text")

## Quadratic model
data(wage1)

quad_model <- lm(wage ~ exper + expersq, data=wage1)

stargazer(quad_model, type="text")

## Save coefficients
beta1 <- coefficients(quad_model)[2]
beta2 <- coefficients(quad_model)[3]

## Find marginal effect for 1 year experience
beta1 + 2*beta2*1

## Find the turning point
-beta1/(2*beta2)

## Interaction terms
data(sleep75)

sleep75$expersq <- sleep75$exper^2

model_sleep <-lm(lhrwage ~ educ + exper + expersq +
                     sleep, data = sleep75)
stargazer(model_sleep, type="text")

## Interact sleep with education
model_sleep_int <-lm(lhrwage ~ educ + exper + expersq +
                     sleep + sleep:educ, data = sleep75)
stargazer(model_sleep_int, type="text")

## Standardized variables
data(lawsch85)

lawsch85$zLSAT <- scale(lawsch85$LSAT)

m_lsat <- lm(lsalary ~ LSAT + GPA + rank, data=lawsch85)

m_zlsat <- lm(lsalary ~ zLSAT + GPA + rank, data=lawsch85)

stargazer(m_lsat, m_zlsat, type="text")

## Beta coefficients

m_beta <- lm.beta(m_lsat)

summary(m_beta)


