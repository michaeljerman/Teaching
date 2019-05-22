Growth Regressions
========================================================
author: ECON 499
date: Week 8
autosize: true


Getting started
====
- Download the file `lab_week8.Rpres` from Canvas and open in RStudio
- You should see the presentation in one of the windows
- Click through the slides using the arrows
- Follow along as we go
- Open a new R script file for today


Cobb-Douglas production
========================================================

$$ Y_t = A_t K_t^\alpha (L_t)^(1-\alpha) $$

Steady-state:

$$ \dfrac{K}{ZL} = \left(\dfrac{s}{n + g + \delta}\right)^\frac{1}{1-\alpha} $$


Steady-state income per worker
============

$$ \log\left(\dfrac{Y}{L}\right) = \log(Z_t) + \dfrac{\alpha}{1-\alpha} \log(s) - \dfrac{\alpha}{1-\alpha} \log(n + g + \delta) $$

- Income is a function of $s$ and $(n+g+\delta)$
- Can we use data to predict what $\dfrac{Y}{L}$ will be ina country given these values?

Linear regression
====
- We can use linear regression to create a *line of best fit*
- Given the parameters, what is the income that we would expect to see in the data?

Example
=====

$y = \beta_0 + \beta_1x + \varepsilon$

![plot of chunk unnamed-chunk-1](lab_week8-figure/unnamed-chunk-1-1.png)

Estimation
====
We will estimate:

$$ \log\left(\dfrac{Y}{L}\right) = \beta_0 + \beta_1 \log(s) + \beta_2 \log(n + g + \delta) + \varepsilon $$

We will use the fitted values to predict where our country should be given the parameters. 

R packages
======
Load the requried packages

```r
library(tidyverse)
library(pwt9)
```

(You may need to first run the `install.packages()` command if you haven't done so yet on your computer)


Loading the data
=========

```r
data("pwt9.0")
```

You will now have a data frame called `pwt9.0` in your environment.


Transforming the data
======

- For each country we will need to calculate the average savings rate and population growth rate
- We also need the most recent GDP/worker and human capital in the data
- We can do this for each country using dplyr's "window functions"

Create the data frame
========

The code: 

```r
df <- pwt9.0 %>%
  filter(year >= 1980) %>%
  group_by(country) %>%
  mutate(YoverL_t = rgdpna/emp,
         I_t = rdana-rconna,
         s_t = I_t/rgdpna) %>%
  summarize(YoverL = YoverL_t[n()], 
            s = mean(s_t),
            n = log(emp[n()]/emp[1])/n()) %>%
  mutate(lnYoverL = log(YoverL), 
         lns = log(s),
         lnnplusgplusd = log(n + 0.05))
```

The code
====

```r
df <- pwt9.0 
```

- Create a new data frame

The code
====

```r
filter(year >= 1980)
```

- Filter out years before 1980 
  - More missing data before 1980
  
The code
====

```r
group_by(country)
```

- This function tells R to calculate everything that follows for each country 
  - This means we don't have to do it seperately each time


The code
====

```r
  mutate(YoverL_t = rgdpna/emp,
         I_t = rdana-rconna,
         s_t = I_t/rgdpna)
```

- Creating new variables
- $y_t$ is called `rgdpna` in the PWT
- $L_t$ is called `emp`
- `rdana` is $C + I + G$
- `rconna` is $C + G$
  - `rdana - rconna` $= I$
  
The code
====

```r
  summarize(YoverL = YoverL_t[n()], 
            s = mean(s_t),
            n = log(emp[n()]/emp[1])/n())
```

- `summarize()` collapses the data
  - Calculates summary statistics for each group (defined earlier)
- The `n()` function calculates the number of observations in each group
  - We can use this to find the last value in a vector for each group
  - `YoverL_t[n()]` is the last observation of `YoverL_t` for each country
- `mean()` calculates the group mean 
- Use the log approximation to find the average growth rate in workers

The code
=====

```r
  mutate(lnYoverL = log(YoverL), 
         lns = log(s),
         lnnplusgplusd = log(n + 0.05)) 
```
- Take logs of the variables for use in estimation

Estimate the model
========

$$ \log\left(\dfrac{Y}{L}\right) = \beta_0 + \beta_1 \log(s) + \beta_2 \log(n + g + \delta) + \varepsilon $$


```r
fit <- lm(lnYoverL ~ lns + lnnplusgplusd, data=df)
summary(fit)
```

Predicted income
======

```r
usa <- df %>% filter(country=="United States of America")
predict(fit, usa) # Predicted value
usa$lnYoverL # Actual value
```

- To list the country names, type:

```r
unique(df$country)
```

Actual vs predicted
======
- What might explain the difference?
  - Our model doesn't include human capital
  - What else?
  
Country means
======

```r
mean_df <- pwt9.0 %>%
  group_by(country) %>%
  summarize_all(funs(mean(., na.rm=T)))

usa_mean <- mean_df %>% 
  filter(country=="United States of America")

usa_mean$hc # usa human capital
mean(mean_df$hc, na.rm=T) # worldwide mean
```
