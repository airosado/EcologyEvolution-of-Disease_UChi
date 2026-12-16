# Lab 6: Stochastic SIR

BIOS 23409, spring 2023. My written responses. This is the revised version I resubmitted.

## Part a

![Figure 1](figures/figure01.png)

*Figure 1*

![Figure 2](figures/figure02.png)

*Figure*

## Part b

*Based on your simulations, what is the effect of increasing S on the trajectories in the upper graph? What is the effect on the difference between the deterministic model (the numerical integrations, the black line) and the stochastic model?*

New response: Increasing *S,* number of susceptible hosts, results in a lower amount of noise displayed in the system. Lower noise levels will result in less of a difference between the stochastic and deterministic models (there is no discernable noise in the deterministic model).

Increasing *S*, number of susceptible hosts, results a lowered rate of transmission and, in turn, decline in the number of *I*, infected hosts. The susceptible state is favored over the infected state in the jump chain prediction of the SIR model.

Increases to *S* result in greater observable differences between the stochastic and deterministic SIR models. The deterministic model is reliant on assumptions including homogeneity in host susceptibility and infectiousness across a population, and large population size. The stochastic SIR model incorporates randomness in transmission into the model and incorporates each hoost as an independent individual into the model (meaning that homogeneity is not assumed and probability of transmission or infection lie at the level of the individual). The deterministic model holds for smaller populations; larger ones exhibit stochastic characteristics as *S* increases.

## Part c

*Briefly explain why your results from part b suggest that increasing population size will cause epidemics to be more predictable.*

Increasing population size will facilitate a larger *S* and, in turn, make stochastic prediction feasible. Stochastic models have greater predictive capacity than deterministic models because they take into account randomness in events leading to transmission and in individual characteristics. Transmission is probabilistic only for stochastic models.
