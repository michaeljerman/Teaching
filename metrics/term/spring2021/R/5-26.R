library(wooldridge)
library(car)
library(lmtest)
library(ggplot2)

data(wage2)

model1 <- lm(lwage ~ educ + exper, wage2)
summary(model1)

qplot(x = educ, y = lwage, data=wage2)
qplot(x = exper, y = lwage, data=wage2)

## Run a BP test
## First calculate fitted residuals
uhat <- model1$residuals
uhat2 <- uhat^2
wage2$uhat2 <- uhat2

## Estimate uhat equation
bp_model <- lm(uhat2 ~ educ + exper, data = wage2)
summary(bp_model)

## Conduct the F-test educ = exper = 0
linearHypothesis(bp_model, c("exper = 0", "educ = 0"))

## Fail to reject at 10% level, NO evidence of heteroskedasticity

## BP test with my df data frame
model2 <- lm(y ~ x, data = df)
df$uhat2 <- model2$residuals^2

bp_model2 <- lm(uhat2 ~ x, data = df)
summary(bp_model2)

qplot(x = x, y = y, data = df)
qplot(x = x, y = uhat2, data = df) + geom_smooth(method="lm")

## Robust standard errors
summary(model1)

v <- hccm(model1, type = "hc2")
coeftest(model1, vcov = v)
coeftest(model1)

v2 <- hccm(model2, type = "hc2")
coeftest(model2, vcov = v2)
coeftest(model2)

sqrt(diag(v))
coeftest(model2, vcov = hccm(model2, type = "hc2"))
hetsummary <- function(model){
  coeftest(model, vcov = hccm(model, type = "hc2"))
}
hetsummary(model1)
hetsummary(model2)

## White test
wage2$yhat <- model1$fitted.values
wage2$yhat2 <- model1$fitted.values^2

white_model <- lm(uhat2 ~ yhat + yhat2, wage2)
summary(white_model)

## Fail to reject

## Test the circle data
df$yhat <- model2$fitted.values
df$yhat2 <- df$yhat^2
white_model2 <- lm(uhat2 ~ yhat + yhat2, data = df)
summary(white_model2)
## Reject H0, errors are heteroskedastic