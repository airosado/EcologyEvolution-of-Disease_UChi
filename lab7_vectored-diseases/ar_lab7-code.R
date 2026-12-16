###--------------------------------###
###--- Lab 7: Vectored Diseases ---###
###--------------------------------###
rm(list = ls())
library(deSolve)

###------------###
###--- PT 1 ---###
###------------###

##-- Parameters --##
NH <- 1000
NM <- 10000
muH <- 5.5*10^-5
vH <- NH*muH
muM <- 0.143
vM <- NM*muM
gammaH <- 0.033
THM <- 0.5
TMH <- 0.8
b <- 0.5
r <- b/NH # biting rate
##-- Setup --##
R0 <- 1 # lowest value of R0 at which the disease can invade
# NM_0 <- ((R0^2)*muM*(gammaH+MH)*NH)/b*THM*b*TMH

##-- ODE Solve --##
p2 <- list(NH, NM, muH, vH, muM, vM, gammaH, THM, TMH, b, r)

XH0 = 10^3;
YH0 = 10^-0.5;
XM0 = 10^4;
YM0 = 10^1;
inits <- c(XH0, YH0, XM0, YM0)

t2 <- seq(0,1000,0.1)

solvefunc <- function(t,y,p){ # t, time; y, state; p, parameters
  XH = y[1] ;
  YH = y[2] ;
  XM = y[3] ;
  YM = y[4] ;
  with(as.list(p),{
    dXH.dt =  vH - r*THM*YM*XH - muH*XH;
    dYH.dt = r*THM*YM*XH - muH*YH - gammaH*YH;
    dXM.dt = vM - r*TMH*YH*XM - muM*XM;
    dYM.dt = r*TMH*YH*XM - muM*YM;
    return(list(c(dXH.dt, dYH.dt, dXM.dt, dYM.dt)));
  })
}

out <- ode(y = inits, times = t2, func = solvefunc, parms = p2)

pdf('/Users/airosado/Desktop/CLASSES/Fourth Year/BIOS23409/Labs/Lab7/graph1.pdf')
plot(out[,1], log10(out[,2]), type="l", xlab="Time (days)",ylab="Population Size", lwd=1, xlim = c(0,1000), ylim = c(-2,4)); 
lines(out[,1], log10(out[,3]), lty = 2); 
lines(out[,1], log10(out[,4]), lwd = 2 ); 
lines(out[,1], log10(out[,5]), lwd = 2, lty = 2); 

LegendNames <- c("Susc. Humans", "Inf. Humans", "Susc. Mosq.", "Inf. Mosq")
LineWidths <- c(1,1,2,2)
LineTypes <- c(1,2,1,2)
legend(x=600,y=4.25, legend = LegendNames, lty = LineTypes, lwd = LineWidths, bty = "n")
dev.off()

######################################################################################

###------------###
###--- PT 2 ---###
###------------###

YHvec <- c()

t_final <- 1e5 
t2 <- seq(0,t_final,1)
inits <- c(943.4, 0.0943, 50.11, 0.01321)

#- Calculate NMStart HERE, USING THE CALCULATION DESCRIBED IN THE NOTES ABOVE -#
i <- 1
# R0 <- 1
# NM0 <- (R0^2*muM*NH*(gammaH + muH))/(b*TMH*b*THM)
NM0 <- muM*(muH + gammaH)*NH*(((1/b)^2)/(THM*TMH))
NMStart <- log10(NM0)
NMStart <- NMStart
NMSet <- seq(NMStart,5,0.1)
for(lgNM in NMSet){
  NM <- 10^lgNM # lgNM is on a log scale therefore ocnvert to a linear scale
  vM <- NM*muM
  p2 <- list(NH, NM, muH, vH, muM, vM, gammaH, THM, TMH, b, r)
  out <- ode(y = inits, times = t2, func = solvefunc, parms = p2)
  # STORE FINAL VALUE OF YH
  # YHvec[i] <- out[,3][t_final]
  YHvec[i] <- out[nrow(out),3]
  # RESET INITIAL CONDITIONS VECTOR (y0) TO EQBM VALS OF STATE VARS
  inits <- c(out[nrow(out), 2:5])
  
  i <- i+1
  print(length(YHvec))
}

pdf('/Users/airosado/Desktop/CLASSES/Fourth Year/BIOS23409/Labs/Lab7/graph_erroneous.pdf')
plot(log10(10^NMSet/NH), YHvec, type = "l", xlab = "log10(NM/NH)", ylab = "EQBM # Infected Humans", xlim = c())
dev.off()


