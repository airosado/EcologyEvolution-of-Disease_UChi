# Lab 3: The SIRS Model, Oscillations, and Syphilis vs. Gonorrhea

BIOS 23409, spring 2023. My written responses. Question 2 is the revised answer I resubmitted.

## Question 1

*See script airosado_SIRDemog4.R*

Outputs:
![Figure 1](figures/figure01.png)

## Question 2

*Revised answer.*

![Figure 2](figures/figure02.jpeg)

![Figure 3](figures/figure03.jpeg)

![Figure 4](figures/figure04.jpeg)

Both eigenvalues are shown to be complex; both of their real parts are positive. This reveals that sustained oscillations characterize the behavior of the differential equations.

![Figure 5](figures/figure05.jpeg)![Figure 6](figures/figure06.jpeg)

Literature range validated.

## Question 3

![Figure 7](figures/figure07.png)

As w increases, the host spends increasingly less time in the immune class (ie. less immunity is conferred). Over w=0.05,0.2 oscillations are observed and their period decreases as w is increased. Once w is raised to 2, oscillations no longer characterize the system and, as such, period is no longer a very useful characterization of the system. Any period that does exist is very large.

Gonorrhea remains constant in the fraction of individuals it infects, while syphilis oscillates over a certain period. The former does not confer immunity, while the latter does. We observe above that as the time in the immune class decreases, oscillation decreases. This is in alignment with the descriptions for these two diseases. The oscillatory nature of incidence in syphilis is expected for this disease; the time spent in the immune class is much longer for this disease, therefore there is a period over which oscillations occur, and incidence rises and falls naturally accordingly. It may be coincidence that explains the overlap of syphilis case increases with the sexual revolution.
