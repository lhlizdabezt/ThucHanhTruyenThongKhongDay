# v1.0.2 - Static Preview and Release Status Sync

## Release Scope

This patch keeps the wireless communications portfolio package aligned with the current public requirement: English reviewer copy, release-backed source, SVG motion evidence, and a static PNG image reference for HR, faculty, seminar, and engineering review.

## What Changed

- Restored `assets/portfolio-preview.png` as a raster image reference generated from the verified SVG visual.
- Updated the README release section from stale previous-release wording to the current `v1.0.2` release line.
- Added a release asset checklist covering the SVG motion visual, PNG preview, and source snapshot.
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
- Static PNG preview renders from the same SVG without text overlap.
- MATLAB visible plot labels and top-level comments are English.
- Lecture and exam PDFs are listed in the evidence index.
- Release assets should include a source archive, the visual SVG, and the static PNG preview.
