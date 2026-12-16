# Lab 5: Competition Between Pathogen Strains and the Evolution of Virulence

BIOS 23409, spring 2023. My written responses. The Question 1 text and Question 2 are the revised answers I resubmitted.

## Question 1: the conditions under which strain 2 can invade

Handwritten work for parts 1–6:

![Figure 1](figures/figure01.jpeg)

![Figure 2](figures/figure02.jpeg)

![Figure 3](figures/figure03.jpeg)

![Figure 4](figures/figure04.jpeg)

![Figure 5](figures/figure05.jpeg)

*Revised answer.*

*Q: Explain why this result implies that, if new pathogen strains are not continually being introduced through mutation, then natural selection should drive beta towards infinity and gamma and m towards zero.*

I1 and I2 represent two pathogen strains. R01 and R02 represent these strands’ respective transmissibility (the number of infections a single infected individual can be predicted to lead to). A new pathogen strain should, in many cases, be more transmissible than an older strain on account of adaptation.

Continuous introduction of new pathogen strains via mutation allows for perpetual variation in virulence of a pathogen. Without this introduction, competition will be reduced as a few strains or one strain remain dominant and become increasingly good at being spread. Beta rises in response to these strains. Gamma and m, or recovery/immunity rate and the rate of loss from the system, respectively, will decrease in response to this increasingly effective pathogen, which will be highly effective against susceptible individuals and individuals who cannot recover.

Over time, without continuous introduction, the pathogen becomes better at infecting individuals, but the population being infected simultaneously gains increased resistance. Susceptible population dwindles and the infection is hard pressed to find hosts. Over time, the disease infection rate (and in the case of epidemics, the epidemic itself) may/will die out.

## Question 2: testing your theoretical results

![Figure 6](figures/figure06.png)

*Beta2 was raised from 1.0 to increase the value of Rnaught-squared (given Rnaught-squared = beta2/(gamma2 + m2 + mu). To find the most optimal value (e.g., the value that most accurately replicated the graphs included in the problem set), I looped over values from 0 to 50 in increments of 1 and 0.1. In specific ranges of values of interest, I reduced step size as well as the range of the sequence. For example, it became clear that between 5 and 6, the appropriate behavior was exhibited, so I created graphs for every 0.01 values between 5 and 6. This enabled a somewhat accurate depiction. I could not get closer than this no matter my manipulation of initial conditions and beta2.*
