# Avery Rosado
# BIOS 23409
# Lab 2: Numerical Root-finding and The Burnout Approximation

###------------------###
###--- Question 5 ---###
###------------------###

rm(list = ls())

# parabola <- function(beta,gamma,i, epsilon){ #This function is a straight line # --> epsilon has been added; func now for parabola
#   
#   return ((i - beta) * (i + gamma) - epsilon)
#   
# }

##########################################################
# Part I: Calculating the root for one set of parameters.#
##########################################################

# epsilon <- 20
# m = 3; b = 2; #Here are the parameters that we will pass to the function.
# 
# x = seq(from=-10,to=10,by=0.01); #x is a chunk of the positive real number line
# y = parabola(beta=m,gamma=b,i=x, epsilon = epsilon); #y holds the output of the function
# plot(x,y,type="l");  #plotting the function
# abline(h = 0, lty = "dashed")

#The next line calculates the root of the function.
#uniroot is a function that returns the root of a function that you give it
#Try "?uniroot" to learn more about it, but here are 3 key facts:
#1. You must tell uniroot the name of your function: f = Line
#2. You also tell it the interval to search: interval = c(0,20)
#3. Lastly, you give it the parameters that parabola needs: beta=m,gamma=b
# z = uniroot(f=parabola,interval=c(0,20),beta=m,gamma=b, epsilon = epsilon);
# abline(v = z$root, lty = "dashed")
#uniroot gives a bunch of things to z, but the most important is the root
#to find out what the root is, we do as follows:
# TrueRoot = b/m;
# cat("The true root:",TrueRoot," Numeric root:",z$root," Difference:",TrueRoot-z$root,"\n");

#to see what else is in z, try typing "z" at the command prompt

##################################################################
#Part II: calculating the root numerically, for a range of values#
##################################################################

# rootStor = numeric(); #Declare a vector to store the roots in:
# j = 1; #j keeps track of how many roots we have calculated
# epsrange = seq(from=0.75,to=5.0,by=0.1); #the range of values over which we will calculate the root
# for(m in epsrange){ #loop over the values of m
#   z = uniroot(f=parabola,interval=c(0,20),beta=m,gamma=b, epsilon = m); #calculate the root for each value of m
#   rootStor[j] = z$root; #store the root
#   j = j + 1; #update j
# }
# 
# plot(epsrange,rootStor,type="l",xlab="epsilon",ylab="root"); #plot the roots versus the values of m

#######################################
##-- 2.2 The Burnout Approximation --##
#######################################

#- Parameters to root-finding eq/burnout -#
# 1 - i - exp((-beta/gamma)(S[0]i + I[0])) = 0 # --> Burnout equation
# S[0], I[0] are the initial values of the susceptible and infected hosts

# beta is the transmission rate
# gamma is the removal rate
# i is the fraction infected at the end of the epidemic

#- Burnout Approximation: an implicit expression for i; we can use the above equation to determine -#
# Above: we use a root-finding algorithm for burnout approx

##-- Parameters --##
gamma <- 1/8
beta <- 0.2875*4 # <-- Edited to reflected BA.2 variant
p2 <- list(gamma, beta)
t2 <- seq(from=0, to=200, by=0.01)
I0 <- 0.001
# S0 <- 1 - I0
S0 <- 0.25
S02 <- 0.85
inits1 <- c(S0, I0)
inits2 <- c(S02, I0)
#- SIR Code -#
require(deSolve)

SIR <- function(t,y,p){
  # N = y;
  S = y[1]; # init S
  I = y[2]; # init I
  with(as.list(p),{
    dS.dt = -1*beta*S*I; # Eqtn 3
    dI.dt =  beta*S*I - gamma*I; # Eqtn 4
    return(list(c(dS.dt,dI.dt)));
  })
}

##-- Compare for different S0 --##
out1 <- ode(y = inits1, times = t2, func = SIR, parms = p2)
out2 <- ode(y = inits2, times = t2, func = SIR, parms = p2)
cat('[SIR] Maximum Fraction Infected when S0 = 0.25: ', max(out1[,3]), '; when S0 = 0.85: ', max(out2[,3]))


# #- Burnout -#
# burnoutfunc <- function(beta,gamma,i, S0, I0){ 
#   
#   return(1 - i - exp(((-1*beta)/gamma)*(S0*i + I0)))
#   
# }
# 
# #- Outputs -#
# out <- ode(y = inits, times = t2, func = SIR, parms = p2)
# z <- uniroot(f=burnoutfunc,interval=c(1e-10,1),beta=beta, gamma=gamma, S0 = S0, I0 = I0)
# 
# # --> fraction infected, ODE
# StartS <- as.numeric(out[1,2])
# LastIndex <- length(out[,2])
# FinalS <- as.numeric(out[LastIndex,2]);
# 
# cat('[SIR] Initial fraction Susceptible: ', StartS, ' Final fraction Susceptible: ', FinalS, ' Fraction Infected: ', 1-FinalS/StartS, '\n')
# cat('[BURNOUT] Fraction Infected: ', z$root)
# cat('Integrated Root: ', 1-FinalS/StartS,
#     ' Root-finding calc: ', z$root,
#     ' Difference: ', z$root - (1 - FinalS/StartS))
# 
