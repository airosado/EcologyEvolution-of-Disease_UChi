rm(list=ls())
JacobianStuff<-function(beta,gamma,lambda,phi,C,Nhat){

	numerator = beta*(lambda^(-1-C^2))*(lambda-1)*gamma #numerator of didN
	denominator = gamma*lambda*(gamma-beta*(lambda^(-1-C^2))*Nhat)#denominator of didN
	didN = numerator/denominator;

	numerator = beta*(lambda^(-1-C^2)) #numerator of didZ
	denominator = gamma-beta*(lambda^(-1-C^2))*Nhat #denominator of didZ
	didZ = numerator/denominator;
	
	dFdN = 1-(lambda*Nhat*didN);
	dFdZ = -1*lambda * Nhat * didZ; 
	
	dGdN = phi*(((lambda-1)/lambda) + Nhat*didN);
	dGdZ = phi*didZ*Nhat;

	Det =  (dFdN*dGdZ) - (dFdZ*dGdN);
	Tr2Minus4Det = (dFdN+dGdZ)^2 - 4*((dFdN*dGdZ) - (dFdZ*dGdN))

	return(c(Det,Tr2Minus4Det));
	
}


#I have inserted the Burnout function for you
Burnout<-function(beta,gamma,S0,I0,phi,C,i){
	
	return(1 - i - (1 + ((beta*C*C)/gamma)*(S0*i + I0) )^(-1/(C*C)));

}


#Parameter Values that I am giving to you
lambda = 9.0; #Reproductive rate
beta = 2.0; gamma = 1.0/5.0; #Transmission and removal

##################### FOR phi and C YOU MUST FIND VALUES THAT REPRODUCE THE FIGURE###########
maxn = 1e4; #Number of generations                                                          #
phi = 23; #Pathogen overwintering X relative susceptibility                                  #
C = 0.85; #Heterogeneity                                                                    #
#############################################################################################  


V = C*C;

#Equilibrium values
Neqm = 1 - ((1/lambda)^(-C^2))*((-gamma*lambda)/(beta*C^2*(lambda-1)*(1+phi))); #Insert the expression for Nhat here
Zeqm = phi*Neqm*((lambda-1)/lambda); #Insert the expression for Zhat here

#Initial conditions
oldN = Neqm*1.002; 
oldZ = Zeqm;

#You must store the old values of N and Z
NStor = numeric();
ZStor = numeric();


#For loop starts here
numgens <- 1:maxn
for(n in numgens){
  NStor[n] = oldN;
  ZStor[n] = oldZ;
  
  #I am giving you the uniroot line
  FractInf = uniroot(f=Burnout,interval=c(0.0,1.0),beta=beta,gamma=gamma,phi=phi,S0=oldN,I0=oldZ,C=C);
  
  #insert the N equation here
  Nsolv <- oldN*lambda*(1 - FractInf$root)
  #insert the Z equation here
  Zsolv <- oldN*phi*(FractInf$root)
  #update oldN here
  oldN <- Nsolv
  #update oldZ here
  oldZ <- Zsolv
  #For loop ends here
}
    

################### The rest is graphics that you don't need to change ###############
#Time Series graph
par(mfrow=c(2,1));
par(mai=c(0.65,0.75,0.3,0.75));
Total = 50;
Start = maxn-Total
Gens = c((Start+1):maxn);
Time = c(1:Total);
plot(Time,log10(NStor[Gens]),type="l",lwd=2,axes=FALSE,xlab="",ylab="");
axis(1,pretty(range(Time),5));
axis(2,pretty(range(log10(NStor[Gens])),5));
mtext(text="Generations (years)",side=1,padj=3.0);
mtext(text="log10 Host density",side=2,padj=-3.5);
mtext(text="log10 Pathogen density",side=4,padj=3);
par(new="TRUE");
plot(c(1:Total),log10(ZStor[Gens]),type="l",axes=FALSE,xlab="",ylab="");
axis(4,pretty(range(log10(ZStor[Gens])),5));


#Phase portrait
plot(log10(NStor),log10(ZStor),cex=0.1,axes=FALSE,xlab="",ylab="");
points(log10(Neqm),log10(Zeqm),col="RED",cex=2.0,pch=19);
axis(1,pretty(range(log10(NStor)),5));
axis(2,pretty(range(log10(ZStor[Gens])),5));
mtext(text="log10 Host density",side=1,padj=3.0);
mtext(text="log10 Pathogen density",side=2,padj=-3);

Answer = JacobianStuff(beta=beta,gamma=gamma,lambda=lambda,phi=phi,C=C,Nhat=Neqm);
cat("Det:",Answer[1],"  Tr^2 - 4*Det:",Answer[2],"\n");




