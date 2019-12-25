/************** Stata output and notes from lab on Wednesday, May 21st. *******/

clear
cd "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\data"
use wage2
log using IV_lab, replace

****************************************************************************************
****************************************************************************************

/* This problem refers to Example 15.2, which is attached to the problem set.
Let's start by re-creating the results of that example.

First, see what happens if we just do OLS */

reg lwage educ 

/* The coefficient on educ is 0.06, meaning one additional year of education leads to 
a six percent increase in wages. If we think that education is endogenous, 
however, this estimate is biased and inconsistent. 

We can still obtain a consistent estimate of the returns to education, however, if we 
can find a suitable instrumental variable for education. Example 15.2 uses the nubmer 
of siblings.

First, we test the instrument relevance assumption using the first-stage regression: */

reg educ sibs

/* We can reject the null that the coefficient on sibs is equal to zero. Since
we conclude that the coefficient is nonzero, we can also conclude that the
covariance between sibs and educ is nonzero. Thus, the assumption of 
instrument relevance is satisfied: cov(z,x) is not equal to zero. 

Now that we have checked the assumption, we can proceed to the IV estimation. */

ivreg lwage (educ=sibs)

/* The IV estimate is 0.122, which represnts the percent change in wages for a 
one-year increase in education. */


/****** Chapter 15, Computer Exercise 1*******************

Part (i): Convince yourself that IV is not the same as just substituting
sibs in for educ. (This is called using sibs as a proxy for educ.) */

reg lwage sibs

/* Compare the result - we get very different estimates.  The coefficient on 
sibs is -0.0279, which represents the percent change in wages that comes from 
having one more sibling. It shows that, controlling for no other factors, one more 
sibling in the family is associated with salary that is about 2.8% lower. 
The t-statistic on sibs is about –4.73. Of course sibs can be correlated with many 
things that should have a bearing on wage including, as we already saw, years of 
education. 

Part (ii): Explain why birth order and educ might be negatively correlated and
run a regression to check this assumption.

It could be that older children are given priority for higher education, and families
may hit budget constraints and may not be able to afford as much education for children 
born later.

We can test this assumption by regressing educ onto brthord. This is the test of the 
assumption of instrument relevance: cov(z,x) is not equal to zero. */

reg educ brthord

/* The equation predicts that every one-unit increase in brthord reduces predicted 
education by about 0.28 years. 

We can reject the null that the coefficient on brthord is zero. Therefore, 
we can conclude that the covariance between brthord and educ is also nonzero. We conclude
that the assumption of instrument relevance is satisfied. 

Part (iii): Use brthord as an IV for educ in equation (15.1). Report and interpret 
the results. */

ivreg lwage (educ=brthord)

/* The coefficient on educ is now 0.131. This is much higher than the OLS estimate 
(0.060) and even above the estimate when sibs is used as an IV for educ (.122). 

If we think that education is endogenous, and we also believe that brthord is a 
valid instrument, then the OLS estimate of the education coefficient is
inconsistent, but IV estimate consistent. In other words, under these assumptions,
the OLS estimate is wrong and the IV estimate is "right."

Part(iv): Now, suppose that we include number of siblings as an explanatory variable
in the wage equation; this controls for family background to some extent. If we 
include sibs in the main equation, we can no longer use it as an instrument. 

Suppose that we want to use brthord as an instrument for educ, assuming that sibs is 
exogenous. State and test the identifying assumption.

The identifying assumption that we are able to test is again the instrument relevance 
assumption, which is that cov(brthord, educ) is not equatl to zero. We test it by 
regressing educ onto brthord AND all of the other regressors (in this case, siblings). */

reg educ brthord sibs

/* The coefficient on brthord is statistically significantly different from zero, so we 
conclude that the covariance between brthord and educ is nonzero. 

Part (v): Estimate the equation from part (iv) using brthord as an IV for educ. 
Comment on the standard errors. */

ivreg lwage (educ = brthord) sibs

/* Here, we have included sibs as a regressor. Notice that Stata reports "all the 
instruments," i.e. brthord and sibs. (You can think of sibs as being an instrument for 
itself.) 

The standard error on the education coefficient is much larger than we obtained in part 
(iii). The standard error on the sibs coefficient is also very large, rendering sibs very 
insignificant. 

******************* Extra stuff we did in lab ********************************
********** You will use this in Computer Exercise 2 *************************

We also estimated the equation from part (v) using Two-Stage Least Squares (2SLS).
This helps us to understand the mechanics of what IV is doing, and it shows us how we 
could combine two or more instruments together if we wanted to. (See note at end.)

The first stage of Two-Stage Least Squares is the education regression above.*/

reg educ brthord sibs

/* We use this regression to predict educ (i.e., get the predicted value of yhat 
for each observation). Let's call it educhat. */

predict educhat

* Second stage: We COULD substitute educhat in for educ in the main regression:

reg lwage educhat sibs

/* Notice that this gives us exactly the same coefficient on education as the IV regression.
Pretty cool!! That's why it's called Two-Stage Least Squares. But it's not quite right, 
because this method gives us the wrong standard errors. The proper way to do 2SLS is to use 
educhat as an IV for educ. */

ivreg lwage (educ=educhat) sibs

/* Now we get exactly the same coefficient and standard errors as we would by using the 
IV command. 

*************************************************************************************

Part (vi): Compute the correlation between sibs and educhat and use it to explain the
increase in the standard errors. */

corr sibs educhat

/* These are very highly correlated, and we know (using the formula for the standard
errors of the betas) that this will increase our standard errors. */




****************************************************************************************
****************************************************************************************

/* Note: In this example of 2SLS, we only used one instrument for education, brthord. 
If instead we had two instruments for educ, we could have put them both into the first-
stage regression. For example, if our two instruments were mothereduc and fathereduc, we 
could have done: 

reg educ mothereduc fathereduc sibs 

and then use the predicted educhat from this regression in Stage 2. */

log close
 
