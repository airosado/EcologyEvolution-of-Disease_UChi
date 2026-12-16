# BIOS 23409: Ecology and Evolution of Infectious Diseases

Labs from BIOS 23409 (The Ecology and Evolution of Infectious Diseases) at the University of Chicago, spring 2023. Each lab folder has my R code and my written responses, converted from Word to Markdown with their figures.

| Lab | Topic | Code |
|---|---|---|
| `lab1_sir-social-distancing/` | SIR model with social distancing; logistic growth; Lotka–Volterra competition | `airosado_lab1.R`, `airosado_LogisticGrowthForPost2020.R`, `airosado_LVCompnForPost.R` |
| `lab2_root-finding-burnout/` | Numerical root-finding and the burnout approximation | `LoopLinearRootFind-1.R`, `ParabolaRosado.R`, `RangeOfValues_Rosado.R`, `SIR-BurnoutRosado.R`, `SIRBurnoutPlay_Rosado.R` |
| `lab3_sirs-oscillations/` | SIRS model and oscillations; syphilis vs. gonorrhea | `airosado_SIRDemog4.R` |
| `lab4_std-models/` | STD transmission between high- and low-risk groups; R0 | `airosado_pset4.R` |
| `lab5_strain-competition-virulence/` | Competition between pathogen strains and the evolution of virulence | `PSet5.R`, `find_beta2.R` |
| `lab6_stochastic-sir/` | Stochastic vs. deterministic SIR models | `HW7VersionB.R` |
| `lab7_vectored-diseases/` | Vector-borne disease dynamics in humans and mosquitoes | `ar_lab7-code.R` |
| `lab8_insect-outbreaks/` | Insect outbreaks and seasonal forcing | `InsectForPost-1.R`; handwritten Jacobian derivation in `jacobian-derivation.pdf` |

Notes:

- Where I resubmitted a lab after feedback, the write-up uses my revised answers and says which ones they are.
- Several scripts started from instructor-provided starter code (for example, the `ForPost` and `VersionB` files) that I completed or modified. The assignment handouts are not included.
- Most scripts use the `deSolve` R package.
