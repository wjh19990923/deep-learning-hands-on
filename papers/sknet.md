# Selective Kernel Networks

## Bibliography

- Authors: Xiang Li, Wenhai Wang, Xiaolin Hu, Jian Yang
- Venue and year: CVPR 2019, pp. 510-519
- Primary paper: [CVF Open Access](https://openaccess.thecvf.com/content_CVPR_2019/html/Li_Selective_Kernel_Networks_CVPR_2019_paper.html)
- Preprint: [arXiv:1903.06586](https://arxiv.org/abs/1903.06586)
- Official code: [implus/SKNet](https://github.com/implus/SKNet)
- Code license review: pending before any code reuse

## Why I read it

SENet chooses how strongly to pass each existing channel. SKNet asks a different question: can the network choose the receptive-field scale used to construct each output channel? This makes it a useful example of attention as conditional operator selection.

## Problem

Standard convolutional layers have a fixed kernel configuration after training. Multi-branch networks expose several receptive fields, but a static sum or concatenation does not adapt the mixture to the current input. SKNet introduces a sample-dependent selection among scale branches.

## Core idea

An SK unit is organized as **Split - Fuse - Select**:

1. **Split:** apply parallel transformations with different effective kernel sizes.
2. **Fuse:** sum the branches and summarize the result globally.
3. **Select:** use the summary to produce per-channel softmax weights across branches, then form a weighted sum.

Unlike SE, the gates answer “which branch should produce this channel?” rather than only “how much of this channel should pass?”

## Computation

For two branches with outputs \(\widetilde U, \widehat U \in \mathbb{R}^{C \times H \times W}\), the paper uses a 3x3 path and an effective 5x5 path. The latter is implemented efficiently with a 3x3 dilated convolution of dilation 2.

The branches are fused:

\[
U=\widetilde U+\widehat U.
\]

Global average pooling gives \(s\in\mathbb{R}^{C}\), followed by a compact descriptor:

\[
z=\operatorname{ReLU}(\operatorname{BN}(Ws)), \qquad
d=\max(C/r,L),
\]

where the paper uses \(L=32\) as a typical lower bound. Two learned projections create branch logits. For each channel, softmax makes branch weights sum to one:

\[
a_c=\frac{e^{A_c z}}{e^{A_c z}+e^{B_c z}},\qquad
b_c=1-a_c.
\]

The selected output is

\[
V_c=a_c\widetilde U_c+b_c\widehat U_c.
\]

The mixture varies by sample and channel, but each branch itself remains a fixed learned convolution after training.

## Evidence reported by the paper

In the paper's ImageNet comparison at 224x224 evaluation, SKNet-50 reports 20.79% top-1 error with 27.5M parameters and 4.47 GFLOPs. The listed ResNeXt-50 baseline reports 22.23% with 25.0M parameters and 4.24 GFLOPs.

To separate architecture from additional capacity, the authors compare wider, deeper, and higher-cardinality ResNeXt variants with similar complexity. Their table reports improvements of 0.10-0.23 percentage points for those capacity-matched changes versus 1.44 points for SKNet-50 over the stated baseline.

The paper also analyzes learned branch attention while changing object scale and reports that larger objects tend to increase attention to the larger-kernel path for many channels. This supports input-dependent behavior, though it does not establish that every channel has a simple semantic interpretation.

These results have not been reproduced in this repository.

## Interpretation

SKNet can be viewed as a small mixture-of-experts system in which experts are receptive-field branches and routing happens independently for each output channel. Softmax matters: unlike independent sigmoid gates, it creates competition between branches.

The “adaptive receptive field” description should be interpreted carefully. The candidate receptive fields are designed in advance; the model adapts their mixture rather than inventing an arbitrary sampling geometry.

## Limitations

- Parallel branches require both paths to be computed before selection, so a low weight does not automatically save inference work.
- Candidate scales and branch count are fixed by the designer.
- The fused global descriptor discards spatial layout before predicting branch weights.
- A single branch weight per channel is broadcast over space, preventing different regions from choosing different scales within the same channel.
- Softmax forces competition even when preserving both scales independently might be useful.
- Complexity-matched tables reduce, but do not eliminate, dependence on implementation and training recipe.

## Relations

- [SENet](senet.md) uses a similar global descriptor but gates existing channels independently.
- [CBAM](cbam.md) adds a spatial selection stage instead of choosing among convolutional scales.
- Dynamic and deformable convolution methods change weights or sampling positions in different ways; SKNet primarily mixes a finite set of predesigned branches.

## Reproduction log

Status: not started.

A useful reproduction should compare SKNet with a static two-branch sum and with capacity-matched wider/deeper baselines. It should log learned branch weights against controlled changes in object scale, not just classification accuracy.

## Open questions

- Does the branch preference remain stable across random seeds?
- Would spatially varying routing improve dense prediction enough to justify its cost?
- How much of the gain comes from multiple branches before the selector is learned?
- Is softmax competition better than independent sigmoid gating under matched compute?
