###--- PSet 5 ---###
rm(list = ls())
require(deSolve);
for(x in seq(5,6,0.01)){
  #- Parameters -#
  beta = c(5,x); # Beta ****
  # gamma = c(1.0, 1.0); # gamma
  gamma = c(1.0, 1.0);
  m = c(0,0); 
  nu = 0.015; 
  mu = nu; # mu
  #
  S0 <- 0.203
  I10 <- 0.01177832512315
  I20 <- 0.00003
  inits <- c(S0, I10, I20)
  
  p2 = list(beta,gamma,m,nu,mu);
  t2 <- seq(from=0, to=1000, by=0.01) 
  #- Func -#
  competitionfunc <- function(t,y,p){
    S = y[1];
    I1 = y[2];
    I2 = y[3];
    with(as.list(p), {
      dS.dt = mu - beta[1]*S*I1 - beta[2]*S*I2 - mu*S; # --> Eq 1
      dI1.dt = beta[1]*S*I1 - (gamma[1] + m[1] + mu)*I1; # --> Eq 2
      dI2.dt = beta[2]*S*I2 - (gamma[2] + m[2] + mu)*I2; # --> Eq. 3
      
      return(list(c(dS.dt,dI1.dt,dI2.dt)));
    })
  }
  #- Set-up -#
  #- Output -#
  out = ode(y=inits,times=t2,func=competitionfunc,parms=p2); #doing the integration
  
  #- Visualize -#
  
  par(mfrow=c(3,1));
  
  plot(out[,1],out[,2],type="l",lwd=2,xlab=x,ylab="Susceptible hosts");
  abline(h = max(out[,2]),col="RED");
  
  plot(out[,1],out[,3],type="l",lwd=2,xlab=x,ylab="Strain 1");
  abline(h = max(out[,3]),col="RED");
  
  plot(out[,1],out[,4],type="l",lwd=2,xlab=x,ylab="Strain 2");
  abline(h = max(out[,4]),col="RED"); #plot the equilibrium value, as a check
}
