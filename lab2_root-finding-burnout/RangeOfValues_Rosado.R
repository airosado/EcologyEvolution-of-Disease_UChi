#######################################
##-- 2.2 The Burnout Approximation --##
#######################################

##-- Parameters --##
gamma <- 1/8
beta <- 0.2875
p2 <- list(gamma, beta)
t2 <- seq(from=0, to=200, by=0.01)
I0 <- 0.001
S0 <- 1 - I0
inits <- c(S0, I0)

#- SIR Code -#
require(deSolve)

# SIR <- function(t,y,p){
#   # N = y;
#   S = y[1]; # init S
#   I = y[2]; # init I
#   with(as.list(p),{
#     dS.dt = -1*beta*S*I; # Eqtn 3
#     dI.dt =  beta*S*I - gamma*I; # Eqtn 4
#     return(list(c(dS.dt,dI.dt)));
#   })
# }

#- Burnout -#
burnoutfunc <- function(beta,gamma,i, S0, I0){ 
  
  return(1 - i - exp(((-1*beta)/gamma)*(S0*i + I0)))
  
}

#- Outputs -#
# out <- ode(y = inits, times = t2, func = SIR, parms = p2)
z <- uniroot(f=burnoutfunc,interval=c(1e-10,1),beta=beta, gamma=gamma, S0 = S0, I0 = I0)

# --> fraction infected, ODE
StartS <- as.numeric(out[1,2])
LastIndex <- length(out[,2])
FinalS <- as.numeric(out[LastIndex,2]);

# cat('[SIR] Initial fraction Susceptible: ', StartS, ' Final fraction Susceptible: ', FinalS, ' Fraction Infected: ', 1-FinalS/StartS, '\n')
# cat('[BURNOUT] Fraction Infected: ', z$root)
# cat('Integrated Root: ', 1-FinalS/StartS,
#     ' Root-finding calc: ', z$root,
#     ' Difference: ', z$root - (1 - FinalS/StartS))
########################################################################
# From Part II: calculating the root numerically, for a range of values#
########################################################################

rootStor = numeric(); #Declare a vector to store the roots in:
j = 1; #j keeps track of how many roots we have calculated
S0range = seq(from=0,to=5,by=0.01); #the range of values over which we will calculate the root
for(m in S0range){ #loop over the values of m
  z <- uniroot(f=burnoutfunc,interval=c(1e-10,20),beta=beta, gamma=gamma, S0 = m, I0 = I0) # --> REPLACED FOR BURNOUT
  rootStor[j] = z$root; #store the root
  j = j + 1; #update j
}

plot(S0range,rootStor,type="l",xlab="Host Density",ylab="Fraction Infected"); #plot the roots versus the values of m

