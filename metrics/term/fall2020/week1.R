# use the c() function to create a vector of data
x <- c(15.6, 16.2, 22.5, 20.5, 16.4, 19.4, 16.6, 17.9, 12.7, 13.9)

# calculate the sample mean of x
xbar <- sum(x)/length(x)

# alternatively, use the mean()
xbar2 <- mean(x)

# calculate standard deviation of x
s <- sd(x)

# calculate t statistic
# null hypothesis: mu=20
mu <- 20
n <- length(x)

t <- (xbar - mu)/(s/sqrt(n))

# find t crit
# use the qt() function
tcrit <- qt(0.01, n-1)

# Alternatively, find the p-value
p <- pt(t, n-1)
