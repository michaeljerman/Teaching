Introduction to R
========================================================
author: Introduction to Econometrics
date: Week 1
autosize: true
font-family: times

The R Language
===

This class will use R and RStudio software

- R is an free statistical software package that is commonly used in many disciplines, including economics
  
- RStudio is an "integrated desktop environment" that makes using R much easier





RStudio
===

- R is a command-line program. You type commands line-by-line into a dialog box, then R displays the outputs of the those commands 

- RStudio provides a set of tools to make this process easier. Using RStudio, we can:
  - Execute R commands directly
  - Write R *scripts* (collections of R commands)
  - View graphical output (plots and figures)
  - Write technical reports 
  - And much, much more
  
- RStudio aims to be a "one-stop-shop" for all of our statistical and econometric work


R Basics
===

- If you are viewing these slides in RStudio, you will see four windows in your RStudio session, two on the left and two on the right (stacked on top of one another)

- Start with the window on the bottom-left (the highlighted tab should say "Console")
  
- This is where we interact with R directly
  
Example
===
- Place your cursor in the Console. You'll see a blinking cursor next to a `>` symbol

- Type the following, then press "Enter" on the keyboard:


```r
2 + 2
```
- Note that whenever you see code in a box in these slides, you can copy and paste the contents directly to the console

R Basics
===
The output should look like:


```r
2 + 2
```

```
[1] 4
```

- R was able to correctly calculate that $2+2=4$


R Basics
===
Try typing some other expressions:


```r
2 - 4
-1 + 3
3*4
6/2
2^3
2^(1+3)
```

- The syntax should be familiar to you if you've used a scientific calculator


Variables
===
- R can store numbers (or any other object) as variables
- In the console, type:

```r
x <- 2
```
- This expression takes the number 2 and *assigns* it to the variable `x`
  - The notation "`<-`" is the *assignment operator* in R. Think of it like an arrow---it takes the thing to the right (the "2") and puts it into the thing on the left (the "`x`").
- Now any time you type `x` again in this session, R will know to replace the `x` with 2 before it evaluates the statement



Variables
===
Try the following expressions after assigning `x`:

```r
x 
x^2
x + 7
x*x*x
x/x
```


Vectors
===
- A vector is a list of numbers
- Data can usually be thought of as a vector of observations
- In R, type:

```r
y <- c(5, 3, 7, 8)
```
- Here we have assigned a vector consisting of the numbers 5, 3, 7, and 8 to a variable named `y`
- The command `c()` is a *function*. It tells r to **c**ombine the numbers inside the parentheses into a single object


Vectors
===
Try the following commands:

```r
y
y+1
y^2
y + c(1,2,3,4)
y[1]
y[3]
mean(y)
subset(y, y<7)
mean(subset(y, y<7))
```
- Note that `mean()` and `subset()` are both functions as well. R allows us to nest functions within each other


Opening Files
===
- RStudio allows us to edit and display many file types, including markdown, presentations, and scripts

- You have already opened one file in RStudio: the slides you are viewing now


R Scripts
===
- It's often useful to keep all of our R commands in a single document to refer to later
- If we type the commands in the order we want them to be executed in R, we call this document a *script*
- RStudio executes commands from scripts in R automatically
  - This keeps us from having to type the same commands over and over again
  
R Scripts
=== 
- Open a new script in RStudio by selecting "File", then "New File", then "R Script". A new window widow will open with a blank script
- Try writing an R command in this script file, then press the "Run" button (or press "Control + Enter" on the keyboard)
  - RStudio will send the line of code from the script file to the Console to be executed by R
- R will ignore any line that begins with `#`. This is useful if we want to write notes or other comments in our scripts

Example Script
===

```r
# This script creates a vector, then calculates the mean of the positive elements of the vector

# Create the vector
x <- c(-4, 4.2, 7.2, -0.2)

# Create a new vector that is just the positive elements
y <- subset(x, x>0)

# Calculate the mean
mean(y)
```


Random Variables
===
- R is able to generate (pseudo) random variables from a variety of distributions

```r
# Draw 500 observations from a random distribution with mean 4 and standard deviation 2
x <- rnorm(500, mean=4, sd=2)

# Calculate the mean and standard devation of the sample:
mean(x)
sd(x)
sqrt(var(x))

# Plot the observations in a histogram
hist(x)
```


Sampling Distributions
===
- Recall that the sample mean of a random variable $X$ is:
$$\bar{x} = \frac{1}{n} \sum_{i=1}^{n} x_i$$
- Since each sample $x_i$ is itself a random variable, the sample mean $\bar{x}$ is a random variable. The variance of $\bar{x}$ is:
$$var(\bar{x}) = \frac{\sigma_X^2}{n}$$
- A ($1-\alpha$) confidence interval for $\bar{x}$ is:
$$\left(\bar{x} - z_{\alpha/2}*\sqrt{\sigma^2_X/n},~~ \bar{x} + z_{\alpha/2}*\sqrt{\sigma^2_X/n} \right)$$


Sampling Distributions in R
===

```r
# Sample size
n <- 100

# mean and standard deviation of random variable
mu <- 10
sigma <- 4

# Significance level 
alpha = 0.05
```

Sampling Distributions in R, continued
===

```r
# Create random sample from normal distribution
x <- rnorm(n, mean=mu, sd=sigma)

# Calculate mean and variance of random variable
xbar <- mean(x)
varx <- sigma^2/n

# Find z alpha
zalpha <- qnorm(1-alpha/2)

# Confidence interval
c(xbar - zalpha*sqrt(varx), xbar + zalpha*sqrt(varx))
```
  
General Notes
===
- This might all appear to be quite daunting, especially if you have not had any programming experience before this class. That's OK! It will get easier as the course goes along.
- You should expect to make lots of mistakes and get lots of errors. That's part of programming, even for professionals!
- Ask questions early and often. The course instructor and your classmates can answer questions on Piazza.
- Google is your friend. There are many, many great resources on the internet that can be found from a Google search.
- If you use Twitter, "#rstats" gets you access to a large and welcoming pool of professional R developers and users
