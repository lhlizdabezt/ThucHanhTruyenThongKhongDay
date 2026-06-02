# Review Guide

## Fast Review Path

| Order | Artifact | What It Proves |
|---|---|---|
| 1 | `README.md` | Public explanation, scope control, contact links, and reviewer map |
| 2 | `assets/portfolio-motion.svg` | Stable visual summary with ASCII-safe English text |
| 3 | `matlab/Lab 02/a0__BER_BPSK_Rayleigh.m` | BER simulation over a Rayleigh fading channel |
| 4 | `matlab/Lab 03/Cau_4.m` | ZF and MMSE equalizer comparison after channel estimation |
| 5 | `matlab/Lab 04/Cau_3.m` | OFDM receiver flow with LS and DFT-refined channel estimation |
| 6 | `matlab/Lab 05/WithSVD_Precoding.m` | MIMO SVD precoding and capacity review |
| 7 | `matlab/Lab 06/PhanTap_Alamouti.m` | Diversity comparison across BER and average capacity |

## MATLAB Inspection Notes

Use MATLAB with the target lab folder on the path. Most files are scripts. Helper functions in Lab 03 and Lab 02 should stay in the same folder as their calling scripts.

When reviewing a plot, check:

- channel model assumptions;
- SNR or noise-power range;
- Monte Carlo trial count;
- theoretical curve or reference array;
- BER, outage probability, or average-capacity interpretation.

## Academic Boundary

This repository should be evaluated as coursework and portfolio evidence. The code demonstrates modeling, simulation, and result interpretation. It does not claim a deployed wireless modem, RF hardware implementation, or production-grade validation.

## Writing Standard

The public repository uses concise English technical writing inspired by IEEE and Harvard-style clarity: factual claims, clear tables, restrained tone, and evidence-first organization.
