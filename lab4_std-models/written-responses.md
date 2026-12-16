# Lab 4: Modeling STDs

BIOS 23409, spring 2023. My written responses. This is the revised version I resubmitted.

## Parts a and b

![Figure 1](figures/figure01.png)

## Part c

![Figure 2](figures/figure02.jpeg)

![Figure 3](figures/figure03.jpeg)

*Explain why this means that the eigenvalue of the Jacobian is equal to (Rnaught – 1)\*gamma:*

Rnaught is the dominant eigenvalue of the matrix *R*. We aim to show that (Rnaught-1)\*gamma is equal to the dominant eigenvalue of the Jacobian.

When 1 is subtracted from this value and the difference is multiplied by gamma, the product should be equal to the eigenvalue of the Jacobian. The dominant eigenvalue of R is equal to the dominant eigenvalue of J when the above manipulation is performed. This is further reflected in equations 9 and 10, which allow for the equivalency between the two to be formally observed. 9 represents equivalencies in trace while 10 represents equivalencies in determinant; together, they enable comparison of eigenvalues.

## Part d

*Briefly explain why the model shows that, even though hosts vary in their risk, the rate of increase in the infection rate is the same for high risk and low risk hosts.*

The outputs of the model show that both high and low risk hosts increase in the fraction of their population infected at the same rate. However, low-risk populations begin to grow in proportion infected at a later time than high-risk populations, and the former reaches a lower peak proportion infected.

Biologically, this makes sense as a low-risk population may will lag behind a high-risk population temporally; it will take a greater number of infections to increase the risk of exposure enough that high-risk populations would be infected en masse. This does not, however, influence the rate of infection.

High risk individuals, once they begin to be infected, are likely to infect other high risk individuals, and low risk individuals are more likely to infect other low risk individuals. This is a generally observed phenomenon in nature that is reflected in the transmission matrix of this model. The lowest probabilities lie in transmission between population types.

Thus, populations are binned together by risk level and rate of infection over time is made equivalent as a result of transmission between members of the same risk level.
