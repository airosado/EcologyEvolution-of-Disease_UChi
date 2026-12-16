# Lab 7: Vectored Diseases

BIOS 23409, spring 2023. My written responses. This is the revised version I resubmitted.

## Part 1

![Figure 1](figures/figure01.png)

*Legend overlaps with plotted line as a result of formatting issues when exporting pdf.*

## Part 2

![Figure 2](figures/figure02.png)

## Question 1

Starting at NMStart + 0.05 makes a significant difference to the YH vector and the graphical output on account of lgNM being graphed on a log scale. The adjustment of NMStart prevents boundary-related issues with NMSet.

R0 is the product of the number of new infections per old infection per unit time in a completely susceptible population and the lifespan of an infection. The starting value of *N_(M)* is calculated when *R₀ = 1.* This is the lowest value of *R₀* at which the disease can invade. Thus, the value of *N_(M)* calculated when *R₀ = 1* is the mosquito population that exists at the point in the system when the minimum possible number of new infections per old infection per unit time are occurring.

NMSet makes up the series of values for mosquito population over which the lower panel is plotted. Given the extreme nature of the point at which *R₀ *is calculated (described above), problems with border conditions can be avoided by adding 0.05 to the initial value in NMSet.

## Question 2

The lower panel reveals that the number of infected humans increases as the mosquito population increases *relative to* the human population. Thus, as the number of mosquitos per human increases, the number of infected humans rises. Without population control, *N_(M)* will go unchecked and the mosquito population relative to the human population will only increase, resulting in increasingly large numbers of infected humans.

Thus, mosquito population control contributes to maintaining or reducing the number of mosquitos per human and, in doing so, to reducing the number of human infections.
