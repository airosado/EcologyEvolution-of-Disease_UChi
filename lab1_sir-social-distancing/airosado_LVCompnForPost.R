# Avery Rosado
# BIOS 23409
# Lab 1: LV

rm(list = ls())
require(deSolve);

LVComp<-function(t,y,p){
	N = y;
	with(as.list(p),{
		dN1.dt = r[1]*N[1]*(1-a[1,1]*N[1]-a[1,2]*N[2]);
		dN2.dt = r[2]*N[2]*(1-a[2,1]*N[1]-a[2,2]*N[2]);
		return(list(c(dN1.dt,dN2.dt)));
	})
}

a = matrix(c(0.02,0.01,0.01,0.03),nrow=2);
r = c(1,1);
p2 = list(r,a);

# t2 = c(1,5,10,20); #stupid
t2 = seq(from=0,to=20,by=0.01);

N0 = c(10,10);
out = ode(y=N0,times=t2,func=LVComp,parms=p2);

par(mfrow = c(2,1)) # <-- 2 graphs, 2 rows

plot(out[,1],out[,2],type="l",xlab="Time",ylab="Species N1 or Species N2");
lines(out[,1],out[,3],lwd=2);
legend(x=10,y=35,legend=c("N1","N2"),bty="n",lwd=c(1,2));

##-- AIR --##
# Plot: Species 1 x Species 2
plot(out[,2],out[,3],type="l",xlab="Spcies 1, N1",ylab="Species N2");


		