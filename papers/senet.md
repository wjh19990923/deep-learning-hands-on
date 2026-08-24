# Squeeze-and-Excitation Networks

## Bibliography

- Authors: Jie Hu, Li Shen, Gang Sun
- Venue and year: CVPR 2018, pp. 7132-7141
- Primary paper: [CVF Open Access](https://openaccess.thecvf.com/content_cvpr_2018/html/Hu_Squeeze-and-Excitation_Networks_CVPR_2018_paper.html)
- Preprint: [arXiv:1709.01507](https://arxiv.org/abs/1709.01507)
- Official code: [hujie-frank/SENet](https://github.com/hujie-frank/SENet)
- Code license review: Apache-2.0 shown on the repository page; no code copied here

## Why I read it

I want a minimal example of feature recalibration: a module that changes which features matter without changing the backbone's spatial convolution. SENet is a useful starting point because its design isolates three decisions - how to summarize a feature map, how to predict gates, and how to apply them.

## Problem

A convolution mixes local spatial and channel information, but the resulting channels are normally passed forward without an explicit, input-dependent assessment of their relative importance. The paper asks whether a network can use global context to rescale channels for each sample.

## Core idea

For a feature tensor (U \in \mathbb{R}^{C \times H \times W}), an SE block performs:

1. **Squeeze:** summarize each channel over all spatial positions.
2. **Excitation:** transform the resulting channel descriptor into (C) gates.
3. **Scale:** multiply every spatial value in channel (c) by gate (s_c).

The block therefore changes feature amplitude, not spatial resolution or channel count.

## Computation

Global average pooling produces one number per channel:

\[
z_c = \frac{1}{HW}\sum_{i=1}^{H}\sum_{j=1}^{W}U_c(i,j).
\]

A two-layer bottleneck predicts the gate vector:

\[
s = \sigma\left(W_2\,\operatorname{ReLU}(W_1 z)\right),
\]

where (W_1\) reduces (C) to (C/r), (W_2\) restores it to (C), and the paper normally uses reduction ratio (r=16). The output is

\[
\widetilde U_c(i,j)=s_c U_c(i,j).
\]

The same scalar (s_c) is broadcast across every position of a channel. The gate is sample-dependent because it is computed from the current feature tensor.

## Evidence reported by the paper

The paper inserts SE blocks into several families rather than testing one special backbone. On the ImageNet single-crop comparison in Table 2, the authors' ResNet-50 reimplementation reports 24.80% top-1 error, while SE-ResNet-50 reports 23.29%. Reported compute changes from 3.86 to 3.87 GFLOPs.

The complexity discussion reports approximately 2.5 million additional parameters for SE-ResNet-50 over a roughly 25 million parameter backbone. It also notes that removing the most parameter-heavy final SE stage reduces the relative parameter increase while changing ImageNet top-1 error by less than 0.1 percentage points in their experiment.

These are author-reported results, not results reproduced in this repository.

## Interpretation

My interpretation is that the main contribution is not “attention” in a broad sense but a clean conditional rescaling interface. Global pooling gives later channel gates access to the full receptive field, while the bottleneck lets the model learn cross-channel dependencies cheaply.

The block is especially easy to transfer because it preserves tensor shape. That convenience can partly explain its broad adoption, independently of any claim that its exact pooling or MLP is optimal.

## Limitations

- Global average pooling removes all spatial arrangement. Two channels with different spatial patterns but equal means look identical to the squeeze operation.
- One scalar controls an entire channel, so the block cannot emphasize one location while suppressing another in the same channel.
- The reduction ratio is a hand-chosen capacity constraint.
- Sigmoid gates are independent rather than competitive; multiple channels can be simultaneously amplified or suppressed.
- Small FLOP overhead does not guarantee equally small wall-clock overhead because pooling and small dense operations may be inefficient on particular hardware.
- Reported gains combine the mechanism with specific training recipes and backbones; they do not prove that SE is universally beneficial.

## Relations

- [SKNet](sknet.md) keeps global channel conditioning but uses it to choose among receptive-field branches.
- [CBAM](cbam.md) extends the recalibration target from channels to a subsequent spatial mask.
- Coordinate Attention, scheduled for later study, can be read as an attempt to retain positional information that 2D global pooling discards.

## Reproduction log

Status: not started. The public result table above is a reading record, not a local benchmark.

A fair first reproduction should compare ResNet-50 and SE-ResNet-50 under the same data pipeline, optimizer, schedule, seeds, and evaluation crop while reporting parameters, FLOPs, throughput, and peak memory.

## Open questions

- When does average pooling erase information needed to predict a useful channel gate?
- Is the two-layer MLP better than a local channel interaction at equal latency?
- How sensitive are gains to insertion position and reduction ratio on small datasets?
- Does calibration or robustness improve alongside top-1 accuracy?
