library(ggplot2)

## Parameters
b0 <- -4
b1 <- 3

## Make "population" data
df <- data.frame(x = rnorm(10000),
                 u = rnorm(10000))
df$y <- b0 + b1*df$x + df$u

## Function to create sample of size n from population
sample_fun <- function(n){
    ind <- sample(1:length(df$y), n)
    df_samp <- df[ind,]
    return(df_samp)
}

## Function to perform OLS on sampled data,
##  extract estimate for beta 1
ols_fun <- function(dat){
    model <- lm(y ~ x, data=dat)
    b1hat <- coefficients(model)[2]
    return(b1hat)
}

## Function to return 1000 estimates at sample size n
beta1hat_fun <- function(n){
    beta1hat_vec <- sapply(1:1000, function(x){
        dat <- sample_fun(n)
        beta1hat <- ols_fun(dat)
        return(beta1hat)
    })
    return(beta1hat_vec)
}
    
variance_fun <- function(sample_size){
  beta1vec <- beta1hat_fun(sample_size)
  v <- var(beta1vec)
  return(v)
}

sample_sizes_vec <- seq(100, 1000, by=100)

var_vec <- sapply(sample_sizes_vec, variance_fun)

qplot(x=sample_sizes_vec, y=var_vec, geom="line") +
  geom_smooth(method="lm")
