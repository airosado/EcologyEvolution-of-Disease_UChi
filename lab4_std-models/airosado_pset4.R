# Avery Rosado
# BIOS 23409
# PSet 4: Modeling STDs
rm(list = ls())
require(deSolve)

# Nb. B_HL is the rate at which transmission occurs from low-risk to high-risk hosts, and so on for BHH, BLH, BLL

##---------------------------------##
##-- Part a: Integrate equations --##
##---------------------------------##

# Nb. Everytune there is SH --> nH-IH
# SL = nL - IL
# IH = y[1]
# IL = y[2]
sti <- function(t,y,p){
  IH = y[1];
  IL = y[2];
  with(as.list(p), {
    SH = nH - IH ;
    SL = nL - IL ;
    dIH.dt = beta[1,1]*SH*IH + beta[1,2]*SH*IL - gamma*IH; # eq1
    dIL.dt = beta[2,1]*SL*IH + beta[2,2]*SL*IL - gamma*IL; # eq2
    # dIH.dt = beta[1,1]*(nH - IH)*IH + beta[1,2]*(nH - IH)*IL - gamma*IH; # eq1
    # dIL.dt = beta[2,1]*(nL - IL)*IH + beta[2,2]*(nL - IL)*IL - gamma*IL; # eq2
    return(list(c(dIH.dt,dIL.dt)));
  })
}

##-- Parameters --##

# beta takes the form: [[BHH,BHL],[BLH,BLL]]
beta <- matrix(c(10,0.1,0.1,1), ncol = 2, nrow = 2)
nH = 0.2 ; nL = 0.8 ;
gamma <- 1 ; # recovery rate b h g
p <- list(beta=beta,gamma=gamma,nH=nH,nL=nL)
t2 <- seq(from=0, to=200, by=0.01)

#- Initial conditions -#
IL0 = 0.000000;
IH0 = 1*10^-5;
inits <- c(IH0, IL0)
#- Output -#
out <- ode(y = inits, times = t2, func = sti, parms = p)

##------------##
##-- Part b --##
##------------##

#- Derive expression for EVs of Jmat at the disease-free EQBM -#
tr <- beta[1,1]*nH - gamma + beta[2,2]*nL - gamma
det <- (beta[1,1]*nH - gamma)*(beta[2,2]*nL - gamma) - (beta[1,2]*nH)*(beta[2,1]*nL)
eigenvalue1 = tr/2 + 0.5*(sqrt(tr^2 - 4*det)) # dominant
eigenvalue2 = tr/2 - 0.5*(sqrt(tr^2 - 4*det))

#- Plot IH an d IL versus t -#
plot(out[,1],log10(out[,2]),xlim=c(0,30),type="l",lwd=2,xlab="Time",ylab="Fraction Infected");
lines(out[,1],log10(out[,3]));
abline(a = -5, b = log10(exp(eigenvalue1)), col = 'RED')
legend(18, -4,legend=c("High-risk", "Low-risk", "Eigenvalue prediction"),
       col=c("black", "black", "red"), 
       lty=c(2,1,1), cex=0.65)

##------------##
##-- Part c --##
##------------##

