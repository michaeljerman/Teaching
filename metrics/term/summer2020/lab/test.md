Simple Linear Regression in R
========================================================
author: Econ 427
date: Winter 2020
autosize: true
font-family: times



R Packages
=======
- Packages are collections of functions and objects that are coded by the R community
- These packages can be helpful for performing statistical analysis, loading datasets, creating graphs, etc
- One of the most commonly used packages is the `tidyverse`
  - A collection of commonly used packages that make manipulating and visualizing data much easier
- We will also use the `wooldridge` package, which provides various datasets used in the Wooldridge textbook


Installing packages
================
- In the RStudio console, type:

```r
install.packages("tidyverse")
```
- Note that this might take quite a while to install (~15 minutes)
- Next install the `wooldridge` package:

```r
install.packages("wooldridge")
```
- We can also install packages from the "Packages" tab in the bottom-right window of RStudio

Loading packages
=============
- We only need to install packages once on our computer
- Each time we want to use a package, we have to tell R to load it first
- Create a new R script in RStudio, then at the top of the script write:

```r
library(tidyverse)
library(wooldridge)
```
- The first lines of our script are almost always used to load the packages that we will need later

Other Packages (Optional)
============
- The Hanck textbook makes frequent use of the `AER` package, which contains more datasets and econometric tools (`install.packages("AER")`)
- The Colonescu text has their own package of data and tools. This is a little harder to install:


```r
install.packages("devtools")
devtools::install_git(
  "https://github.com/ccolonescu/PoEdata"
)
```
- You will frequently see references to other packages. Most can be installed with the `install.packages()` function, then initialized with the `library()` function


Dataframes
==================
- Most data in R is stored as a "dataframe" object
- Dataframes are similar to Excel spreadsheets
- Load the `wine` dataframe into R by adding the following line to your script:

```r
data(wine)
```
- Make sure to execute the `library(wooldridge)` command first, or else you will get an error
- A new object called `wine` will appear in the "Environment" tab
- Type:

```r
summary(wine)
```

Scatterplots
=====================
- Suppose we are interested in the relationship between alcohol consumption and the death rate across countries
- We can plot the data on a scatterplot

```r
qplot(x=alcohol, y=deaths, data=wine)
```
- The function `qplot()` makes a "quick plot"
- The arguments are the variables for the x and y axes, and the dataset to use
  
Adding a Regression Line
===============

```r
qplot(x=alcohol, y=deaths, data=wine) + 
	geom_smooth(method="lm")
```

- Note that this is a single command, I split it over multiple lines to preserve horizontal space on the slides/script
- We are using "grammar of graphics" syntax---just add the features to the graph that we want

Fancy Grammar of Graphics Example
===========================

```r
ggplot(wine) + 
	geom_smooth(aes(x = alcohol, y = deaths), method="lm") +
	geom_point(aes(x = alcohol, y = deaths)) +
	geom_text(aes(x = alcohol, y = deaths, label = country), 
	          nudge_y=10, color="grey") +
	ggtitle("Alcohol Consumption and Death Rates") + 
	xlab("Liters of Alcohol from Wine, Per Capita") +
	ylab("Deaths per 100,000") +	
	theme_solarized(light=F) # requires ggthemes package
```

Creating New Variables
========================
- Suppose we want to plot (or regress) the log of deaths against the log of alcohol consumption
- Let's create a new dataframe that is a modification of the `wine` dataframe

```r
df <- wine %>%
	mutate(log_alcohol = log(alcohol),
           log_deaths = log(deaths))
```
- Use `summary(df)` to look at this new dataset
- The `%>%` command is a *pipe*
  - The object before the pipe is sent to the function following the pipe
  - Here, the dataframe `wine` is *mutated* by the `mutate()` function
- `mutate()` creates two new variables that are logs of the original variables

Plotting the Logged Variables
=====================

```r
qplot(x=log_alcohol, y=log_deaths, data=df) + 
	geom_smooth(method="lm")
```
- Note that we've changed the object being plotted (`df` instead of `wine`) and the variable names

OLS in R
=======================
- Suppose we want to estimate the regression equation
$$deaths = \beta_0 + \beta_1 alcohol + u$$
- In R we use the `lm()` function to perform linear regression ("Linear Model")

```r
lm(deaths ~ alcohol, data=wine)
```
- Note we use "`~`" instead of an equals sign for the formula
- We also have to tell the `lm()` function which data to use (we could also have used the `df` dataframe)

OLS Results
====================
- The output of the `lm()` function is a bit sparse
- Let's pipe the output through the `summary()` function to get more information:

```r
lm(deaths ~ alcohol, data=wine) %>% summary()
```

OLS Results
====================
\footnotesize

```

Call:
lm(formula = deaths ~ alcohol, data = wine)

Residuals:
    Min      1Q  Median      3Q     Max 
-171.81  -57.19   22.79   69.31  141.96 

Coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)  876.205     30.468  28.758   <2e-16 ***
alcohol      -16.264      8.199  -1.984   0.0619 .  
---
Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

Residual standard error: 90.13 on 19 degrees of freedom
Multiple R-squared:  0.1716,	Adjusted R-squared:  0.128 
F-statistic: 3.935 on 1 and 19 DF,  p-value: 0.06194
```

OLS Results
=======================
The regression output can be written as:

$$deaths = \underset{(30.47)}{876.21} - \underset{(8.2)}{16.26} \times alcohol$$
