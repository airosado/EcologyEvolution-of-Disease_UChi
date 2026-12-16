
rm(list = ls())
require(deSolve);

par(mfrow=c(1,1)); #we want 2 graphs, with a pause in between
par(ask="TRUE");


#################################################################################
#                                                                               #
#                         Start of Part 1: Stochastic SIR and ODE               #                               
#                                                                               #
#################################################################################


##################The function for the epidemic burnout approximation - DON'T CHANGE THIS
InfEpi<-function(beta,gamma,S0,I0,i){ #the inf-epi function

	return (1 - i - exp(-(beta/gamma)*(S0*i + I0)))
  
}
################## End of the burnout approximation function ##################


###################SIR model equations - DON'T CHANGE THIS
SIR<-function(t,y,p){
	S = y[1];
	I = y[2];
	with(as.list(p), {
		dS.dt = -beta*S*I;
		dI.dt = beta*S*I - gamma*I;
		return(list(c(dS.dt,dI.dt)));
	})
} 
################ End of the SIR model equations #############################

############ Parameter Values and Initial conditions #######################
SInit = 50;
IInit = 1;
betaHat = 2.5e-2;
beta = betaHat/(SInit+IInit);
gamma = 0.01;
p2 = c(beta=beta,gamma=gamma);
MaxTime = 1500;
maxRlzn = 2500; #The number of realizations.  We want as high as possible, but too high means slow
##############################################################################


############################ Using uniroot to calculate the fraction infected ###########
z = uniroot(f=InfEpi,interval=c(0,1),beta=beta,gamma=gamma,S0=SInit,I0=IInit);
FractInf = z$root;
######################################################################################

################# Using ode to solve the SIR model ###################################
y0 = c(S=SInit,I=IInit); #Initial conditions

t2 = seq(from=0,to=MaxTime,by=2); #time

out = ode(y=y0,times=t2,func=SIR,parms=p2); #numerical integration

plot(out[,1],out[,3],type="l",ylab="Infected Hosts",xlab="Time",ylim=c(0,2.0*max(out[,3])));

LegendNames = c("Deterministic","Stochastic");
Lines = c(1,1);
Colors = c("BLACK","RED");
legend(x=1000,y=0.9*max(out[,3]),legend=LegendNames,lwd=Lines,bty="n",col=Colors, cex = 0.75);

################################### End of ode integration

############################### The Stochastic SIR Model #####################

FreqOut  = numeric(0); #This vector keeps track of the frequencies of different outcomes
for(i in (0:SInit)){
	FreqOut[i+1] = 0; #Initializing at 0.  Outcomes range from 0 to SInit, but array indices range from 1 to (SInit+1)
}

for(rlzn in (1:maxRlzn)){ #looping over realizations
	SStor = numeric(); #for storing S values
	IStor = numeric(); #for storing I values
	tStor = numeric(); #for storing t values
	
	t = 0; #time starts at 0
	S = SInit; I = IInit;  #for each rlzn, start S and I at the initial values

	i = 1; #this is the index for the number of events
	
	#* OLD *#
	# while((t<MaxTime)&&((S>0)&&(I>0))){ #go until run out of S or I, or until time is very long
	# 
	# 			#Store the numbers right away, so that you have the initial values
	# 			tStor[i] = t;  
	# 			SStor[i] = S;
	# 			IStor[i] = I;
	# 			
	# 			rate_param = beta*S*I + gamma*I ; # Line 1: define the rate param for the exp'l
	# 			nexttime = rexp(1, rate = rate_param) ; # Line 2: get one expon'l variate, with rate from line 1
	# 			t = t + nexttime ; # L ine 3: add the expon'l variate to the time
	# 			prob_trans = (beta*S*I)/(beta*S*I+gamma*I) ; # Line 4: calculate the transmission prob.
	# 			rand = runif(1) ; # Line 5: get one uniform(0,1) variate
	# 			# Lines 6-9 (following): If statement, followed by up-dating of S and I, as appropriate
	# 			if(rand <= prob_trans){# Line 6: if condition
	# 			  S = S-1 ;# next event is a transmission event # Line 7: Update appropriately	
	# 			  I = I+1 ;# update S and I accordingly # Line 8: Update appropriately
	# 			  }else{ # Line 650778098B Don't forget the else...
	# 			    I = I+1 ;# Line 9; Update appropriately
	# 			  }
	# 			i = i+1 ;
	# 			} # Line 9B Finish off with a closing bracket...
	# # } #while t
	#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~# NEW
	while((t<MaxTime)&&((S>0)&&(I>0))){
	  tStor[i] = t;
	  SStor[i] = S;
	  IStor[i] = I;
	  
	  rate_param = beta*S*I + gamma*I ; # Line 1: define the rate param for the exp'l
	  nexttime = rexp(1,rate_param); # Line 2: get one expon'l variate, with rate from line 1
	  t = t + nexttime; # Line 3: add the expon'l variate to the time
	  prob_trans = (beta*S*I)/(beta*S*I + gamma*I); # Line 4: calculate the transmission prob.
	  rand = runif(1); # Line 5: get one uniform(0,1) variate
	  # Lines 6-9 (following): If statement, followed by up-dating of S and I, as appropriate
	  if(rand < prob_trans){ # Line 6: if condition
	    S = S-1; # Line 7: Update appropriately	; transmission
	    I = I+1; # Line 8: Update appropriately ; transmission
	  }
	  else{ # Line 650778098B Don't forget the else...
	    I = I-1; # Line 9; Update appropriately ; removal
	  }
	  i = i + 1;
	}
	#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~#
	if(rlzn<11){ #plot the first realization (more than that, and it's too messy)
		lines(tStor,IStor,col="RED");
	}
	Outcome = SInit - S; #calculating the outcome, which is the number infected at the end of the epidemic
	FreqOut[Outcome+1] = FreqOut[Outcome+1] + 1; #Storing the outcome
}
#############Plotting observed versus expected outcomes ###################################
plot(c(0:SInit),FreqOut/maxRlzn,type="h",xlab="Epidemic Size",ylab="Frequency"); #plot the frequency of different outcomes, using histogram-like bars


##########Print out the expected and observed number of times there were no infections
cat("Expected:",(gamma/(beta*SInit+gamma))^(IInit)," Observed:",FreqOut[1]/maxRlzn,"\n");

########################### End of the Stochastic SIR model #####################


#################################################################################
#                                                                               #
#                         Start of Part 2: The Jump Chain                       #                               
#                                                                               #
#################################################################################
	
################ Calculate and plot the jump chain ###############


########################The jump chain function
JumpChain<-function(beta,gamma,S0,I0){
  SIZE = S0+2; #need to calculate prob. of going beyond total S pop, even tho that prob=0
  r = numeric(); #vector of transmission probabilities
  P = array(0,dim=c(SIZE,SIZE+I0+1)); #need to allow for total number infected: SIZE+I0+1
  
  for(i in (0:S0)){
    r[i+1] = i/(i + (gamma/beta)); #set up transm'n prob for each S and I value 
    P[S0+2,i+1] = 0.00; #can't ever get to S0+1 (it's +2 because R is a stupid language)
  } #i
  r[S0+2] = 0.0;
  #Missing lines start here
  #1. The prob of getting the actual initial S and I is of course...what?
  P[S0+1,I0+1] = 1;  
  #Next are the probabilities of no epi's at all
  # 2.  The probability of having one removal
  P[S0+1,I0] = P[S0+1,I0+2]*(1-r[S0+1]); 
  
  #Now we calculate the probabilities of MORE removals. We start at one less than the maximum.  Why?  Think about it.
  j = I0-2;
  #3.  The prob of each successive number of removals.  Note that each value depends on the previous value.
  # Also, notice that we start at the maximum value of j, and work our way DOWN, not UP
  while(j>=0){
    P[i+1,j+1] = P[S0+1,I0+2]*(1-r[S0+1]) ; 
    j = j - 1;
  } #j
  
  #Now we calc. the probabilities of having some new infections
  i = S0-1; #Start near the top, work down
  while(i>=0){
    j = S0+I0-i; #j starts at min possible infected - 1
    while(j>=0){
      #j is the number infected, so start at the max and go down 		
      if(j<(S0+I0-i)){ 
        P[i+1,j+1] = P[i+1,j+1]*(1-r[i+1]) # P[i+2,j+1]*(r[i+1]*(S0-i+1))/(1 - sum(P[i+1,1:j+1])); #4. Calculate Removal events
      }else{
        P[i+1,j+1] = 0.0;  #can't have fewer tot indiv's (i+j) than started with
      } #end of else
      if(j>1){
        #Already took care of the removal prob, so now add in the transmission prob
        # P[i+1,j+1] = P[i+1,j]*(r[i+1]*(S0-i))/(1 - sum(P[i+1,1:j])); #5. Addin transmission events. The key word here is ADD!!
        P[i+1,j+1] = P[i+2,j+1]*(r[i+1]*(S0-i+1))/(1 - sum(P[i+1,1:j+1])); #5. Addin transmission events. The key word here is ADD!!
        # P[i+1,j+k] = P[i+1,j+k] + P[i+1,j+k-1]; 
        } #if
      j = j - 1;
    } #j
    i = i - 1;
  }#i
  
  #Weirdly, P has the outcomes in decreasing order
  #This next loop puts them in increasing order
  Output = numeric();
  for(i in (0:(S0))){
    Output[i+1] = P[S0-i+1,1];
  }
  return(Output);
  
} 
#################### End of the Jump Chain function #########################

############# Calculate the jump chain
JumpOut = JumpChain(beta,gamma,SInit,IInit);

############# Plot the jump chain
lines(c(0:(SInit)),JumpOut,col="RED");

############# Plot the prediction of the burnout approximation
abline(v=(FractInf*SInit),col="BLUE",lwd=2);

LegendNames = c("Simulation","Jump Chain","Burnout Approximation");
Lines = c(1,1);
Colors = c("BLACK","RED","BLUE");
legend(x=15,y=0.25,legend=LegendNames,lwd=Lines,bty="n",col=Colors, cex = 0.6);

##############################################  The End ############
