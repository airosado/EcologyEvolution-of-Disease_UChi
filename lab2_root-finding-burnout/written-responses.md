# Lab 2: Numerical Root-Finding and the Burnout Approximation

BIOS 23409, spring 2023. My written responses.

## Question 1

*Using the code in which you compared the burnout approximation to the SIR model, try reducing the final time. Why does the discrepancy between the SIR model and the burnout approximation get larger as you reduce the final time? Why is the approximation fairly close when the final time is large but not infinite?*

The Burnout Approximation makes more simplistic assumptions regarding the behavior of the population over the course of a disease; namely, it treats infectious individuals as removed from the population because it is constructed around the assumption that the infectious period is short. When final time is large, this treatment holds because the infectious period is shorter than the time to recovery and immunity. However, as the final time is reduced, the infectious period and the recovery time become more similar, and the assumptions around which the Burnout Approximation are constructed do not hold, making the model less accurate. The Burnout Approximation is not likely to hold as time approaches infinity, however, because it cannot account for the possibility of disease resurgence, unlike the SIR model.

## Question 2

![Figure 1](figures/figure01.png)

*Eq. 1*

*Show that Eq. 1 has a positive root of R0 \> 1.*

![Figure 2](figures/figure02.png)

![Figure 3](figures/figure03.jpeg)

![Figure 4](figures/figure04.jpeg)

## Question 3

*We are using a value of R0 = 2.3, based on estimates of the original COVID-19 variant, and we are assuming that there is no social distancing and no vaccination. What fraction of people do your calculations predict would become infected by COVID-19 in the absence of social distancing and vaccination?*

Fraction Infected, SIR: 0.8624865 Fraction Infected, Burn Approx: 0.8624972 (Difference: 1.066533e-05)

## Question 4

*As discussed in lecture, a key conclusion of the burnout approximation is that epidemics do not ends because everyone has gotten infected. Explain why epidemics end. Be sure to invoke the relative rates at which transmission and removal occur, and how these rates change as the fraction susceptible changes (assume that transmission and removal are both constant; among other things, this means again assuming that no social distancing occurs).*

Epidemics end as a result of a decline in the susceptible population, which inhibits transmission. As an epidemic progresses and *S* decreases, a greater proportion of the population is removed and the rate of removal may overcome the transmission rate. Removal occurs with death and recovery/immunity. Thus, over time, *S* decreases, leading to a decrease in transmission rate and an increase in removal rate assuming that no such measures as social distancing are in place (if social distancing were to be instituted, *S* will likely be maintained over a greater period of time without transmission or removal rates increasing).

## Question 5

*…What values do you get in each case? Why will this difference make it hard for hospitals to plan for the surge?*

\[SIR\] Maximum Fraction Infected when S0 = 0.25: 0.05177075 ; when S0 = 0.85: 0.5187512

Overall, we observe that as the fraction susceptible, *S*, increases, the fraction infected, *I*, increases as well. The concurrent increase in *S* and *I* is unexpected and at odds with typical disease behavior. This observation may be the result of the BA.2 variant’s high transmissibility and potential evasion of immunity gained through previous exposure or vaccination. The surge will be inclusive a large portion of the population; were it not for the variant’s resistance to immunity, hospitals could predict roughly what percent of the population was likely to come down with the disease and have a better sense of what resources would be necessary to prepare for the surge. However, with increased *S* and *I*, resources are likely to be stretched to an unknown extent.
