library(wooldridge)
library(ggplot2)

data(wage2)

model <- lm(lwage ~ married + educ, data=wage2)

ggplot(wage2, aes(x=educ, y=lwage)) +
    geom_point(aes(color=factor(married), shape=factor(married))) + 
    geom_abline(slope=coefficients(model)["educ"],
                intercept=coefficients(model)[1],
                color="red") +
    geom_abline(slope=coefficients(model)["educ"],
                intercept=coefficients(model)[1] +
                    coefficients(model)[2],
                color="blue") +
    xlab("Education") +
    ylab("Log Wage") +
    scale_color_discrete(name="Married Dummmy") +
    scale_shape_discrete(name="Married Dummmy") +
    theme_bw()


## Perfectly collineaer dummies
wage2$unmarried <- 1 - wage2$married

model_col <- lm(lwage ~ married + unmarried + educ, data=wage2)

summary(model_col)

  
## ordinal variables
data(beauty)

model_ord <- lm(lwage ~ educ + exper + factor(looks), data=beauty)


## Interactions
data(wage1)

dummy_interact <- lm(lwage ~ female + married + female:married + educ, data=wage1)

summary(dummy_interact)

## Slope interactions
slope_interact <- lm(lwage ~ female + married + female:married + educ, data=wage1)

summary(slope_interact)

## LPM
lpm <- lm(married ~ lwage + exper + looks, beauty)
summary(lpm)

