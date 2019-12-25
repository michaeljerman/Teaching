clear
log using lect_may7, replace
cd  "C:\Users\liz.schroeder\Documents\Teaching\Econometrics II\data"


/*** Example testing linear combination of two parameters ****************/

use twoyear

reg lwage jc univ exper

* We want to test the null that beta_jc = beta_univ, or equivalently
* H0: beta_jc - beta_univ = 0
* H1: beta_jc - beta_univ /= 0
* we can compute the point estimate as 0.0667-0.0769= -0.0102, but we do not know the 
* standard error, se(beta_jc - beta_univ), so we can't get the t-stat.  
* Instead we use the "lincom" command:

lincom jc-univ

* t-stat = -1.47, p-value = 0.142, fail to reject the null.

* We could also re-arrage the equation as we did in lecture by generating 
* a new variable, total college: tot_coll = jc + univ. 
* Then regress lwage onto jc, tot_coll and exper.

gen tot_coll = jc + univ

reg lwage jc tot_coll exper

* The coefficeint on jc is now equal to (beta_jc - beta_univ) and we can test our null
* hypothesis directly. Notice that we get exactly the same point estimate, t-stat and
* p-value as the test using "lincom" above.


/*** Example of F-test ****************/

clear
* CA public elementary schools
use caschool
replace expn_stu = expn_stu/1000      // normalizing for easier interpretation
reg testscr str expn_stu el_pct

* Test the hypothesis that b_str =0 AND b_expn = 0 at alpha = 5%. 

test str expn_stu

* p-value is less than 5%, so reject the null that b_str and b_expn are both equal 
* to zero. Conclude that one or the other or both are nonzero.

log close
