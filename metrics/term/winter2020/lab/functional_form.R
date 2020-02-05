## Script for calculating marginal effects with quadratic terms
##   and interactions

library(tidyverse)
library(wooldridge)
data("sleep75")

## Add experience variable
sleep75 <- sleep75 %>%
  mutate(expersqu = exper^2)


lm1 <- lm(lhrwage~educ+exper+expersqu, data=sleep75)

## Alternatively use I() function:
lm2 <- lm(lhrwage~educ+exper+I(exper^2), data=sleep75)

summary(lm1) 
summary(lm2)  # Results are the same as summary(lm1)

## Print coefficients:
lm1$coefficients # exper is 3, exper squared is 4

## Calculate years of experience
## Change x to set number of years```xx xx
x <- 7 # years of experience
lm1$coefficients[3] + 2*lm1$coefficients[4]*x

## Find turning point for marginal effects
-lm1$coefficients[3]/(2*lm1$coefficients[4])

## Interactions

## Create sleep hours variable
sleep75 <- sleep75 %>%
    mutate(sleep_hours = sleep/60)

## Regression with interaction term
lm_sleep <- lm(lhrwage ~ educ + exper + expersqu +
                   sleep_hours + educ:sleep_hours,
               data = sleep75)
summary(lm_sleep)

## Find marginal effect of education on wages
lm_sleep$coefficients # Print coefficients to get index
x <- 7 # hours of sleep
lm_sleep$coefficients[2] + lm_sleep$coefficients[6]*x


