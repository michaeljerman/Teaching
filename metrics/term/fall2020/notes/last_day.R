library(wooldridge)

table(beauty$looks)

super_model <- lm(lwage ~ educ + exper + expersq + looks, 
                  data=beauty)
summary(super_model)

top_model <- lm(lwage ~ educ + exper + expersq + factor(looks),
                data=beauty)
summary(top_model)

beauty$looks1 <- ifelse(beauty$looks == 1, 1, 0)
beauty$looks2 <- ifelse(beauty$looks == 2, 1, 0)
beauty$looks3 <- ifelse(beauty$looks == 3, 1, 0)
beauty$looks4 <- ifelse(beauty$looks == 4, 1, 0)
beauty$looks5 <- ifelse(beauty$looks == 5, 1, 0)

model_idiot <- lm(lwage ~ educ + exper + expersq + 
                    looks1 + looks2 + looks3 + looks4 + looks5,
                  data=beauty)
summary(model_idiot)

## married regression
married_reg <- lm(married ~ lwage + exper + looks, 
                  data=beauty)
summary(married_reg)

## Get the p(married)hat predicted values
beauty$marriedhat <- married_reg$fitted.values

## Count the number of marriedhats greater than one
table(beauty$marriedhat > 1)
sum(beauty$marriedhat > 1)
sum(beauty$marriedhat < 0)
