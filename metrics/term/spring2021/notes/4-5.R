library(wooldridge)
library(ggplot2)

# Load the wage2 dataset from wooldridge
data(wage2)

# Get summary statstics about the data
summary(wage2)

# Plot income against education
# Use the qplot() function from ggplot2
qplot(x=educ, y=wage, data=wage2)

# Another way to use qplot
qplot(x=wage2$educ, y=wage2$wage)

# Yet another way
y <- wage2$wage
x <- wage2$educ

qplot(x=x, y=y)

# Estimate the equation for the OLS line
beta1 <- cov(wage2$educ, wage2$wage)/var(wage2$educ)
beta0 <- mean(wage2$wage) - beta1*mean(wage2$educ)

# A better way to get OLS estimates
lm(wage ~ educ, data=wage2)
