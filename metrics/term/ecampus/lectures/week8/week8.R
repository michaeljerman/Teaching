library(wooldridge)
library(car)
library(lmtest)

## Het-Robust errors

data(gpa1)

model <- lm(colGPA ~ hsGPA + skipped, data=gpa1)

het_errors <- hccm(model, type="hc2")

coeftest(model, vcov=het_errors)

## BP test

uhat <- residuals(model)

gpa1$uhatsq <- uhat^2

lm_bp <- lm(uhatsq ~ hsGPA + skipped, data=gpa1)

summary(lm_bp)

## White test

gpa1$yhat <- model$fitted.values
gpa1$yhatsq <- gpa1$yhat^2


## GLS
gpa1$colGPAstar <- gpa1$colGPA/sqrt(gpa1$skipped)
gpa1$hsGPAstar <- gpa1$hsGPA/sqrt(gpa1$skipped)
gpa1$skippedstar <- gpa1$skipped/sqrt(gpa1$skipped)

model_gls <- lm(colGPAstar ~ hsGPAstar + skippedstar, data=gpa1)


## FGLS
gpa1$loguhatsq <- log(gpa1$uhatsq)

fgls_3 <- lm(loguhatsq ~ hsGPA + skipped, data=gpa1)

gpa1$hhat <- exp(fgls_3$fitted.values)

gpa1$colGPAstar_fgls <- gpa1$colGPA/sqrt(gpa1$hhat)
gpa1$hsGPAstar_fgls <- gpa1$hsGPA/sqrt(gpa1$hhat)
gpa1$skippedstar_fgls <- gpa1$skipped/sqrt(gpa1$hhat)

model_fgls <- lm(colGPAstar_fgls ~ hsGPAstar_fgls + skippedstar_fgls, data=gpa1)
summary(model_fgls)
