# Wireless Communications Laboratory

<p align="center">
  <img src="assets/portfolio-motion.svg" alt="Wireless communications laboratory covering fading, OFDM and MIMO" width="100%" />
</p>

Six MATLAB labs examine how path loss, fading, channel estimation, and antenna processing affect wireless links. The simulations compare bit error rate (BER), outage probability, or spectral efficiency with analytical references or saved course results.

## Laboratory guide

| Lab | Study | Start here |
|---|---|---|
| 1 | Path loss, log-normal shadowing, and Rayleigh outage probability | [Outage model](matlab/Lab%2001/a2__OP_PathLoss_Shadowing.m) |
| 2 | BPSK over flat Rayleigh and Rician channels with an AWGN reference | [Rayleigh BER](matlab/Lab%2002/a0__BER_BPSK_Rayleigh.m) |
| 3 | Channel estimation and zero-forcing (ZF) and minimum mean-square error (MMSE) equalization | [Equalizer comparison](matlab/Lab%2003/Cau_4.m) |
| 4 | Pilot-based OFDM channel estimation with least-squares (LS) interpolation and DFT refinement | [OFDM receiver](matlab/Lab%2004/Cau_3.m) |
| 5 | 2 x 2 MIMO detection, singular-value-decomposition (SVD) precoding, and average capacity | [SVD precoding](matlab/Lab%2005/WithSVD_Precoding.m) |
| 6 | Transmit antenna selection, receive selection combining, and Alamouti diversity | [Alamouti diversity](matlab/Lab%2006/PhanTap_Alamouti.m) |

## Simulation results

### BPSK in flat Rayleigh fading

![Semilog plot comparing simulated Rayleigh BPSK BER with Rayleigh and AWGN theory](assets/plots/lab-02-bpsk-rayleigh-ber.png)

Lab 2 uses 100,000 bits at each of 13 nominal SNR points. The receiver equalizes using the simulated channel coefficient. The Rayleigh comparison includes path-loss attenuation, and the script plots the AWGN reference over the first seven points.

### OFDM channel estimation

![OFDM bit error rate versus noise variance for LS, DFT-refined, and perfect-CSI channel references](assets/plots/lab-04-ofdm-channel-estimation-ber.png)

Lab 4 uses 64 subcarriers, 48 data positions, four pilots, a 16-sample cyclic prefix, and a two-tap channel. The DFT-refined estimate keeps the first two impulse-response taps after pilot interpolation. The LS curve comes from the script's saved reference values. The perfect-channel-state-information (CSI) curve is analytical.

### MIMO precoding and idle spatial modes

![Two error rates and the fraction of active bit positions across 12 signal-to-noise ratios](assets/plots/lab-05-svd.png)

At 5 dB, the two transmit modes carried 23,330 bits across 40,000 possible bit positions. The receiver made errors on 6.23% of the transmitted bits. Counting a decision on every position, including noise-only positions, raised the measured error fraction to 24.54%. Both numbers describe the same 20,000 simulated channel realizations. The difference comes from the denominator and the extra decisions.

The [Lab 5 guide](docs/REVIEW_GUIDE.md) derives the allocation rule and explains how to reproduce the [12-point comparison](docs/lab-05-svd.csv). The [figure script](scripts/render_svd.py) reads that CSV.

## Run the simulations

1. Clone the repository and open it in MATLAB with Communications Toolbox available.
2. Set the selected folder under `matlab/` as the current folder. Keep any local helper scripts in that folder.
3. Run the script from the laboratory guide. The script opens its result figures and prints or stores its numerical arrays.
4. To reproduce the Lab 2 and Lab 4 figures from the repository root, run the following commands.

```matlab
addpath('scripts')
render_wireless_evidence
```

The MATLAB figure script uses a fixed seed for the Lab 2 and Lab 4 exports. The [course document index](docs/PDF_EVIDENCE_INDEX.md) lists the related topics.

## Frequently asked questions

**Why is an idle mode different from a bit error?** With no transmit power, the receiver observes only noise on that mode. Counting a guessed symbol there changes the error fraction. Use the active-mode BER when evaluating transmitted bits.

**Can I compare the capacity and bit rates directly?** The capacity expression assumes Gaussian inputs. The bit decisions use binary phase-shift keying. The capacity curve describes a channel bound in bits per second per hertz.

**Why do the curves change between runs?** Each run draws random data, channel coefficients and noise. The saved Lab 5 comparison uses GNU Octave 11.3.0 with seed 2026.

## Downloads

The [latest release](https://github.com/lhlizdabezt/ThucHanhTruyenThongKhongDay/releases/latest) links the versioned source and figure exports. The [Wireless Communications coursework archive](https://github.com/lhlizdabezt/TruyenThongKhongDay) contains the related team reports.

[Luong Hai Long](https://github.com/lhlizdabezt) · [LinkedIn](https://www.linkedin.com/in/lhlizdabezt)
