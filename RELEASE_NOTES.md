# v1.0.3 - Remove Duplicate PNG Preview

## Release Scope

This patch removes the duplicated `assets/portfolio-preview.png` image because the README already uses the SVG visual as the canonical project image.

## What Changed

- Removed `assets/portfolio-preview.png` from the repository.
- Removed the duplicated PNG image embed from the README.
- Updated the README release section to the current `v1.0.3` release line.
- Kept the release asset checklist focused on the SVG motion visual and source snapshot.
- Kept all public README prose, tables, image captions, and labels in US English.
- Preserved the academic boundary: this is MATLAB wireless-communications coursework and portfolio evidence, not a production radio product.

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
