library(tidyverse)
library(exams)
library(wooldridge)
library(stringi)
library(car)

setwd("~/Teaching/metrics/term/ecampus/exams/midterm")

## enrollment
max_enrol <- 30

## ## Uncomment to generate data
## ## Data generation
## data(wage2)

## nsamp <- sample(seq(90, 200, 1), max_enrol)
## filenames <- stri_rand_strings(max_enrol, 5)
## for (i in 1:max_enrol){
##     n_df <- nsamp[i]

##     df <- wage2 %>%
##         sample_n(n_df, replace=T)

##     file <- filenames[i]

##     write_csv(df, paste0("data/", file, ".csv"))
## }

data_files <- list.files("data/", pattern="csv")

## Create a function that returns single script file for all questions
## Each question calls a specific answer from the list below
answer_fun <- function(dat_file){
    dat <- read.csv(paste0("data/", dat_file))
    sol_list <- list()

    sol_list[[1]] <- mean(dat$lwage, na.rm=T)
    
    desc <- paste0(
        "`df <- read.csv(url('https://osuecampus.github.io/econ-424/data/",
        data_files[i], "'))`"
    )
    saveRDS(sol_list, "tmp/temp_data.Rda")
    saveRDS(desc, "tmp/desc.Rda")    
}

## Exam creation uses the file URL from the data file
## Copy and paste numerical answer from R into Canvas or round to three decimal places
qdir <- ("~/Teaching/metrics/term/ecampus/exams/midterm/questions/")
q_list_raw <- paste0(qdir, list.files("questions"))
tilde_qs <- sapply(q_list_raw, function(x) substr(x, nchar(x)-2, nchar(x)) == "Rmd")

q_list <- as.list(q_list_raw[tilde_qs])



## for (i in 1:max_enrol){
for (i in 1:15) {
    dat_file <- data_files[i]

    dat <- read.csv(paste0("data/", dat_file))
    sol_list <- list()

    sol_list[["r_mean"]] <- mean(dat$lwage, na.rm=T)
    sol_list[["r_cond_mean"]] <- mean(dat$wage[dat$educ > 12], na.rm=T)
    sol_list[["r_cond_var"]] <- c(ifelse(var(dat$wage[dat$educ <= 12]) > var(dat$wage[dat$educ > 12]),
                                         "Those with less than or equal to 12 years education",
                                         "Those with greater than 12 years education"),
                                  ifelse(var(dat$wage[dat$educ <= 12]) < var(dat$wage[dat$educ > 12]),
                                         "Those with less than or equal to 12 years education",
                                         "Those with greater than 12 years education"))
    sol_list[["r_na"]] <- length(is.na(dat$brthord))
    sol_list[["r_obs"]] <- length(dat$brthord)
    sol_list[["r_elast"]] <- coefficients(lm(log(wage) ~ log(educ), dat))[2]
    sol_list[["r_semielast"]] <- coefficients(lm(log(wage) ~ educ, dat))[2]*100
    sol_list[["r_simple_se"]] <- summary(lm(log(wage) ~ educ, dat))$coefficients[2,2]
    p <- summary(lm(log(wage) ~ educ, dat))$coefficients[2,4]
    sol_list[["r_simple_hyp"]] <- c(ifelse(p < 0.01,
                                           "Reject the null hypothesis",
                                           "Fail to reject the null hypothesis"),
                                    ifelse(p > 0.01,
                                           "Reject the null hypothesis",
                                           "Fail to reject the null hypothesis"))
    sol_list[["r_multiple"]] <- coefficients(lm(log(wage) ~ educ + exper + feduc, dat))[4]
    sol_list[["r_multiple2"]] <- summary(lm(log(wage) ~ educ + exper + feduc, dat))$coefficients[4,3]
    coef <- summary(lm(log(wage) ~ educ + exper + feduc, dat))$coefficients
    sol_list[["r_multiple3"]] <- (coef[4,1] - 0.05)/coef[4,2]
    sol_list[["r_multiple4"]] <- coef[3,2]
    sol_list[["r_multiple5"]] <- coef[1,2]
    p2 <- summary(lm(log(wage) ~ educ + exper + feduc, dat))$coefficients[4,4]
    sol_list[["r_multiple6"]] <- c(ifelse(p2 < 0.1,
                                           "Reject the null hypothesis",
                                           "Fail to reject the null hypothesis"),
                                    ifelse(p2 > 0.1,
                                           "Reject the null hypothesis",
                                           "Fail to reject the null hypothesis"))
    lms <- lm(lwage ~ exper, data=dat)
    lmm <- lm(lwage ~ exper + IQ, data=dat)
    sol_list[["ovb"]] <- lms$coefficients["exper"] - lmm$coefficients["exper"]
    b <- coefficients(lm(educ ~ sibs + meduc + feduc, dat))
    sol_list[["wagereg"]] <- b[1] + b[2]*2 + b[3]*12 + b[4]*12
    
                                           
    desc <- paste0(
        "`df <- read.csv(url('https://osuecampus.github.io/econ-424/data/",
        data_files[i], "'))`"
    )

    saveRDS(sol_list, "tmp/temp_data.Rda")
    saveRDS(desc, "tmp/desc.Rda")    

    exams2canvas(
        q_list,
        points=1,
        n=1,
        adescription="test",
        dir="~/Teaching/metrics/term/ecampus/exams/midterm/canvas_files", 
        name=paste0("midterm_v", i),
        maxattempts=1
    )
}

    
