# Avery Rosado
# BIOS 23409
# PS 3: The SIRS model, oscillations, and syphilis vs. gonorrhea

###--- Question 1 ---###

rm(list = ls())
require(deSolve);

# The function that describes the ODE's
sirdemog_func <-function(t,y,p){
	S = y[1];
	I = y[2];
	with(as.list(p), {
		dS.dt = mu + w*(1-S-I) - beta*S*I - mu*S; # --> Eq 1
		dI.dt = beta*S*I - gamma*I - mu*I ; # --> Eq 2
		return(list(c(dS.dt,dI.dt)));
	})
}

# The equilibrium function for the ODE's
SIRDemogEqa<-function(p){

	with(as.list(p), {
		#R0 = beta/(gamma+mu); #just for convenience
		Seqm = 1/R0;
		Ieqm = q*(1-1/R0);
		# Ieqm = (mu/beta)*(R0-1);
		# Ieqm = (R0*mu + R0*gamma - mu + gamma)/R0*beta
		# Ieqm = (-1*R0*mu - w*R0 + w + mu)/(-1*R0*w - beta)
		return(c(Seqm,Ieqm));
	})
}



#- Parameters -#
beta = 12.06; mu = 0.03; gamma = 6; 
R0 <- 2
w <- 0.5 # loss of immunity/year # <--
mu <- 0.03 # reproductive/mortality rate per year
q <- (w + mu)/(w + mu + gamma)
p = c(mu=mu,beta=beta,gamma=gamma, w=w); #getting ready to pass the params to SIRDemog

#################################################################################
#Parameter values (from Fig. 2.5 in the text) and initial conditions (IC's)
# beta = 520; mu = (0.03); gamma = 6; #the "365" in gamma is to convert to years
# R0 = 2; #We'll use R0 below
# w = 0.05;
# p = c(mu=mu,beta=beta,gamma=gamma, w=w); #getting ready to pass the params to SIRDemog
# 1/mu # average time an individual spends being sexually active

Perturb = 0.01; #this is to make sure that we don't start exactly at the eq'm

#In the next line, we set the IC's so that we are not quite at the eq'm
Eqa = SIRDemogEqa(p);
S0 = Eqa[1]*(1+Perturb); I0 = Eqa[2]*(1-Perturb);  # <-- EQBM values of S and I
y0 = c(S=S0,I=I0);
###########################################################################
# #- Calculate EQBM values of S and I -#
# eqbmouts <- SIRDemogEqa(p)
# eqbm_s <- eqbmouts[1]
# eqbm_i <- eqbmouts[2]

u <- 0.03
y <- 6
R0 <- 2
w <- 0.05
B <- R0*(y+u)
#- Calculate eqbm vals -#
s_eq <- (y+u)/B
q <- (w+u)/(w+u+y)
i_eq <- q*(1-(1/R0))
#- Calculate eigenvalues -#

Det <- (B*q*(w*R0^2-w*R0+B*R0-B))/R0^2
tr <- -1*w-B*q+(B*q/R0)-u
eigval1 <- ((-1*tr)/2) + ((sqrt(tr^2-4*Det))/2)
eigval2 <- ((-1*tr)/2) - ((sqrt(tr^2-4*Det))/2)

#- Calculate T -#
GI <- 1/(y+u)
GR <- 1/(w+u)
A <- (w+u+y)/((w+u)*(B-y-u))
R0 <- B/(u+y)
T <- (4*pi)/sqrt(4*((1/GI)*(1/GR)*(B/(y+u)-1))-(1/GR+1/A)^2)
############################################################################
#Running the ode integrator

Steps  = 250; #it's useful to define the number of steps separately
t = seq(from=0,to=150,by=1/Steps); #now we define the time interval and the step size
par(mfrow=c(3,1)); #this time, we want 3 graphs

out = ode(y=y0,times=t,func=sirdemog_func,parms=p); #doing the integration

#The next line is a time series of infected hosts
plot(out[,1],out[,3],type="l",lwd=2,xlab="Time (years)",ylab="Fraction Infected");
abline(h=(I0/(1-Perturb)),col="RED"); #plot the equilibrium value, as a check

#The next line is the phase portrait
plot(out[,2],out[,3],type="l",xlab="Fraction Uninfected",ylab="Fraction Infected");
points(S0/(1+Perturb),I0/(1-Perturb),col="RED",pch=19); 
############################################################################

#############################################################################
#This section plots the periodogram.
z = spectrum(out[,3],plot=FALSE); #Calculating the power spectrum

#The next line plots the periodogram.  
#When you change this code to instead do the SIRS model, 
#BE SURE TO CHANGE xlim 
plot((1/z$freq)/Steps,sqrt(z$spec),type="l",xlim=c(0,30),xlab="Period",ylab="Power"); 
max_index <- which.max(sqrt(z$spec))
abline(v = ((1/z$freq)/Steps)[max_index], col='RED') 

##########################################################################

##########################################################################
###--- Question 3 ---###
#This section calculates the period based on linear stability analysis
#You must of course completely change this section for the SIRS code
# A = 1/(mu*(R0-1)); #Average age at first infection
A = (w + mu + gamma)/((w + mu)*(beta - gamma - mu))
G = 1/(mu+gamma); #Average infectious lifespan --> 
Period = sqrt(A*G)*2*pi; #Period of oscillations
abline(v=Period,col="BLUE"); #Compare the calculated period to the observed period
# OBSERVATION:Calculated and observed period are extremely close; visually, they appear roughly to overlap.
((1/z$freq)/Steps)[max_index] - Period # The values differ only by -0.04854329
#############################################################################
#- Run model for multiple z -#
w <- list(0.05,0.1,2,5,10) # 5 values of z
par(mfrow=c(3,1)); #this time, we want 3 graphs


p1 = c(mu=mu,beta=beta,gamma=gamma, w=w[1]); #getting ready to pass the params to SIRDemog
p2 = c(mu=mu,beta=beta,gamma=gamma, w=w[2]); #getting ready to pass the params to SIRDemog
p3 = c(mu=mu,beta=beta,gamma=gamma, w=w[3]); #getting ready to pass the params to SIRDemog
p4 = c(mu=mu,beta=beta,gamma=gamma, w=w[4]); #getting ready to pass the params to SIRDemog
p5 = c(mu=mu,beta=beta,gamma=gamma, w=w[5]); #getting ready to pass the params to SIRDemog

Eqa1 = SIRDemogEqa(p1);
Eqa2 = SIRDemogEqa(p2);
Eqa3 = SIRDemogEqa(p3);
Eqa4 = SIRDemogEqa(p4);
Eqa5 = SIRDemogEqa(p5);

S01 = Eqa1[1]*(1+Perturb); I01 = Eqa1[2]*(1-Perturb);  # <-- EQBM values of S and I
S02 = Eqa2[1]*(1+Perturb); I02 = Eqa2[2]*(1-Perturb);  # <-- EQBM values of S and I
S03 = Eqa3[1]*(1+Perturb); I03 = Eqa3[2]*(1-Perturb);  # <-- EQBM values of S and I
S04 = Eqa4[1]*(1+Perturb); I04 = Eqa4[2]*(1-Perturb);  # <-- EQBM values of S and I
S05 = Eqa5[1]*(1+Perturb); I05 = Eqa5[2]*(1-Perturb);  # <-- EQBM values of S and I

y01 = c(S=S01,I=I01);
y02 = c(S=S02,I=I02);
y03 = c(S=S03,I=I03);
y04 = c(S=S04,I=I04);
y05 = c(S=S05,I=I05);


out1 = ode(y=y01,times=t,func=sirdemog_func,parms=p1); #doing the integration
out2 = ode(y=y02,times=t,func=sirdemog_func,parms=p2); #doing the integration
out3 = ode(y=y03,times=t,func=sirdemog_func,parms=p3); #doing the integration
out4 = ode(y=y04,times=t,func=sirdemog_func,parms=p4); #doing the integration
out5 = ode(y=y05,times=t,func=sirdemog_func,parms=p5); #doing the integration
# listouts = list(out1,out2,out3,out4,out5)

cols <- rainbow(5)
plot(out1[,1],out1[,3],type="l",lwd=2,xlab="Time (years)",ylab="Fraction Infected");
abline(h=(I01/(1-Perturb)),col="RED",lty='dashed'); #plot the equilibrium value, as a check

lines(out2[,1],out2[,3],lwd=2, col=cols[2])
lines(out3[,1],out3[,3],lwd=2, col=cols[3])
lines(out4[,1],out4[,3],lwd=2, col=cols[4])
lines(out5[,1],out5[,3],lwd=2, col=cols[5])
# for(x in 1:5){
#   out <- listouts[[x]]
#   lines(out[1],out[3],lwd=2, col=cols[x])
# }

plot(out[,2],out[,3],type="l",xlab="Fraction Uninfected",ylab="Fraction Infected");
points(S0/(1+Perturb),I0/(1-Perturb),col="RED",pch=19); 

z = spectrum(out[,3], plot=FALSE); #Calculating the power spectrum

plot((1/z$freq)/Steps,sqrt(z$spec),type="l",xlim=c(0,30),xlab="Period",ylab="Power"); 
max_index <- which.max(sqrt(z$spec))
abline(v = ((1/z$freq)/Steps)[max_index], col='RED')



