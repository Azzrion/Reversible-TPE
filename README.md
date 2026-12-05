# Reversible Thumbnail-Preserving Encryption

MATLAB source code associated with the research manuscript:

**Reversible Thumbnail-Preserving Encryption via Predictive Coding and Adaptive Residual Compression**

## Introduction

Thumbnail-preserving encryption (TPE) aims to protect sensitive image content while retaining thumbnail visibility for efficient image browsing and management in cloud storage environments.

This research presents a reversible thumbnail-preserving encryption framework based on adaptive gradient-weighted prediction, block-adaptive Golomb–Rice coding, and bit-plane embedding. The framework aims to improve thumbnail fidelity while enabling lossless recovery of the original image.

## Source Code

The currently released MATLAB source code includes the following key algorithmic components:

- Adaptive gradient-weighted prediction (AGW-MED)
- Inverse prediction
- Prediction residual generation
- Adaptive Golomb–Rice coding and decoding
- Multi-bit-plane data embedding
- Recovery information extraction

## Experimental Evaluation

The experimental evaluation considers the following thumbnail block sizes:

- 8 × 8
- 16 × 16
- 32 × 32
- 64 × 64
- 128 × 128

The primary evaluation metrics include:

- Peak Signal-to-Noise Ratio (PSNR)
- Structural Similarity Index Measure (SSIM)
- Embedding Payload Rate (EPR)
- Pixel-wise reconstruction accuracy

## Implementation Status

The released source code contains key algorithmic components of the existing implementation, including modules from an earlier version of the framework. It does not yet constitute a complete standalone implementation of the revised manuscript.

This repository is intended to facilitate examination of the principal algorithmic procedures and improve research transparency. Additional implementation details may be released as our ongoing research progresses.

## Acknowledgments

We sincerely appreciate the valuable comments and constructive suggestions provided by the reviewers, which have contributed to improving the technical rigor, clarity, transparency, and reproducibility of this research.
