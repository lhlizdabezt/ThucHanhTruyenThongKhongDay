# v1.0.1 - Portfolio SVG Spacing Cleanup

## Release Scope

This patch keeps the wireless communications portfolio visual clean on GitHub by fixing the release-backed metric tile and removing the duplicated static PNG preview from the README surface.

## What Changed

- Resized the four lower metric tiles in `assets/portfolio-motion.svg` so the final `Release backed` tile fits inside the main panel.
- Shortened the lower SVG captions to prevent overflow at GitHub embed size.
- Removed the duplicate `assets/portfolio-preview.png` README preview and kept the SVG as the single visual asset.
- Updated README asset and quality-check wording to match the SVG-only presentation.

## Technical Scope

- Path loss and log-normal shadowing.
- Rayleigh and Rician fading distributions.
- BPSK BER over fading channels.
- LMS channel estimation.
- ZF and MMSE equalizers.
- OFDM with perfect CSI, LS estimation, and DFT-refined estimation.
- 2x2 MIMO with and without SVD precoding.
- Standard diversity, TAS/SC, and Alamouti diversity.

## Verification Checklist

- README text, tables, captions, and labels are English.
- SVG text is ASCII-safe and has no moving connector lines behind text.
- SVG visual renders without text overlap.
- MATLAB visible plot labels and top-level comments are English.
- Lecture and exam PDFs are listed in the evidence index.
- Release assets should include a source archive and the visual SVG.
