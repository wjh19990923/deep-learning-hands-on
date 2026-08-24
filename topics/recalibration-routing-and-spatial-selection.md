# Recalibration, routing, and spatial selection

This note compares [SENet](../papers/senet.md), [SKNet](../papers/sknet.md), and [CBAM](../papers/cbam.md) using a taxonomy chosen for this repository. It is not organized around the chapter structure of a secondary source.

## The main distinction

All three methods compute an input-dependent gate, but they do not gate the same object:

- **SENet:** recalibrates existing channels.
- **SKNet:** routes each channel among receptive-field branches.
- **CBAM:** recalibrates channels and then selects spatial positions.

Calling all three “attention modules” hides this operational difference.

## Comparison

| Axis | SENet | SKNet | CBAM |
|---|---|---|---|
| Gated object | channel response | scale branch per channel | channel, then spatial position |
| Global descriptor | spatial mean | mean of fused branches | spatial mean + max for channel gate |
| Spatially varying gate | no | no | yes, but shared across channels |
| Branch competition | none | softmax across branches | none |
| Candidate operators | one existing feature path | multiple fixed convolution branches | one path plus channel/spatial masks |
| Main preserved signal | channel identity | channel identity and branch identity | channel identity first, spatial layout second |
| Main discarded signal | spatial arrangement | spatial arrangement in routing descriptor | channel identity in spatial mask |
| Characteristic cost | small MLP per block | parallel branches plus router | channel MLP plus resolution-dependent 7x7 convolution |

## A common abstraction

Each method can be written as conditional modulation:

\[
y=\sum_{m=1}^{M} g_m(x)\odot T_m(x).
\]

- SENet has one transformed feature and a channel gate.
- SKNet has multiple branch transforms and softmax routing weights.
- CBAM applies two modulations in sequence, so its effective gate is factorized across channel and space.

This abstraction is useful because it separates three design choices:

1. **Descriptor:** what evidence is retained to predict a gate?
2. **Gate domain:** channel, branch, position, or their combination?
3. **Normalization:** independent sigmoid weights or competing softmax weights?

## Decision guide

Use this only as a hypothesis generator; benchmark on the actual task.

- Start with **SENet** when shape preservation, conceptual simplicity, and low arithmetic overhead matter more than localization.
- Consider **SKNet** when object scale or receptive-field selection is central and parallel-branch cost is acceptable.
- Consider **CBAM** when location matters and a shared spatial mask is an acceptable approximation.
- Prefer a later coordinate-preserving or cross-dimensional method when the information discarded by full spatial/channel pooling is likely essential.

## What a fair experiment should control

- Same backbone insertion points.
- Same training recipe, augmentations, seeds, and evaluation crop.
- Parameter- and compute-matched baselines where possible.
- Throughput and memory in addition to FLOPs.
- Multiple tasks: classification alone may not reveal the value of spatial information.
- Ablations that isolate descriptor, gate domain, and normalization.

## Working hypotheses

1. SENet should be strongest when channel identity is informative and precise location is not required by the gate.
2. SKNet's advantage should grow when scale varies substantially, provided the candidate branches cover relevant scales.
3. CBAM should help dense or localization-sensitive tasks more than a channel-only gate, but its shared spatial mask may become a bottleneck when channels encode different regions.

These are hypotheses derived from the mechanisms, not claims established by the three papers together.

## Next reading

- Coordinate Attention: tests whether channel gating can retain directional position.
- Triplet Attention: tests cross-dimensional interactions rather than a simple channel-then-spatial factorization.
- ECA-Net: tests whether the channel MLP and dimensionality reduction are necessary.
