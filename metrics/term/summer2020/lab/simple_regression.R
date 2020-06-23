## R Script for week 2 of Econ 424

########## Load required packages

## Uncomment the next two lines to install the packages if
##  they have not yet been installed

## install.packages("tidyverse")
## install.packages("wooldridge")
library(tidyverse) 
library(wooldridge)

########## Load the data and explore
data(wine)
summary(wine)

########## Scatter plots
qplot(x=alcohol, y=deaths, data=wine)

## Add a regression line
qplot(x=alcohol, y=deaths, data=wine) + 
    geom_smooth(method="lm")

## Fancy plot
## library(ggthemes)
## ggplot(wine) + 
##     geom_smooth(aes(x = alcohol, y = deaths), method="lm") +
##     geom_point(aes(x = alcohol, y = deaths)) +
##     geom_text(aes(x = alcohol, y = deaths, label = country), 
## 	          nudge_y=10, color="grey") +
##     ggtitle("Alcohol Consumption and Death Rates") + 
##     xlab("Liters of Alcohol from Wine, Per Capita") +
##     ylab("Deaths per 100,000") +	
##     theme_solarized(light=F)

########## Mutate data to create logs
df <- wine %>%
    mutate(log_alcohol = log(alcohol),
           log_deaths = log(deaths))
summary(df)

########## Scatter log data
qplot(x=log_alcohol, y=log_deaths, data=df) + 
    geom_smooth(method="lm")

########## Regress deaths on alcohol
lm(deaths ~ alcohol, data=wine) %>%
    summary()
    



