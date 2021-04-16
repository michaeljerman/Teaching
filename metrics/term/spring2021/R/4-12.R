library(wooldridge)
data(wine) # Not necessary

model1 <- lm(deaths ~ alcohol, data=wine)
summary(model1)

## Calculate standard error by "hand"
## Start with sigma squared hat
n <- length(wine$alcohol)
uhat <- model1$residuals
sigma_hat_squared <- (1/(n-2))*sum(uhat^2)
sigma_hat <- sqrt(sigma_hat_squared)
var_beta1hat <- sigma_hat_squared/sum(wine$alcohol^2)
se_beta1hat <- sigma_hat/sqrt(var_beta1hat)
