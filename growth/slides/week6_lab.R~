# Population growth

# Simulate economy with n% population growth

# Set parameters
n <- 0.03
a <- 1/3
s <- 0.5
d <- 0.05
T <- 200 # time periods to simulate
K0 <- 100
L0 <- 100

# Population
L <- rep(L0, T)
for (t in 2:T){ L[t] <- (1+n)*L[t-1] }

# Production function
F <- function(Kt, Lt, alpha=a){ Kt^alpha*Lt^(1-alpha) }
  
# CLM
Ktp1 <- function(Kt,Lt,alpha=a,delta=d,save_rate=s){
  I <- save_rate*F(Kt, Lt, alpha)
  D <- delta*Kt
  return( I + Kt - D )
}

K <- rep(K0, T)
for (t in 2:T){ K[t] <- Ktp1(K[t-1], L[t-1])}

Y <- F(K, L)

y <- Y/L
k <- K/L


# Population growth slowdown
n1 <- 0.03
n2 <- 0.015

for (t in 2:(T/2)){ L[t] <- (1+n1)*L[t-1] }
for (t in ((T/2)+1):T) { L[t] <- (1+n2)*L[t-1]}

kstar <- function(delta=d, alpha=a, sav_rate=s, pop_growth=n){
  return( (sav_rate/(delta+pop_growth))^(1/(1-alpha)) )
}

k0 <- kstar(pop_growth=n1)
K0 <- k0*L0

K <- rep(K0, T)
for (t in 2:T){ K[t] <- Ktp1(K[t-1], L[t-1])}

Y <- F(K, L)

plot(Y/L)


# Golden rule
s1 <- 0.5
s2 <- 0.75

n <- 0.03
for (t in 2:T){ L[t] <- (1+n)*L[t-1] }

k0 <- kstar(sav_rate=s1)
K0 <- L0*k0

for (t in 2:(T/2)){ K[t] <- Ktp1(K[t-1], L[t-1], save_rate=s1)}
for (t in (1+T/2):T){ K[t] <- Ktp1(K[t-1], L[t-1], save_rate=s2)}

Y <- F(K, L)
y <- Y/L

consumption1 <- (1-s1)*y[1:100]
consumption2 <- (1-s2)*y[101:200]
consumption <- c(consumption1, consumption2)

ystar <- function(delta=d, alpha=a, sav_rate=s, pop_growth=n){
  return( kstar(delta, alpha, sav_rate, pop_growth)^alpha )
}

s_vector <- seq(0,1,.01)
plot(s_vector, ystar(sav_rate=s_vector))

plot(s_vector, ystar(sav_rate=s_vector)*(1-s_vector))

cons_fun <- function(x){ (1-x)*ystar(sav_rate=x) }
optimize(cons_fun, interval=c(.2,.6), maximum=TRUE)

curve(cons_fun)





















