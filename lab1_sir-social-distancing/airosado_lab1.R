# Avery Rosado
# BIOS 23409
# Lab 1
rm(list = ls())
require(deSolve)

SIR <- function(t,y,p){
  # N = y;
  S = y[1]; # init S
  I = y[2]; # init I
  with(as.list(p),{
    # dN1.dt = r[1]*N[1]*(1-a[1,1]*N[1]-a[1,2]*N[2]); # Eqtn 1
    # dN2.dt = r[2]*N[2]*(1-a[2,1]*N[1]-a[2,2]*N[2]); # Eqtn 2
    dS.dt = -1*beta*S*I; # Eqtn 3
    dI.dt =  beta*S*I - gamma*I; # Eqtn 4
    return(list(c(dS.dt,dI.dt)));
  })
}

f <- 0.70
gamma <- 1/8
p2 <- list(gamma, beta)

t2 <- seq(from=0, to=200, by=0.1)

I0 <- 0.001
S0 <- 1 - I0
inits <- c(S0, I0)


##-- Visualize --##
par(mfrow = c(3,1))

#- 1 -#
beta <- 0.2875
out <- ode(y = inits, times = t2, func = SIR, parms = p2)
plot(out[,1],out[,2],type="l",xlab="Time",ylab="S", xlim = c(0,200), ylim = c(0,1), col = 'RED', lwd=2);

beta <- beta*f
out <- ode(y = inits, times = t2, func = SIR, parms = p2)
lines(out[,1], out[,2], lwd=1)

legend(legend=c("Without distancing","With distancing"),bty="n",lwd
       = c(2,1),col=c("RED","BLACK"), 'topright')
#- 2 -#
beta <- 0.2875
out <- ode(y = inits, times = t2, func = SIR, parms = p2)
plot(out[,1],out[,3],,type="l",xlab="Time",ylab="I", xlim = c(0,200), ylim = c(0,0.250), col = 'RED', lwd = 2);

beta <- beta*f
out <- ode(y = inits, times = t2, func = SIR, parms = p2)
lines(out[,1], out[,3], lwd=1)

legend(legend=c("Without distancing","With distancing"),bty="n",lwd
       = c(2,1),col=c("RED","BLACK"), 'topright')

#- 3 -#
beta <- 0.2875
out <- ode(y = inits, times = t2, func = SIR, parms = p2)
plot(out[,2],out[,3],,type="l",xlab="S",ylab="I", xlim = c(0,1), ylim = c(0,0.250), col = 'RED', lwd = 2);

beta <- beta*f
out <- ode(y = inits, times = t2, func = SIR, parms = p2)
lines(out[,2], out[,3], lwd=1)

legend(legend=c("Without distancing","With distancing"),bty="n",lwd
       = c(2,1),col=c("RED","BLACK"), 'topright')
abline(v=0.43, col = 'RED', lwd = 2)
abline(v = 0.625, lwed = 1)







