# Avery Rosado
# BIOS 23409
# Lab 1: LogGrowth

rm(list = ls())
#load the deSolve package
require(deSolve);

#creates and names the function logGrowth (for use in ode)
#t is the times at which to store output
#y is the initial value of (in this case) population size
#p is the vector of parameter values
logGrowth<-function(t,y,p){
	N = y[1]; #we want to use N for pop size, but IC (initial condition) is in y
	with(as.list(p), { #with lets us refer to the pieces of p by their names
		dN.dt = r*N*(1-N/K); #the actual derivative
		return(list(dN.dt)); #dump the derivative back to the calling code
	}) #closing the with statement
} #closing the logGrowth function

r = 1
K = 10
p = list(r, K); #creating the LIST of parameter values
NewN0 = 25
N0 = .1;
y0 = c(N=N0); #creating the vector of initial conditions

t = seq(from=0,to=20,by=0.1); #creating the vector of times for output THIS IS DIFF'T FROM TUTORIAL

outFirst = ode(y=y0,times=t,func=logGrowth,parms=p); #calling the ode solver
par(mai=c(0.85,0.85,0.5,0.05)); #Setting the boundaries 
plot(outFirst[,1],outFirst[,2],type="l",lwd=2,xlab="Time, t",ylab="Population size, N",ylim=c(0,NewN0)); #plotting

##-- AIR --##
y0 = c(N=NewN0); 
outSecond = ode(y=y0,times=t,func=logGrowth,parms=p); 
lines(outSecond[,1],outSecond[,2],type="l",lwd=2);
abline(h = K, col = 'RED')



