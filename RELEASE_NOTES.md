# v1.0.0 - Reviewer-Ready Wireless Communications Practice

## Release Scope

This release publishes `ThucHanhTruyenThongKhongDay` as a public English portfolio repository for wireless communications practice. It organizes MATLAB simulations, lectures, exam-preparation PDFs, review documentation, and an ASCII-safe visual asset for GitHub review.

## What Changed

- Added a complete English README for HR, faculty, seminar, and engineering reviewers.
- Added `.gitignore` and `.gitattributes` for MATLAB, PDF, SVG, and release hygiene.
- Added `assets/portfolio-motion.svg` as a line-free visual reviewer card.
- Added `assets/portfolio-preview.png` as a static raster preview generated from the SVG.
- Added `docs/REVIEW_GUIDE.md` and `docs/PDF_EVIDENCE_INDEX.md`.
- Normalized public folder names to English and ASCII: `matlab`, `lectures`, `exams`, and `Lab 01` through `Lab 06`.
- Cleaned MATLAB comments and plot labels to remove mojibake and keep visible output in English.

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
- Static PNG preview renders without text overlap.
- MATLAB visible plot labels and top-level comments are English.
- Lecture and exam PDFs are listed in the evidence index.
- Release assets should include a source archive and the visual SVG.
