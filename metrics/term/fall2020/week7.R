library(ggplot2)

## "Don't repeat yourself"
## Instead, use functions to automate tasks that you want run
## over and over again

## Example function
## I want to add 2 to some number

1 + 2
2 + 2
3 + 2

## How do I automate this?
## Write a function that adds 2 to whatever variable I put in the
## function

add_two <- function(x) {
  x + 2
}

## write some simulations
## think about a simple linear regression
## y = b0 + b1*x + u
## We get to decide what the population parameters are

b0 <- 5
b1 <- 3.4

## Simulate some data
x <- rnorm(100)
u <- rnorm(100)

y <- b0 + b1*x + u

## Estimate the model
model1 <- lm(y ~ x)
summary(model1)

## Generate a population data set
df <- data.frame(x = rnorm(1e5))
u <- rnorm(1e5)
df$y <- b0 + b1*df$x + u

## The econometricians in our simulation randomly sample the 
## population data and perform OLS
## Write a function that returns the result of the ols estimation
## For a given sample size

ols_estimate <- function(n){
  index <- sample(seq(1,1e5), n)
  df_samp <- df[index, ]
  ols <- lm(y ~ x, data=df_samp)
  coefficients(ols)[2]
}

ols_estimate(10)

## Our econometricians estimate this model 100 times on a sample
## size of 100

samp_size_100 <- sapply(seq(1,100), function(x) ols_estimate(100))

## look at the variance of these estimates
hist(samp_size_100, xlim=c(3, 3.8))

samp_size_10k <- sapply(seq(1,100), function(x) ols_estimate(10000))

hist(samp_size_10k, xlim=c(3, 3.8))

var_samp <- sapply(seq(100, 10000, by=100), function(x){
  est <- ols_estimate(x)
  var(est)
})

plot(seq(100, 10000, 100), var_samp)
