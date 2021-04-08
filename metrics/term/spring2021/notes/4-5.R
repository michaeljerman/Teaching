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

# Calculate R-squared from the regression
# Save the OLS output as a variable
model1 <- lm(wage ~ educ, data=wage2)

# Get more information about the regression using summary()
summary(model1)

# Log-log regression
# Method 1: Transform the variables in the data frame
wage2$log_wage <- log(wage2$wage)
wage2$log_educ <- log(wage2$educ)

# estimate the model
loglog_model <- lm(log_wage ~ log_educ, data=wage2)
summary(loglog_model)

# Alternative method
loglog_model2 <- lm(I(log(wage)) ~ I(log(educ)), data=wage2)
summary(loglog_model2)
