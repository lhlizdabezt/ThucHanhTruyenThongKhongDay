# Wireless simulation guide

## Lab 5 | SVD power allocation

The transmitter uses the singular value decomposition of a two-by-two complex channel. Let $g_1 \ge g_2$ be the squared singular values scaled by path gain and divided by noise variance. The transmitter splits total power $P$ between the two modes to maximize $\sum_{i=1}^{2} \log_2(1+g_i P_i)$.

For $g_2 > 0$, equating the marginal rates on both active modes and enforcing nonnegative power gives

$$
P_2=\max\left(0,\frac{P-1/g_2+1/g_1}{2}\right), \qquad P_1=P-P_2.
$$

If only the first gain is positive, all power goes to that mode. A channel with zero gain on both modes has zero capacity. The [allocation function](../matlab/Lab%2005/allocate_svd_power.m) handles both cases explicitly.

BPSK detection uses the sign of the real component after rotating the received vector by the conjugate transpose of the left singular vector matrix. Dividing by the effective amplitude would preserve this sign on active modes and would divide by zero on idle ones.

| Quantity | Interpretation |
|---|---|
| `BER_SVD` | Fraction of errors among both requested bit positions per trial, including guesses on any idle mode. This preserves the classroom comparison. |
| `BER_active` | Number of errors on powered modes divided by the total number of bits sent on those modes. |
| `R_SVD_av` | Average Gaussian-input channel capacity in bit/s/Hz. |

## Reproduce the comparison

From the repository root, use MATLAB or GNU Octave with the Lab 5 folder as the working directory.

```matlab
cd('matlab/Lab 05')
check_svd_power
rng(2026, 'twister')
WithSVD_Precoding
```

The [test function](../matlab/Lab%2005/check_svd_power.m) checks seven limiting cases and 100 additional parameter combinations. For each combination, it compares the calculated rate with rates for 1,001 candidate power splits.

The [recorded run](lab-05-svd.csv) used GNU Octave 11.3.0. At each of 12 nominal SNR values from 5 to 25 dB, the script generated 20,000 independent Rayleigh channel matrices. It used a normalized distance of 2, path-loss exponent 2 and complex noise variance 0.001. Random-number implementations can differ between software versions.

From the repository root, run `python scripts/render_svd.py` with NumPy and Matplotlib installed to regenerate the figure from the saved CSV. The script checks that the maximum absolute deviation from the saved reference is below 0.015 for the two-position error fraction and 0.08 bit/s/Hz for capacity. These are numerical consistency checks for this saved run.

## Reading the other labs

- Lab 1 compares outage probability with the path-loss and shadowing model.
- Lab 2 draws a fading coefficient for each symbol. Its horizontal axis is nominal SNR before the distance factor.
- Lab 3 estimates a three-tap channel before applying zero-forcing and minimum mean-square error equalization. Keep all helper functions in the same directory.
- Lab 4 uses the saved least-squares reference and generates the DFT-refined estimate from four pilots in each OFDM symbol. Increasing noise variance reduces SNR.
- Lab 6 compares diversity schemes using binary signaling. Verify the number of bits per trial before comparing error rates.
