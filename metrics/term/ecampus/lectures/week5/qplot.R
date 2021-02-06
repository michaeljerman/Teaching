library(ggplot)
library(ggshadow) # https://github.com/marcmenem/ggshadow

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

df_gg <- data.frame(n = seq(100, 1000, 100))
df_gg$var <- sapply(df_gg$n, function(x) var(beta1hat_fun(x)))
df_gg$iter <- 1
                    
p_var <- qplot(x=n, y=var, data=df_gg, color=factor(iter), fill=factor(iter)) +
    geom_glowline() +
    guides(color="none", fill="none") +
    xlab("Sample Size") +
    ylab("OLS Variance") +
    ggtitle("Variance of OLS Estimate by Sample Size") +
    theme(plot.background = element_rect(fill = "#190132"),
          panel.background = element_rect(fill = "#190132"),
          axis.title = element_text(color="white"),
          plot.title = element_text(color="white"))


 

    
