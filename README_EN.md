<!-- GENERATED FILE: edit readme-en/*.md, then run scripts/build-readme.ps1 -->
<p align="center">
  <a href="README.md">简体中文</a>
  &nbsp;|&nbsp;
  <a href="README_EN.md"><strong>English</strong></a>
</p>

# Deep Learning Hands-On

These are my ongoing study notes for *大队长手把手带你发论文* (V2 Workshop Edition), written by the Bilibili creator 科研水神大队长. The main thread follows the deep-learning papers and modules discussed in the book, then returns to the original papers, project pages, and official code for verification, comparison, reproduction, and reflection.

> [!IMPORTANT]
> This is an unofficial, independent study repository and is not endorsed by the original author. It contains no text, screenshots, figures, or companion code copied from the book and is not a substitute for the original work. Rights in the source work remain with its author and other applicable rights holders.

This long-form README is generated rather than maintained as one giant file. Its English source chapters live in `readme-en/` and are assembled by the repository build script.

## Navigation

- [Project principles](#project-principles)
- [Repository structure](#repository-structure)
- [Learning roadmap](#learning-roadmap)
- [Explicit paper map from the book](#explicit-paper-map-from-the-book)
- [Contributing and license](#contributing-and-license)

## Project principles

- Clearly identify the repository as personal study notes for *大队长手把手带你发论文*, V2 Workshop Edition.
- Return to primary papers instead of turning paid secondary material into a public substitute.
- Distinguish claims made by papers, views expressed by others, and my own judgments.
- Do not publish text, screenshots, figures, companion code, paper PDFs, datasets, or model weights copied from restricted sources.
- Prefer original diagrams; verify licenses before reusing third-party code or media.
- Record evidence, limitations, failures, and open questions in addition to implementation details.

## Repository structure

- `readme/`: ordered source chapters for the Chinese README.
- `readme-en/`: ordered source chapters for the English README.
- `scripts/build-readme.ps1`: builds both `README.md` and `README_EN.md`.
- `bibliography/`: paper indexes, the dated Consensus snapshot, and reusable structured data.
- `papers/`: original notes organized by paper.
- `topics/`: cross-paper comparisons and thematic reviews.
- `experiments/`: reproduction environments, procedures, and results.
- `diagrams/`: original diagrams that may be published.
- `docs/plan/`: implementation plans and acceptance records.

## Learning roadmap

1. [001 - Repository foundations and copyright boundaries](docs/plan/001-repository-foundation.md)
2. [002 - Seed paper index and note template](docs/plan/002-paper-index-and-template.md)
3. [003 - First original notes and thematic comparison](docs/plan/003-first-notes-and-synthesis.md)
4. [004 - Modular README and complete explicit-paper catalog](docs/plan/004-modular-readme-and-literature-catalog.md)
5. [005 - Bilingual README and language switcher](docs/plan/005-bilingual-readme.md)

Available notes:

- [SENet](papers/senet.md)
- [SKNet](papers/sknet.md)
- [CBAM](papers/cbam.md)
- [Recalibration, routing, and spatial selection: a cross-paper comparison](topics/recalibration-routing-and-spatial-selection.md)

## Explicit paper map from the book

This catalog covers sources explicitly introduced by a “Title” field in the PDF. The extraction found 58 occurrences and **56 unique papers** after deduplication. SHISRCNet supports both Sections 6.2 and 6.4; CM-UNet appears in Sections 5.6 and 6.7. Sections 6.1 and 6.3 do not name a uniquely identifiable source paper, so no paper is guessed for them.

Titles were extracted from the PDF text layer, then searched and fetched one by one through Consensus on **2026-08-25**. A paper title links to its DOI whenever a DOI is available. The five titles for which Consensus returned no DOI remain unlinked; Consensus is shown only as a separately labeled metadata aid. Full author lists, complete venue strings, and reusable fields remain available in the [full metadata table](bibliography/all-papers.md) and [CSV dataset](bibliography/consensus-catalog.csv).

### Chapter 1: Channel Attention

1. **§1.1 · PDF 7** · [Squeeze-and-Excitation Networks](https://doi.org/10.1109/cvpr.2018.00745)<br>
   *Jie Hu et al. · 2017 · CVPR · 35,868 Consensus citations · DOI 10.1109/cvpr.2018.00745 · [Consensus record](https://consensus.app/papers/squeezeandexcitation-networks-hu-shen/b1b4e246c98c52178bf96b02f5bd9097/?utm_source=chatgpt) · [SENet note](papers/senet.md)*

2. **§1.2 · PDF 10** · [Selective Kernel Networks](https://doi.org/10.1109/cvpr.2019.00060)<br>
   *Xiang Li et al. · 2019 · CVPR · 2,758 Consensus citations · DOI 10.1109/cvpr.2019.00060 · [Consensus record](https://consensus.app/papers/selective-kernel-networks-li-wang/5c060df95a2d5fc5b9f0fbeafd030cb5/?utm_source=chatgpt) · [SKNet note](papers/sknet.md)*

3. **§1.3 · PDF 11** · [CBAM: Convolutional Block Attention Module](https://doi.org/10.1007/978-3-030-01234-2_1)<br>
   *Sanghyun Woo et al. · 2018 · arXiv · 25,190 Consensus citations · DOI 10.1007/978-3-030-01234-2_1 · [Consensus record](https://consensus.app/papers/cbam-convolutional-block-attention-module-woo-park/d49f16046c315f068b326ef523e405bb/?utm_source=chatgpt) · [CBAM note](papers/cbam.md)*

4. **§1.4 · PDF 15** · [Rotate to Attend: Convolutional Triplet Attention Module](https://doi.org/10.1109/wacv48630.2021.00318)<br>
   *Diganta Misra et al. · 2020 · WACV · 1,008 Consensus citations · DOI 10.1109/wacv48630.2021.00318 · [Consensus record](https://consensus.app/papers/rotate-to-attend-convolutional-triplet-attention-module-misra-nalamada/d1f20cfd87b152f682e248c94fd092b6/?utm_source=chatgpt)*

5. **§1.5 · PDF 18** · [Coordinate Attention for Efficient Mobile Network Design](https://doi.org/10.1109/cvpr46437.2021.01350)<br>
   *Qibin Hou et al. · 2021 · CVPR · 5,182 Consensus citations · DOI 10.1109/cvpr46437.2021.01350 · [Consensus record](https://consensus.app/papers/coordinate-attention-for-efficient-mobile-network-design-hou-zhou/9c5caa8d3f945d6c925af731cfd156e0/?utm_source=chatgpt)*

6. **§1.6 · PDF 20** · [ECA-Net: Efficient Channel Attention for Deep Convolutional Neural Networks](https://doi.org/10.1109/cvpr42600.2020.01155)<br>
   *Qilong Wang et al. · 2019 · CVPR · 6,398 Consensus citations · DOI 10.1109/cvpr42600.2020.01155 · [Consensus record](https://consensus.app/papers/ecanet-efficient-channel-attention-for-deep-wang-wu/4e505e5a5cc05f208102510dcbf720fb/?utm_source=chatgpt)*

7. **§1.7 · PDF 22** · [Dual Attention Network for Scene Segmentation](https://doi.org/10.1109/cvpr.2019.00326)<br>
   *J. Fu et al. · 2018 · CVPR · 6,177 Consensus citations · DOI 10.1109/cvpr.2019.00326 · [Consensus record](https://consensus.app/papers/dual-attention-network-for-scene-segmentation-fu-liu/97c6030a6ab85c0ca71810c116752a87/?utm_source=chatgpt)*

### Chapter 2: Spatial Attention

8. **§2.1 · PDF 26** · **Attention is All you Need**<br>
   *Ashish Vaswani et al. · 2017 · venue pending · 189,112 Consensus citations · DOI pending · [Consensus record](https://consensus.app/papers/attention-is-all-you-need-vaswani-shazeer/948b6cae9eab51d59363e00237be52cd/?utm_source=chatgpt)*

9. **§2.2 · PDF 30** · [Contextual Transformer Networks for Visual Recognition](https://doi.org/10.1109/tpami.2022.3164083)<br>
   *Yehao Li et al. · 2021 · IEEE TPAMI · 679 Consensus citations · DOI 10.1109/tpami.2022.3164083 · [Consensus record](https://consensus.app/papers/contextual-transformer-networks-for-visual-recognition-li-pan/919b12cedab85cd19feb4f1e9fc5d34a/?utm_source=chatgpt)*

10. **§2.3 · PDF 32** · [Efficient Multi-Scale Attention Module with Cross-Spatial Learning](https://doi.org/10.1109/icassp49357.2023.10096516)<br>
   *Daliang Ouyang et al. · 2023 · ICASSP · 1,571 Consensus citations · DOI 10.1109/icassp49357.2023.10096516 · [Consensus record](https://consensus.app/papers/efficient-multiscale-attention-module-with-crossspatial-ouyang-he/eac8a489b9f25b5b9687c20f935a35f9/?utm_source=chatgpt)*

11. **§2.4 · PDF 35** · [SeaFormer: Squeeze-enhanced Axial Transformer for Mobile Semantic Segmentation](https://doi.org/10.48550/arxiv.2301.13156)<br>
   *Qiang Wan et al. · 2023 · arXiv · 196 Consensus citations · DOI 10.48550/arxiv.2301.13156 · [Consensus record](https://consensus.app/papers/seaformer-squeezeenhanced-axial-transformer-for-mobile-wan-huang/b59db9ad088a52bc859dd87f00fd13c6/?utm_source=chatgpt)*

12. **§2.5 · PDF 38** · [Large Selective Kernel Network for Remote Sensing Object Detection](https://doi.org/10.1109/iccv51070.2023.01540)<br>
   *Yuxuan Li et al. · 2023 · ICCV · 620 Consensus citations · DOI 10.1109/iccv51070.2023.01540 · [Consensus record](https://consensus.app/papers/large-selective-kernel-network-for-remote-sensing-object-li-hou/60260a62b38e5703ae4aff9d0befae44/?utm_source=chatgpt)*

13. **§2.6 · PDF 41** · [DilateFormer: Multi-Scale Dilated Transformer for Visual Recognition](https://doi.org/10.1109/tmm.2023.3243616)<br>
   *Jiayu Jiao et al. · 2023 · IEEE TMM · 337 Consensus citations · DOI 10.1109/tmm.2023.3243616 · [Consensus record](https://consensus.app/papers/dilateformer-multiscale-dilated-transformer-for-visual-jiao-tang/a038cf3dd26f5904945fd8c8fe9349fc/?utm_source=chatgpt)*

14. **§2.7 · PDF 44** · [Fast Vision Transformers with HiLo Attention](https://doi.org/10.48550/arxiv.2205.13213)<br>
   *Zizheng Pan et al. · 2022 · arXiv · 306 Consensus citations · DOI 10.48550/arxiv.2205.13213 · [Consensus record](https://consensus.app/papers/fast-vision-transformers-with-hilo-attention-pan-cai/f6471c0d2397598d8b5a04dcbf7d7299/?utm_source=chatgpt)*

15. **§2.8 · PDF 47** · [P2T: Pyramid Pooling Transformer for Scene Understanding](https://doi.org/10.1109/tpami.2022.3202765)<br>
   *Yu-Huan Wu et al. · 2021 · IEEE TPAMI · 315 Consensus citations · DOI 10.1109/tpami.2022.3202765 · [Consensus record](https://consensus.app/papers/p2t-pyramid-pooling-transformer-for-scene-understanding-wu-liu/ecb84bd464a7595485dcfc8eb6f0eace/?utm_source=chatgpt)*

16. **§2.9 · PDF 50** · [Focal Modulation Networks](https://doi.org/10.48550/arxiv.2203.11926)<br>
   *Jianwei Yang et al. · 2022 · arXiv · 475 Consensus citations · DOI 10.48550/arxiv.2203.11926 · [Consensus record](https://consensus.app/papers/focal-modulation-networks-yang-gao/9d1195d28c0f5f7d96d9138bd7eb12ba/?utm_source=chatgpt)*

17. **§2.10 · PDF 52** · [MCANet: Medical Image Segmentation with Multi-scale Cross-axis Attention](https://doi.org/10.1007/s11633-025-1552-6)<br>
   *Hao Shao et al. · 2023 · Machine Intelligence Research · 67 Consensus citations · DOI 10.1007/s11633-025-1552-6 · [Consensus record](https://consensus.app/papers/mcanet-medical-image-segmentation-with-multiscale-shao-zeng/de0b3fae5b59572bacdd24fd069f029f/?utm_source=chatgpt)*

18. **§2.11 · PDF 56** · [Poly Kernel Inception Network for Remote Sensing Detection](https://doi.org/10.1109/cvpr52733.2024.02617)<br>
   *Xinhao Cai et al. · 2024 · CVPR · 491 Consensus citations · DOI 10.1109/cvpr52733.2024.02617 · [Consensus record](https://consensus.app/papers/poly-kernel-inception-network-for-remote-sensing-cai-lai/394bc6a347645625ae65a2bdb7b7561d/?utm_source=chatgpt)*

19. **§2.12 · PDF 58** · [DEA-Net: Single Image Dehazing Based on Detail-Enhanced Convolution and Content-Guided Attention](https://doi.org/10.1109/tip.2024.3354108)<br>
   *Zewei He et al. · 2023 · IEEE TIP · 819 Consensus citations · DOI 10.1109/tip.2024.3354108 · [Consensus record](https://consensus.app/papers/deanet-single-image-dehazing-based-on-detailenhanced-he-lu/7fb09e490d2d5114add9a5c377318e60/?utm_source=chatgpt)*

20. **§2.13 · PDF 60** · [EMCAD: Efficient Multi-Scale Convolutional Attention Decoding for Medical Image Segmentation](https://doi.org/10.1109/cvpr52733.2024.01118)<br>
   *M. Rahman et al. · 2024 · CVPR · 347 Consensus citations · DOI 10.1109/cvpr52733.2024.01118 · [Consensus record](https://consensus.app/papers/emcad-efficient-multiscale-convolutional-attention-rahman-munir/46ed3b1f53345f378940554acc9016e6/?utm_source=chatgpt)*

21. **§2.14 · PDF 62** · [Bilateral Event Mining and Complementary for Event Stream Super-Resolution](https://doi.org/10.1109/cvpr52733.2024.00012)<br>
   *Zhilin Huang et al. · 2024 · CVPR · 15 Consensus citations · DOI 10.1109/cvpr52733.2024.00012 · [Consensus record](https://consensus.app/papers/bilateral-event-mining-and-complementary-for-event-stream-huang-liang/c656a31a35575bdba6eee5775b6f0813/?utm_source=chatgpt)*

22. **§2.15 · PDF 64** · [Restoring Images in Adverse Weather Conditions via Histogram Transformer](https://doi.org/10.48550/arxiv.2407.10172)<br>
   *Shangquan Sun et al. · 2024 · venue pending · 167 Consensus citations · DOI 10.48550/arxiv.2407.10172 · [Consensus record](https://consensus.app/papers/restoring-images-in-adverse-weather-conditions-via-sun-ren/428d322f7a895a7385bcccc601480663/?utm_source=chatgpt)*

23. **§2.16 · PDF 67** · [MSA2Net: Multi-scale Adaptive Attention-guided Network for Medical Image Segmentation](https://doi.org/10.48550/arxiv.2407.21640)<br>
   *Sina Ghorbani Kolahi et al. · 2024 · arXiv · 10 Consensus citations · DOI 10.48550/arxiv.2407.21640 · [Consensus record](https://consensus.app/papers/msa2net-multiscale-adaptive-attentionguided-network-for-kolahi-chaharsooghi/784a3143663c5bec9d8e9cb8d33c017d/?utm_source=chatgpt)*

24. **§2.17 · PDF 70** · [RMT: Retentive Networks Meet Vision Transformers](https://doi.org/10.1109/cvpr52733.2024.00539)<br>
   *Qihang Fan et al. · 2023 · CVPR · 251 Consensus citations · DOI 10.1109/cvpr52733.2024.00539 · [Consensus record](https://consensus.app/papers/rmt-retentive-networks-meet-vision-transformers-fan-huang/193cef8c86065628a5616166f1a193aa/?utm_source=chatgpt)*

### Chapter 3: Time Series / NLP

25. **§3.1 · PDF 73** · **Pyraformer: Low-Complexity Pyramidal Attention for Long-Range Time Series Modeling and Forecasting**<br>
   *Shizhan Liu et al. · 2022 · venue pending · 1,074 Consensus citations · DOI pending · [Consensus record](https://consensus.app/papers/pyraformer-lowcomplexity-pyramidal-attention-for-liu-yu/553be316b2705461b27ade2451721efa/?utm_source=chatgpt)*

26. **§3.2 · PDF 75** · [AirFormer: Predicting Nationwide Air Quality in China with Transformers](https://doi.org/10.48550/arxiv.2211.15979)<br>
   *Yuxuan Liang et al. · 2022 · venue pending · 244 Consensus citations · DOI 10.48550/arxiv.2211.15979 · [Consensus record](https://consensus.app/papers/airformer-predicting-nationwide-air-quality-in-china-with-liang-xia/95998dae909354ae941afd5ad2e5cb8f/?utm_source=chatgpt)*

27. **§3.3 · PDF 77** · [Learning Dynamics and Heterogeneity of Spatial-Temporal Graph Data for Traffic Forecasting](https://doi.org/10.1109/tkde.2021.3056502)<br>
   *Shengna Guo et al. · 2021 · IEEE TKDE · 733 Consensus citations · DOI 10.1109/tkde.2021.3056502 · [Consensus record](https://consensus.app/papers/learning-dynamics-and-heterogeneity-of-spatialtemporal-guo-lin/dc0fc410817f582b8eab02afcba3c64c/?utm_source=chatgpt)*

28. **§3.4 · PDF 79** · **DSTAGNN: Dynamic Spatial-Temporal Aware Graph Neural Network for Traffic Flow Forecasting**<br>
   *Shiyong Lan et al. · 2022 · venue pending · 480 Consensus citations · DOI pending · [Consensus record](https://consensus.app/papers/dstagnn-dynamic-spatialtemporal-aware-graph-neural-lan-ma/8bab813ef01e59ebbc8cef5a7dda1120/?utm_source=chatgpt)*

29. **§3.5 · PDF 81** · [Connecting the Dots: Multivariate Time Series Forecasting with Graph Neural Networks](https://doi.org/10.1145/3394486.3403118)<br>
   *Zonghan Wu et al. · 2020 · Proceedings of the 26th ACM SIGKDD International Conference on Knowledge Discovery & Data Mining · 2,241 Consensus citations · DOI 10.1145/3394486.3403118 · [Consensus record](https://consensus.app/papers/connecting-the-dots-multivariate-time-series-forecasting-wu-pan/8beb25ca8f315cfaa6512bbdcb26f0ca/?utm_source=chatgpt)*

30. **§3.6 · PDF 83** · [UnetTSF: A Better Performance Linear Complexity Time Series Prediction Model](https://doi.org/10.48550/arxiv.2401.03001)<br>
   *Chu Li et al. · 2024 · arXiv · 15 Consensus citations · DOI 10.48550/arxiv.2401.03001 · [Consensus record](https://consensus.app/papers/unettsf-a-better-performance-linear-complexity-time-li-xiao/ff0d58ab677151d69147666d12935fc9/?utm_source=chatgpt)*

31. **§3.7 · PDF 85** · [DeformTime: Capturing Variable Dependencies with Deformable Attention for Time Series Forecasting](https://doi.org/10.48550/arxiv.2406.07438)<br>
   *Yuxuan Shu et al. · 2024 · Trans. Mach. Learn. Res. · 8 Consensus citations · DOI 10.48550/arxiv.2406.07438 · [Consensus record](https://consensus.app/papers/deformtime-capturing-variable-dependencies-with-shu-lampos/e9f283ae2ea6549ab777e201ede8f1b9/?utm_source=chatgpt)*

32. **§3.8 · PDF 88** · [SOFTS: Efficient Multivariate Time Series Forecasting with Series-Core Fusion](https://doi.org/10.48550/arxiv.2404.14197)<br>
   *Lu Han et al. · 2024 · arXiv · 185 Consensus citations · DOI 10.48550/arxiv.2404.14197 · [Consensus record](https://consensus.app/papers/softs-efficient-multivariate-time-series-forecasting-han-chen/d4fd7bd3ea2f53218552001962a26743/?utm_source=chatgpt)*

33. **§3.9 · PDF 90** · [MSDR: Multi-Step Dependency Relation Networks for Spatial Temporal Forecasting](https://doi.org/10.1145/3534678.3539397)<br>
   *Dachuan Liu et al. · 2022 · Proceedings of the 28th ACM SIGKDD Conference on Knowledge Discovery and Data Mining · 143 Consensus citations · DOI 10.1145/3534678.3539397 · [Consensus record](https://consensus.app/papers/msdr-multistep-dependency-relation-networks-for-spatial-liu-wang/6f0e5ebcd49f591285ff358daa37f0fe/?utm_source=chatgpt)*

34. **§3.10 · PDF 92** · [TimesNet: Temporal 2D-Variation Modeling for General Time Series Analysis](https://doi.org/10.48550/arxiv.2210.02186)<br>
   *Haixu Wu et al. · 2022 · arXiv · 2,485 Consensus citations · DOI 10.48550/arxiv.2210.02186 · [Consensus record](https://consensus.app/papers/timesnet-temporal-2dvariation-modeling-for-general-time-wu-hu/6112a221a9435845bd5d9f4210476d8c/?utm_source=chatgpt)*

35. **§3.11 · PDF 94** · **WITRAN: Water-wave Information Transmission and Recurrent Acceleration Network for Long-range Time Series Forecasting**<br>
   *Yuxin Jia et al. · 2023 · venue pending · 62 Consensus citations · DOI pending · [Consensus record](https://consensus.app/papers/witran-waterwave-information-transmission-and-recurrent-jia-lin/3336a50b437b573289e0a20ff10426c5/?utm_source=chatgpt)*

36. **§3.12 · PDF 97** · **ModernTCN: A Modern Pure Convolution Structure for General Time Series Analysis**<br>
   *Donghao Luo et al. · 2024 · venue pending · 493 Consensus citations · DOI pending · [Consensus record](https://consensus.app/papers/moderntcn-a-modern-pure-convolution-structure-for-general-luo-wang/55d4bf17fe205d938b6293ad4162bffa/?utm_source=chatgpt)*

### Chapter 4: Linear Attention

37. **§4.1 · PDF 100** · [SwiftFormer: Efficient Additive Attention for Transformer-based Real-time Mobile Vision Applications](https://doi.org/10.1109/iccv51070.2023.01598)<br>
   *Abdelrahman M. Shaker et al. · 2023 · ICCV · 258 Consensus citations · DOI 10.1109/iccv51070.2023.01598 · [Consensus record](https://consensus.app/papers/swiftformer-efficient-additive-attention-for-shaker-maaz/46ac1cd916b8520ba21b11147e0bd61f/?utm_source=chatgpt)*

38. **§4.2 · PDF 101** · [EfficientViT: Multi-Scale Linear Attention for High-Resolution Dense Prediction](https://doi.org/10.48550/arxiv.2205.14756)<br>
   *Han Cai et al. · 2022 · venue pending · 114 Consensus citations · DOI 10.48550/arxiv.2205.14756 · [Consensus record](https://consensus.app/papers/efficientvit-multiscale-linear-attention-for-cai-li/805df9cd700455809aeb53a8c9334a48/?utm_source=chatgpt)*

39. **§4.3 · PDF 104** · [Agent Attention: On the Integration of Softmax and Linear Attention](https://doi.org/10.48550/arxiv.2312.08874)<br>
   *Dongchen Han et al. · 2023 · arXiv · 284 Consensus citations · DOI 10.48550/arxiv.2312.08874 · [Consensus record](https://consensus.app/papers/agent-attention-on-the-integration-of-softmax-and-linear-han-ye/2e832d7400105288a27f1c171e1899d4/?utm_source=chatgpt)*

40. **§4.4 · PDF 107** · [Demystify Mamba in Vision: A Linear Attention Perspective](https://doi.org/10.48550/arxiv.2405.16605)<br>
   *Dongchen Han et al. · 2024 · arXiv · 269 Consensus citations · DOI 10.48550/arxiv.2405.16605 · [Consensus record](https://consensus.app/papers/demystify-mamba-in-vision-a-linear-attention-perspective-han-wang/fe9d03421502512394bec7b9605b3903/?utm_source=chatgpt)*

### Chapter 5: The Mamba Family

41. **§5.1 · PDF 110** · [Mamba: Linear-Time Sequence Modeling with Selective State Spaces](https://doi.org/10.48550/arxiv.2312.00752)<br>
   *Albert Gu et al. · 2023 · arXiv · 8,593 Consensus citations · DOI 10.48550/arxiv.2312.00752 · [Consensus record](https://consensus.app/papers/mamba-lineartime-sequence-modeling-with-selective-state-gu-dao/05dd434bcc4b5cbf9b326abcc58d7aec/?utm_source=chatgpt)*

42. **§5.2 · PDF 113** · [PointMamba: A Simple State Space Model for Point Cloud Analysis](https://doi.org/10.48550/arxiv.2402.10739)<br>
   *Dingkang Liang et al. · 2024 · arXiv · 347 Consensus citations · DOI 10.48550/arxiv.2402.10739 · [Consensus record](https://consensus.app/papers/pointmamba-a-simple-state-space-model-for-point-cloud-liang-zhou/33459959da2557ffb5fdebcd8d2b56c5/?utm_source=chatgpt)*

43. **§5.3 · PDF 114** · [VMRNN: Integrating Vision Mamba and LSTM for Efficient and Accurate Spatiotemporal Forecasting](https://doi.org/10.1109/cvprw63382.2024.00575)<br>
   *Yujin Tang et al. · 2024 · CVPR · 80 Consensus citations · DOI 10.1109/cvprw63382.2024.00575 · [Consensus record](https://consensus.app/papers/vmrnn-integrating-vision-mamba-and-lstm-for-efficient-and-tang-dong/0595017bcd4f5ddb861aaebe87e376ef/?utm_source=chatgpt)*

44. **§5.4 · PDF 117** · [FusionMamba: dynamic feature enhancement for multimodal image fusion with Mamba](https://doi.org/10.1007/s44267-024-00072-9)<br>
   *Xinyu Xie et al. · 2024 · Visual Intelligence · 258 Consensus citations · DOI 10.1007/s44267-024-00072-9 · [Consensus record](https://consensus.app/papers/fusionmamba-dynamic-feature-enhancement-for-multimodal-xie-cui/5afcaa08d19357d0bcdb9b6b1e505559/?utm_source=chatgpt)*

45. **§5.5 · PDF 119** · [Mamba in Speech: Towards an Alternative to Self-Attention](https://doi.org/10.1109/taslpro.2025.3566210)<br>
   *Xiangyu Zhang et al. · 2024 · IEEE Transactions on Audio, Speech and Language Processing · 130 Consensus citations · DOI 10.1109/taslpro.2025.3566210 · [Consensus record](https://consensus.app/papers/mamba-in-speech-towards-an-alternative-to-selfattention-zhang-zhang/df315209608f56ba843b19b98388949f/?utm_source=chatgpt)*

46. **§5.6, 6.7 · PDF 121, 136** · [CM-UNet: Hybrid CNN-Mamba UNet for Remote Sensing Image Semantic Segmentation](https://doi.org/10.48550/arxiv.2405.10530)<br>
   *Mushui Liu et al. · 2024 · arXiv · 136 Consensus citations · DOI 10.48550/arxiv.2405.10530 · [Consensus record](https://consensus.app/papers/cmunet-hybrid-cnnmamba-unet-for-remote-sensing-image-liu-dan/07bcb5de7ae45f4e84c76084755eeec2/?utm_source=chatgpt)*

47. **§5.7 · PDF 123** · [WaterMamba: Visual State Space Model for Underwater Image Enhancement](https://doi.org/10.48550/arxiv.2405.08419)<br>
   *Meisheng Guan et al. · 2024 · arXiv · 15 Consensus citations · DOI 10.48550/arxiv.2405.08419 · [Consensus record](https://consensus.app/papers/watermamba-visual-state-space-model-for-underwater-image-guan-xu/78cd7d86053252de837c4ff8effe0332/?utm_source=chatgpt)*

48. **§5.8 · PDF 125** · [Shuffle Mamba: State Space Models With Random Shuffle for Multi-Modal Image Fusion](https://doi.org/10.1109/tcsvt.2026.3668923)<br>
   *Ke Cao et al. · 2024 · IEEE Transactions on Circuits and Systems for Video Technology · 12 Consensus citations · DOI 10.1109/tcsvt.2026.3668923 · [Consensus record](https://consensus.app/papers/shuffle-mamba-state-space-models-with-random-shuffle-for-cao-he/321f37eb9bc15893b933a653f3dc06e5/?utm_source=chatgpt)*

49. **§5.9 · PDF 126** · [MedMamba: Vision Mamba for Medical Image Classification](https://doi.org/10.48550/arxiv.2403.03849)<br>
   *Yubiao Yue et al. · 2024 · arXiv · 246 Consensus citations · DOI 10.48550/arxiv.2403.03849 · [Consensus record](https://consensus.app/papers/medmamba-vision-mamba-for-medical-image-classification-yue-li/6aa70fadd6f45902a1a10f0db8e785e4/?utm_source=chatgpt)*

50. **§5.10 · PDF 128** · [HTD-Mamba: Efficient Hyperspectral Target Detection With Pyramid State Space Model](https://doi.org/10.1109/tgrs.2025.3547019)<br>
   *Dunbin Shen et al. · 2024 · IEEE Transactions on Geoscience and Remote Sensing · 13 Consensus citations · DOI 10.1109/tgrs.2025.3547019 · [Consensus record](https://consensus.app/papers/htdmamba-efficient-hyperspectral-target-detection-with-shen-zhu/b75bb2f200af54fa98835fac87857273/?utm_source=chatgpt)*

### Chapter 6: Feature Fusion and Common Modules

51. **§6.2, 6.4 · PDF 131, 133** · [SHISRCNet: Super-resolution And Classification Network For Low-resolution Breast Cancer Histopathology Image](https://doi.org/10.48550/arxiv.2306.14119)<br>
   *Luyuan Xie et al. · 2023 · venue pending · 42 Consensus citations · DOI 10.48550/arxiv.2306.14119 · [Consensus record](https://consensus.app/papers/shisrcnet-superresolution-and-classification-network-xie-li/f6c4ff3dc4245acbaf4f56eec76db809/?utm_source=chatgpt)*

52. **§6.5 · PDF 134** · [Spatially-Adaptive Feature Modulation for Efficient Image Super-Resolution](https://doi.org/10.1109/iccv51070.2023.01213)<br>
   *Long Sun et al. · 2023 · ICCV · 248 Consensus citations · DOI 10.1109/iccv51070.2023.01213 · [Consensus record](https://consensus.app/papers/spatiallyadaptive-feature-modulation-for-efficient-sun-dong/188114aff97e5aceaa09f529ffe18d62/?utm_source=chatgpt)*

53. **§6.6 · PDF 135** · [TransXNet: Learning Both Global and Local Dynamics With a Dual Dynamic Token Mixer for Visual Recognition](https://doi.org/10.1109/tnnls.2025.3550979)<br>
   *Meng Lou et al. · 2023 · IEEE TNNLS · 136 Consensus citations · DOI 10.1109/tnnls.2025.3550979 · [Consensus record](https://consensus.app/papers/transxnet-learning-both-global-and-local-dynamics-with-a-lou-zhang/1e34bd5bb3dc5b44a6162190bb900c5e/?utm_source=chatgpt)*

54. **§6.8 · PDF 138** · [STNet: Spatial and Temporal feature fusion network for change detection in remote sensing images](https://doi.org/10.1109/icme55011.2023.00375)<br>
   *Xiaowen Ma et al. · 2023 · ICME · 38 Consensus citations · DOI 10.1109/icme55011.2023.00375 · [Consensus record](https://consensus.app/papers/stnet-spatial-and-temporal-feature-fusion-network-for-ma-yang/22955aae60215668a83cb5b9f6088756/?utm_source=chatgpt)*

55. **§6.9 · PDF 140** · [Multivariate Time-Series Anomaly Detection based on Enhancing Graph Attention Networks with Topological Analysis](https://doi.org/10.1145/3627673.3679614)<br>
   *Zhe Liu et al. · 2024 · CIKM · 57 Consensus citations · DOI 10.1145/3627673.3679614 · [Consensus record](https://consensus.app/papers/multivariate-timeseries-anomaly-detection-based-on-liu-huang/1d5ce42e3ca85ee2a74350d73e6ab9cb/?utm_source=chatgpt)*

56. **§6.10 · PDF 141** · [ViT-CoMer: Vision Transformer with Convolutional Multi-scale Feature Interaction for Dense Predictions](https://doi.org/10.1109/cvpr52733.2024.00525)<br>
   *Chunlong Xia et al. · 2024 · CVPR · 169 Consensus citations · DOI 10.1109/cvpr52733.2024.00525 · [Consensus record](https://consensus.app/papers/vitcomer-vision-transformer-with-convolutional-xia-wang/5d1377d16b12512d895a92f4ff2ca6f8/?utm_source=chatgpt)*

\* Citation counts are a dated Consensus snapshot retrieved on 2026-08-25 and will change over time.

## Contributing and license

Before adding a public note, read the [contribution guide](CONTRIBUTING.md) and [copyright and source boundaries](docs/copyright-and-sources.md). After editing chapters in `readme/` or `readme-en/`, run:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/build-readme.ps1
```

Unless otherwise stated, original prose in this repository is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Original code added in the future will use the MIT License. Papers, third-party code, images, trademarks, and other third-party materials are not covered by these licenses.
