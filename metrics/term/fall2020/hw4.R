library(wooldridge)
data(wage2)

model1 <- lm(log(wage) ~ educ, data=wage2)
summary(model1)

model2 <- lm(log(wage) ~ educ + KWW, data=wage2)
summary(model2)

## OVB
## (beta1 from model1 - beta1 from model2)
0.059839 - 0.043620

## "cleaner" way to calculate
coefficients(model1)[2] - coefficients(model2)[2]

## calculate delta1hat
model3 <- lm(KWW ~ educ, data=wage2)
summary(model3)

## delta1hat*beta2hat
1.3497*0.012017

########################################
## Question 5
########################################

## simple regression models
q5_model1 <- lm(log(wage) ~ educ, data=wage2)

## multiple regression model
q5_model2 <- lm(log(wage) ~ educ + IQ, data=wage2)

summary(q5_model1)
summary(q5_model2)

coefficients(q5_model1)[2] - coefficients(q5_model2)[2]
