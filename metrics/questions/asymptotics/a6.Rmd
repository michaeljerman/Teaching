Question
========

Consider the `wage1` dataset from the `wooldridge` pacakge.

Suppose we are trying to decide between two different models. Model 1 is:

$$wage = \beta_0 + \beta_1 educ + \beta_2 exper + \beta_3 tenure + u,$$

while model 2 is:

$$\log(wage) = \beta_0 + \beta_1 educ + \beta_2 exper + \beta_3 tenure + u.$$

Using R, estimate the two models:

```{r, eval=F}
model_1 <- lm(wage ~ educ + exper + tenure, data=wage1)
model_2 <- lm(log(wage) ~ educ + exper + tenure, data=wage1)
```

Next, plot a histogram of the estimated residuals with the `hist()` function:

```{r, eval=F}
hist(model_1$residuals)
hist(model_2$residuals)
```

Recall that assumption 6 is:

$$u \sim N(0, \sigma^2)$$

Based on the histograms produced above, for which model do you think assumption 6 most likely holds? Briefly explain your answer.







Meta-information
================
extype: num
exsolution: 0
