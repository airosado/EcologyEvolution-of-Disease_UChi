# Avery Rosado
# BIOS 23409
# Lab 2: Numerical Root-finding and The Burnout Approximation

#This code calculates roots of functions numerically
#In this case, we use a straight line, with the assignment being to
#change the code so that it finds the positive root of a paraboloa.

rm(list = ls())

parabola <- function(beta,gamma,i, epsilon){ #This function is a straight line # --> epsilon has been added; func now for parabola
  
  return ((i - beta) * (i + gamma) - epsilon)
  
}

##########################################################
# Part I: Calculating the root for one set of parameters.#
##########################################################

epsilon <- 20
m = 3; b = 2; #Here are the parameters that we will pass to the function.

x = seq(from=-10,to=10,by=0.01); #x is a chunk of the positive real number line
y = parabola(beta=m,gamma=b,i=x, epsilon = epsilon); #y holds the output of the function
plot(x,y,type="l");  #plotting the function
abline(h = 0, lty = "dashed")

#The next line calculates the root of the function.
#uniroot is a function that returns the root of a function that you give it
#Try "?uniroot" to learn more about it, but here are 3 key facts:
#1. You must tell uniroot the name of your function: f = Line
#2. You also tell it the interval to search: interval = c(0,20)
#3. Lastly, you give it the parameters that parabola needs: beta=m,gamma=b
z = uniroot(f=parabola,interval=c(0,20),beta=m,gamma=b, epsilon = epsilon);
abline(v = z$root, lty = "dashed")
#uniroot gives a bunch of things to z, but the most important is the root
#to find out what the root is, we do as follows:
TrueRoot = b/m;
cat("The true root:",TrueRoot," Numeric root:",z$root," Difference:",TrueRoot-z$root,"\n");

#to see what else is in z, try typing "z" at the command prompt

##################################################################
#Part II: calculating the root numerically, for a range of values#
##################################################################

rootStor = numeric(); #Declare a vector to store the roots in:
j = 1; #j keeps track of how many roots we have calculated
epsrange = seq(from=0.75,to=5.0,by=0.1); #the range of values over which we will calculate the root
for(m in epsrange){ #loop over the values of m
  z = uniroot(f=parabola,interval=c(0,20),beta=m,gamma=b, epsilon = m); #calculate the root for each value of m
  rootStor[j] = z$root; #store the root
  j = j + 1; #update j
}

plot(epsrange,rootStor,type="l",xlab="epsilon",ylab="root"); #plot the roots versus the values of m
