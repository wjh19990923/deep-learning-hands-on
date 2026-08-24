# CBAM: Convolutional Block Attention Module

## Bibliography

- Authors: Sanghyun Woo, Jongchan Park, Joon-Young Lee, In So Kweon
- Venue and year: ECCV 2018, pp. 3-19
- Primary paper: [CVF Open Access](https://openaccess.thecvf.com/content_ECCV_2018/html/Sanghyun_Woo_Convolutional_Block_Attention_ECCV_2018_paper.html)
- Preprint: [arXiv:1807.06521](https://arxiv.org/abs/1807.06521)
- Official code: [Jongchan/attention-module](https://github.com/Jongchan/attention-module)
- Code license review: pending before any code reuse

## Why I read it

CBAM is a compact test of whether channel selection and spatial selection provide complementary information. It is also a useful case study in design order: the paper explicitly compares sequential and parallel combinations.

## Problem

Channel-only recalibration assigns one weight to an entire feature map and therefore cannot directly identify important locations. Pure spatial attention, on the other hand, may ignore which feature channels are informative. CBAM constructs both forms of attention with small additional cost.

## Core idea

Given \(F \in \mathbb{R}^{C\times H\times W}\), CBAM applies two masks sequentially:

\[
F' = M_c(F)\odot F, \qquad
F'' = M_s(F')\odot F'.
\]

The channel mask \(M_c\in\mathbb{R}^{C\times1\times1}\) answers “what feature types matter?” The spatial mask \(M_s\in\mathbb{R}^{1\times H\times W}\) then answers “where are informative responses after channel refinement?”

## Computation

### Channel attention

Average and maximum pooling over space form two channel descriptors. They pass through the same bottleneck MLP and are added before sigmoid:

\[
M_c(F)=\sigma\left(
\operatorname{MLP}(\operatorname{AvgPool}_{H,W}(F))+
\operatorname{MLP}(\operatorname{MaxPool}_{H,W}(F))
\right).
\]

The shared MLP uses reduction ratio 16 in the reported default configuration.

### Spatial attention

After channel refinement, average and maximum pooling across channels produce two \(H\times W\) maps. Concatenating them and applying a 7x7 convolution gives the spatial mask:

\[
M_s(F')=\sigma\left(
f^{7\times7}\left([
\operatorname{AvgPool}_{C}(F');
\operatorname{MaxPool}_{C}(F')]
\right)\right).
\]

The same spatial mask is broadcast to every channel.

## Evidence reported by the paper

The ablation study reports that combining channel and spatial attention sequentially with channel first performed best among the tested orders. On its ResNet-50 ImageNet setup, the paper reports:

- baseline ResNet-50: 24.56% top-1 error, 3.858 GFLOPs;
- ResNet-50 + SE: 23.14% top-1 error, 3.860 GFLOPs;
- ResNet-50 + CBAM: 22.66% top-1 error, 3.864 GFLOPs.

The spatial-attention ablation reports that average-plus-max channel pooling followed by a 7x7 convolution outperformed the tested 3x3 and standard 1x1 alternatives. The paper also reports results across multiple classification backbones and detection datasets, plus Grad-CAM visualizations.

These are paper-reported results and have not been reproduced here.

## Interpretation

CBAM decomposes a full \(C\times H\times W\) attention tensor into a channel factor followed by a spatial factor. This is efficient but restrictive: it assumes the useful attention pattern can be approximated by a channel mask and a shared spatial mask.

Average and maximum pooling provide complementary summaries. The mean describes distributed response; the maximum captures a prominent activation. Their usefulness is an empirical finding in the paper, not a guarantee that they are sufficient statistics.

## Limitations

- Channel attention loses position; spatial attention loses channel identity.
- The spatial mask is shared across channels, so different channels cannot attend to different locations at that stage.
- Sequential factorization introduces an order dependency; errors in channel gating affect the spatial stage.
- A fixed 7x7 convolution may be mismatched to object scale or feature-map resolution.
- Pooling emphasizes first-order and extreme statistics while ignoring richer distributions.
- Grad-CAM illustrations are qualitative and should not be treated as causal explanations.
- Small GFLOP overhead still requires hardware-specific latency measurement.

## Relations

- [SENet](senet.md) supplies the channel-only baseline that CBAM generalizes with max pooling and spatial refinement.
- [SKNet](sknet.md) routes among scale branches but does not create an explicit position-wise mask.
- Triplet Attention later explores cross-dimension interactions through rotated views of the tensor.

## Reproduction log

Status: not started.

A first reproduction should test channel-only, spatial-only, both sequential orders, and parallel fusion under the same training seeds. Latency should be measured at several feature-map sizes because the 7x7 spatial convolution has resolution-dependent cost.

## Open questions

- Does channel-first remain best outside the tested CNN backbones?
- How much information is lost by sharing one spatial mask across channels?
- Would coordinate-preserving pooling outperform full 2D pooling at comparable cost?
- Are accuracy gains stable when modern training recipes already improve the backbone substantially?
