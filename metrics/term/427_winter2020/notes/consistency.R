## This script simulates OLS under a variety of sample sizes

## Load required packages
library(tidyverse)

## Set parameters
beta0 <- 0
beta1 <- 1
sigma <- 1
```

N <- 1e5 # 1 times 10^5

## Create data
X <- runif(N) # Create N observations of X
u <- rnorm(N, mean=0, sd=sigma)
Y <- beta0 + beta1*X + u

## Save generated data as dataframe:
df <- data.frame(Y=Y, X=X)
```


## Function to return estimate of beta1 given sample size n
beta1_est <- function(n){
    ## Create a new data frame from the original
    ## Subset df, take the first n observations
    ## The filter() function will create a subset
    ## The row_number() function does exactly
    ##   what you think it does
    df_temp <- df %>%
        filter(row_number() <= n)
    ## Run OLS on this sample
    lm_temp <- lm(Y ~ X, data=df_temp)
    ## Save the beta1 coefficient
    beta1hat <- lm_temp$coefficients[2]
    ## Return beta1hat as the output of the function
    return(beta1hat)
}


## Map the function over sequence of n
samp_size <- seq(100, 10000, by=100) 
beta1_vec <- sapply(samp_size, beta1_est)

## Combine the vectors into a dataframe
df_estimation <- data.frame(beta1 = beta1_vec,
                            n = samp_size)

## Plot the results
qplot(x=n, y=beta1, data=df_estimation,
      geom="line")


