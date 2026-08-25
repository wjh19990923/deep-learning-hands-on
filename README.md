<!-- GENERATED FILE: edit readme/*.md, then run scripts/build-readme.ps1 -->
# Deep Learning Hands-On

这是我学习科研水神大队长所著《大队长手把手带你发论文》V2 工房版时持续整理的个人学习笔记。主线围绕书中涉及的深度学习论文与模块，同时回到原始论文、论文项目页和官方代码继续核对、比较、复现和反思。

> [!IMPORTANT]
> 本仓库不是原作者的官方仓库，也未获得原作者背书。仓库不包含该书原文、截图、配图或配套代码，不能替代原书；相关作品的权利归原作者及相应权利人所有。

README 是本仓库的长篇入口，但它不是一个手工维护的巨型文件：内容来自 `readme/` 下按顺序编号的章节，经构建脚本合并生成。

## 阅读导航

- [项目原则](#项目原则)
- [仓库结构](#仓库结构)
- [学习路线](#学习路线)
- [全书显式文献地图](#全书显式文献地图)
- [参与和许可](#参与和许可)

## 项目原则

- 明确说明这些内容是对《大队长手把手带你发论文》V2 工房版的个人学习记录。
- 从原始论文出发，不把付费资料改写成公开替代品。
- 明确区分论文结论、他人观点与个人判断。
- 不收录原书文字、截图、配图、配套代码、论文 PDF、数据集或模型权重。
- 图示尽量自行绘制；第三方代码和素材必须先核对许可证。
- 笔记不仅回答“怎么做”，也记录证据、局限、失败和开放问题。

## 仓库结构

- `readme/`：README 的章节源文件，按文件名排序。
- `scripts/build-readme.ps1`：把章节源文件合并为根目录 `README.md`。
- `bibliography/`：文献目录、Consensus 核验快照及可复用的结构化数据。
- `papers/`：按论文组织的原创精读笔记。
- `topics/`：跨论文的主题综述与比较。
- `experiments/`：复现实验、环境和结果。
- `diagrams/`：自行绘制且可公开的图示。
- `docs/plan/`：分阶段实施计划和验收记录。

## 学习路线

1. [001 - 仓库基础与版权边界](docs/plan/001-repository-foundation.md)
2. [002 - 首批论文索引与笔记模板](docs/plan/002-paper-index-and-template.md)
3. [003 - 首批原创笔记与主题对比](docs/plan/003-first-notes-and-synthesis.md)
4. [004 - 模块化 README 与全书文献目录](docs/plan/004-modular-readme-and-literature-catalog.md)

当前已有：

- [SENet 精读笔记](papers/senet.md)
- [SKNet 精读笔记](papers/sknet.md)
- [CBAM 精读笔记](papers/cbam.md)
- [重标定、路由与空间选择：横向比较](topics/recalibration-routing-and-spatial-selection.md)

## 全书显式文献地图

本目录覆盖 PDF 正文中通过“标题：”字段明确给出的文献来源：共提取 58 次，合并重复来源后得到 **56 篇唯一文献**。其中 SHISRCNet 同时支撑第 6.2 和 6.4 节，CM-UNet 同时出现在第 5.6 和 6.7 节。第 6.1 和 6.3 节没有给出可唯一识别的论文标题，因此不强行补配文献。

标题先从原书文本层提取，再于 **2026-08-25** 使用 Consensus 逐篇搜索并抓取完整记录。引用次数是当天的动态快照；年份是 Consensus 返回的年份，可能对应预印本首次公开时间，而不是最终出版年份。Consensus 未返回 DOI 时保留为空，不根据印象猜测。更适合筛选和复用的版本见 [文献目录说明](bibliography/index.md) 与 [CSV 数据](bibliography/consensus-catalog.csv)。

### 第一章：通道注意力

| # | 书中章节 | PDF 页 | 文献 | 作者 | Consensus 年份 | 发表载体 | 引用数* | DOI | 本仓库笔记 |
|---:|---|---:|---|---|---:|---|---:|---|---|
| 1 | 1.1 | 7 | [Squeeze-and-Excitation Networks](https://consensus.app/papers/squeezeandexcitation-networks-hu-shen/b1b4e246c98c52178bf96b02f5bd9097/?utm_source=chatgpt) | Jie Hu, Li Shen, Samuel Albanie, Gang Sun, E. Wu | 2017 | 2018 IEEE/CVF Conference on Computer Vision and Pattern Recognition | 35868 | [10.1109/cvpr.2018.00745](https://doi.org/10.1109/cvpr.2018.00745) | [SENet](papers/senet.md) |
| 2 | 1.2 | 10 | [Selective Kernel Networks](https://consensus.app/papers/selective-kernel-networks-li-wang/5c060df95a2d5fc5b9f0fbeafd030cb5/?utm_source=chatgpt) | Xiang Li, Wenhai Wang, Xiaolin Hu, Jian Yang | 2019 | 2019 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) | 2758 | [10.1109/cvpr.2019.00060](https://doi.org/10.1109/cvpr.2019.00060) | [SKNet](papers/sknet.md) |
| 3 | 1.3 | 11 | [CBAM: Convolutional Block Attention Module](https://consensus.app/papers/cbam-convolutional-block-attention-module-woo-park/d49f16046c315f068b326ef523e405bb/?utm_source=chatgpt) | Sanghyun Woo, Jongchan Park, Joon-Young Lee, In-So Kweon | 2018 | ArXiv | 25190 | [10.1007/978-3-030-01234-2_1](https://doi.org/10.1007/978-3-030-01234-2_1) | [CBAM](papers/cbam.md) |
| 4 | 1.4 | 15 | [Rotate to Attend: Convolutional Triplet Attention Module](https://consensus.app/papers/rotate-to-attend-convolutional-triplet-attention-module-misra-nalamada/d1f20cfd87b152f682e248c94fd092b6/?utm_source=chatgpt) | Diganta Misra, Trikay Nalamada, Ajay Uppili Arasanipalai, Qibin Hou | 2020 | 2021 IEEE Winter Conference on Applications of Computer Vision (WACV) | 1008 | [10.1109/wacv48630.2021.00318](https://doi.org/10.1109/wacv48630.2021.00318) | — |
| 5 | 1.5 | 18 | [Coordinate Attention for Efficient Mobile Network Design](https://consensus.app/papers/coordinate-attention-for-efficient-mobile-network-design-hou-zhou/9c5caa8d3f945d6c925af731cfd156e0/?utm_source=chatgpt) | Qibin Hou, Daquan Zhou, Jiashi Feng | 2021 | 2021 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) | 5182 | [10.1109/cvpr46437.2021.01350](https://doi.org/10.1109/cvpr46437.2021.01350) | — |
| 6 | 1.6 | 20 | [ECA-Net: Efficient Channel Attention for Deep Convolutional Neural Networks](https://consensus.app/papers/ecanet-efficient-channel-attention-for-deep-wang-wu/4e505e5a5cc05f208102510dcbf720fb/?utm_source=chatgpt) | Qilong Wang, Banggu Wu, Peng Fei Zhu, P. Li, W. Zuo, Q. Hu | 2019 | 2020 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) | 6398 | [10.1109/cvpr42600.2020.01155](https://doi.org/10.1109/cvpr42600.2020.01155) | — |
| 7 | 1.7 | 22 | [Dual Attention Network for Scene Segmentation](https://consensus.app/papers/dual-attention-network-for-scene-segmentation-fu-liu/97c6030a6ab85c0ca71810c116752a87/?utm_source=chatgpt) | J. Fu, J. Liu, Haijie Tian, Zhiwei Fang, Hanqing Lu | 2018 | 2019 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) | 6177 | [10.1109/cvpr.2019.00326](https://doi.org/10.1109/cvpr.2019.00326) | — |

### 第二章：空间注意力

| # | 书中章节 | PDF 页 | 文献 | 作者 | Consensus 年份 | 发表载体 | 引用数* | DOI | 本仓库笔记 |
|---:|---|---:|---|---|---:|---|---:|---|---|
| 8 | 2.1 | 26 | [Attention is All you Need](https://consensus.app/papers/attention-is-all-you-need-vaswani-shazeer/948b6cae9eab51d59363e00237be52cd/?utm_source=chatgpt) | Ashish Vaswani, Noam Shazeer, Niki Parmar, Jakob Uszkoreit, Llion Jones, Aidan N. Gomez, Lukasz Kaiser, I. Polosukhin | 2017 | — | 189112 | — | — |
| 9 | 2.2 | 30 | [Contextual Transformer Networks for Visual Recognition](https://consensus.app/papers/contextual-transformer-networks-for-visual-recognition-li-pan/919b12cedab85cd19feb4f1e9fc5d34a/?utm_source=chatgpt) | Yehao Li, Yingwei Pan, Tao Mei | 2021 | IEEE Transactions on Pattern Analysis and Machine Intelligence | 679 | [10.1109/tpami.2022.3164083](https://doi.org/10.1109/tpami.2022.3164083) | — |
| 10 | 2.3 | 32 | [Efficient Multi-Scale Attention Module with Cross-Spatial Learning](https://consensus.app/papers/efficient-multiscale-attention-module-with-crossspatial-ouyang-he/eac8a489b9f25b5b9687c20f935a35f9/?utm_source=chatgpt) | Daliang Ouyang, Su He, Jian Zhan, Huaiyong Guo, Zhijie Huang, M.L. Luo, Guo-Liang Zhang | 2023 | ICASSP 2023 - 2023 IEEE International Conference on Acoustics, Speech and Signal Processing (ICASSP) | 1571 | [10.1109/icassp49357.2023.10096516](https://doi.org/10.1109/icassp49357.2023.10096516) | — |
| 11 | 2.4 | 35 | [SeaFormer: Squeeze-enhanced Axial Transformer for Mobile Semantic Segmentation](https://consensus.app/papers/seaformer-squeezeenhanced-axial-transformer-for-mobile-wan-huang/b59db9ad088a52bc859dd87f00fd13c6/?utm_source=chatgpt) | Qiang Wan, Zilong Huang, Jiachen Lu, Gang Yu, Li Zhang | 2023 | ArXiv | 196 | [10.48550/arxiv.2301.13156](https://doi.org/10.48550/arxiv.2301.13156) | — |
| 12 | 2.5 | 38 | [Large Selective Kernel Network for Remote Sensing Object Detection](https://consensus.app/papers/large-selective-kernel-network-for-remote-sensing-object-li-hou/60260a62b38e5703ae4aff9d0befae44/?utm_source=chatgpt) | Yuxuan Li, Qibin Hou, Zhaohui Zheng, Mingmei Cheng, Jian Yang, Xiang Li | 2023 | 2023 IEEE/CVF International Conference on Computer Vision (ICCV) | 620 | [10.1109/iccv51070.2023.01540](https://doi.org/10.1109/iccv51070.2023.01540) | — |
| 13 | 2.6 | 41 | [DilateFormer: Multi-Scale Dilated Transformer for Visual Recognition](https://consensus.app/papers/dilateformer-multiscale-dilated-transformer-for-visual-jiao-tang/a038cf3dd26f5904945fd8c8fe9349fc/?utm_source=chatgpt) | Jiayu Jiao, Yuyao Tang, Kun-Li Channing Lin, Yipeng Gao, Jin Ma, Yaowei Wang, Wei-Shi Zheng | 2023 | IEEE Transactions on Multimedia | 337 | [10.1109/tmm.2023.3243616](https://doi.org/10.1109/tmm.2023.3243616) | — |
| 14 | 2.7 | 44 | [Fast Vision Transformers with HiLo Attention](https://consensus.app/papers/fast-vision-transformers-with-hilo-attention-pan-cai/f6471c0d2397598d8b5a04dcbf7d7299/?utm_source=chatgpt) | Zizheng Pan, Jianfei Cai, Bohan Zhuang | 2022 | ArXiv | 306 | [10.48550/arxiv.2205.13213](https://doi.org/10.48550/arxiv.2205.13213) | — |
| 15 | 2.8 | 47 | [P2T: Pyramid Pooling Transformer for Scene Understanding](https://consensus.app/papers/p2t-pyramid-pooling-transformer-for-scene-understanding-wu-liu/ecb84bd464a7595485dcfc8eb6f0eace/?utm_source=chatgpt) | Yu-Huan Wu, Yun Liu, Mingg-Ming Cheng | 2021 | IEEE Transactions on Pattern Analysis and Machine Intelligence | 315 | [10.1109/tpami.2022.3202765](https://doi.org/10.1109/tpami.2022.3202765) | — |
| 16 | 2.9 | 50 | [Focal Modulation Networks](https://consensus.app/papers/focal-modulation-networks-yang-gao/9d1195d28c0f5f7d96d9138bd7eb12ba/?utm_source=chatgpt) | Jianwei Yang, Jianfeng Gao | 2022 | ArXiv | 475 | [10.48550/arxiv.2203.11926](https://doi.org/10.48550/arxiv.2203.11926) | — |
| 17 | 2.10 | 52 | [MCANet: Medical Image Segmentation with Multi-scale Cross-axis Attention](https://consensus.app/papers/mcanet-medical-image-segmentation-with-multiscale-shao-zeng/de0b3fae5b59572bacdd24fd069f029f/?utm_source=chatgpt) | Hao Shao, Quansheng Zeng, Qibin Hou, Jufeng Yang | 2023 | Machine Intelligence Research | 67 | [10.1007/s11633-025-1552-6](https://doi.org/10.1007/s11633-025-1552-6) | — |
| 18 | 2.11 | 56 | [Poly Kernel Inception Network for Remote Sensing Detection](https://consensus.app/papers/poly-kernel-inception-network-for-remote-sensing-cai-lai/394bc6a347645625ae65a2bdb7b7561d/?utm_source=chatgpt) | Xinhao Cai, Qiuxia Lai, Yuwei Wang, Wenguan Wang, Zeren Sun, Yazhou Yao | 2024 | 2024 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) | 491 | [10.1109/cvpr52733.2024.02617](https://doi.org/10.1109/cvpr52733.2024.02617) | — |
| 19 | 2.12 | 58 | [DEA-Net: Single Image Dehazing Based on Detail-Enhanced Convolution and Content-Guided Attention](https://consensus.app/papers/deanet-single-image-dehazing-based-on-detailenhanced-he-lu/7fb09e490d2d5114add9a5c377318e60/?utm_source=chatgpt) | Zewei He, Zhe-ming Lu | 2023 | IEEE Transactions on Image Processing | 819 | [10.1109/tip.2024.3354108](https://doi.org/10.1109/tip.2024.3354108) | — |
| 20 | 2.13 | 60 | [EMCAD: Efficient Multi-Scale Convolutional Attention Decoding for Medical Image Segmentation](https://consensus.app/papers/emcad-efficient-multiscale-convolutional-attention-rahman-munir/46ed3b1f53345f378940554acc9016e6/?utm_source=chatgpt) | M. Rahman, Mustafa Munir, R. Marculescu | 2024 | 2024 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) | 347 | [10.1109/cvpr52733.2024.01118](https://doi.org/10.1109/cvpr52733.2024.01118) | — |
| 21 | 2.14 | 62 | [Bilateral Event Mining and Complementary for Event Stream Super-Resolution](https://consensus.app/papers/bilateral-event-mining-and-complementary-for-event-stream-huang-liang/c656a31a35575bdba6eee5775b6f0813/?utm_source=chatgpt) | Zhilin Huang, Quanmin Liang, Yijie Yu, C. Qin, Xiawu Zheng, Kai Huang, Zikun Zhou, Wenming Yang | 2024 | 2024 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) | 15 | [10.1109/cvpr52733.2024.00012](https://doi.org/10.1109/cvpr52733.2024.00012) | — |
| 22 | 2.15 | 64 | [Restoring Images in Adverse Weather Conditions via Histogram Transformer](https://consensus.app/papers/restoring-images-in-adverse-weather-conditions-via-sun-ren/428d322f7a895a7385bcccc601480663/?utm_source=chatgpt) | Shangquan Sun, Wenqi Ren, Xinwei Gao, Rui Wang, Xiaochun Cao | 2024 | — | 167 | [10.48550/arxiv.2407.10172](https://doi.org/10.48550/arxiv.2407.10172) | — |
| 23 | 2.16 | 67 | [MSA2Net: Multi-scale Adaptive Attention-guided Network for Medical Image Segmentation](https://consensus.app/papers/msa2net-multiscale-adaptive-attentionguided-network-for-kolahi-chaharsooghi/784a3143663c5bec9d8e9cb8d33c017d/?utm_source=chatgpt) | Sina Ghorbani Kolahi, S. K. Chaharsooghi, Toktam Khatibi, Afshin Bozorgpour, Reza Azad, Moein Heidari, I. Hacihaliloglu, D. Merhof | 2024 | ArXiv | 10 | [10.48550/arxiv.2407.21640](https://doi.org/10.48550/arxiv.2407.21640) | — |
| 24 | 2.17 | 70 | [RMT: Retentive Networks Meet Vision Transformers](https://consensus.app/papers/rmt-retentive-networks-meet-vision-transformers-fan-huang/193cef8c86065628a5616166f1a193aa/?utm_source=chatgpt) | Qihang Fan, Huaibo Huang, Mingrui Chen, Hongmin Liu, Ran He | 2023 | 2024 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) | 251 | [10.1109/cvpr52733.2024.00539](https://doi.org/10.1109/cvpr52733.2024.00539) | — |

### 第三章：时间序列/NLP

| # | 书中章节 | PDF 页 | 文献 | 作者 | Consensus 年份 | 发表载体 | 引用数* | DOI | 本仓库笔记 |
|---:|---|---:|---|---|---:|---|---:|---|---|
| 25 | 3.1 | 73 | [Pyraformer: Low-Complexity Pyramidal Attention for Long-Range Time Series Modeling and Forecasting](https://consensus.app/papers/pyraformer-lowcomplexity-pyramidal-attention-for-liu-yu/553be316b2705461b27ade2451721efa/?utm_source=chatgpt) | Shizhan Liu, Hang Yu, Cong Liao, Jianguo Li, Weiyao Lin, Alex X. Liu, S. Dustdar | 2022 | — | 1074 | — | — |
| 26 | 3.2 | 75 | [AirFormer: Predicting Nationwide Air Quality in China with Transformers](https://consensus.app/papers/airformer-predicting-nationwide-air-quality-in-china-with-liang-xia/95998dae909354ae941afd5ad2e5cb8f/?utm_source=chatgpt) | Yuxuan Liang, Yutong Xia, Songyu Ke, Yiwei Wang, Qingsong Wen, Junbo Zhang, Yu Zheng, R. Zimmermann | 2022 | — | 244 | [10.48550/arxiv.2211.15979](https://doi.org/10.48550/arxiv.2211.15979) | — |
| 27 | 3.3 | 77 | [Learning Dynamics and Heterogeneity of Spatial-Temporal Graph Data for Traffic Forecasting](https://consensus.app/papers/learning-dynamics-and-heterogeneity-of-spatialtemporal-guo-lin/dc0fc410817f582b8eab02afcba3c64c/?utm_source=chatgpt) | Shengna Guo, Youfang Lin, Huaiyu Wan, Xiucheng Li, G. Cong | 2021 | IEEE Transactions on Knowledge and Data Engineering | 733 | [10.1109/tkde.2021.3056502](https://doi.org/10.1109/tkde.2021.3056502) | — |
| 28 | 3.4 | 79 | [DSTAGNN: Dynamic Spatial-Temporal Aware Graph Neural Network for Traffic Flow Forecasting](https://consensus.app/papers/dstagnn-dynamic-spatialtemporal-aware-graph-neural-lan-ma/8bab813ef01e59ebbc8cef5a7dda1120/?utm_source=chatgpt) | Shiyong Lan, Yitong Ma, Wei Huang, Wenwu Wang, Hongyu Yang, P. Li | 2022 | — | 480 | — | — |
| 29 | 3.5 | 81 | [Connecting the Dots: Multivariate Time Series Forecasting with Graph Neural Networks](https://consensus.app/papers/connecting-the-dots-multivariate-time-series-forecasting-wu-pan/8beb25ca8f315cfaa6512bbdcb26f0ca/?utm_source=chatgpt) | Zonghan Wu, Shirui Pan, Guodong Long, Jing Jiang, Xiaojun Chang, Chengqi Zhang | 2020 | Proceedings of the 26th ACM SIGKDD International Conference on Knowledge Discovery & Data Mining | 2241 | [10.1145/3394486.3403118](https://doi.org/10.1145/3394486.3403118) | — |
| 30 | 3.6 | 83 | [UnetTSF: A Better Performance Linear Complexity Time Series Prediction Model](https://consensus.app/papers/unettsf-a-better-performance-linear-complexity-time-li-xiao/ff0d58ab677151d69147666d12935fc9/?utm_source=chatgpt) | Chu Li, Bingjia Xiao, Q. Yuan | 2024 | ArXiv | 15 | [10.48550/arxiv.2401.03001](https://doi.org/10.48550/arxiv.2401.03001) | — |
| 31 | 3.7 | 85 | [DeformTime: Capturing Variable Dependencies with Deformable Attention for Time Series Forecasting](https://consensus.app/papers/deformtime-capturing-variable-dependencies-with-shu-lampos/e9f283ae2ea6549ab777e201ede8f1b9/?utm_source=chatgpt) | Yuxuan Shu, Vasileios Lampos | 2024 | Trans. Mach. Learn. Res. | 8 | [10.48550/arxiv.2406.07438](https://doi.org/10.48550/arxiv.2406.07438) | — |
| 32 | 3.8 | 88 | [SOFTS: Efficient Multivariate Time Series Forecasting with Series-Core Fusion](https://consensus.app/papers/softs-efficient-multivariate-time-series-forecasting-han-chen/d4fd7bd3ea2f53218552001962a26743/?utm_source=chatgpt) | Lu Han, Xu-Yang Chen, Han-Jia Ye, De-Chuan Zhan | 2024 | ArXiv | 185 | [10.48550/arxiv.2404.14197](https://doi.org/10.48550/arxiv.2404.14197) | — |
| 33 | 3.9 | 90 | [MSDR: Multi-Step Dependency Relation Networks for Spatial Temporal Forecasting](https://consensus.app/papers/msdr-multistep-dependency-relation-networks-for-spatial-liu-wang/6f0e5ebcd49f591285ff358daa37f0fe/?utm_source=chatgpt) | Dachuan Liu, Jin Wang, Shuo Shang, Peng Han | 2022 | Proceedings of the 28th ACM SIGKDD Conference on Knowledge Discovery and Data Mining | 143 | [10.1145/3534678.3539397](https://doi.org/10.1145/3534678.3539397) | — |
| 34 | 3.10 | 92 | [TimesNet: Temporal 2D-Variation Modeling for General Time Series Analysis](https://consensus.app/papers/timesnet-temporal-2dvariation-modeling-for-general-time-wu-hu/6112a221a9435845bd5d9f4210476d8c/?utm_source=chatgpt) | Haixu Wu, Teng Hu, Yong Liu, Hang Zhou, Jianmin Wang, Mingsheng Long | 2022 | ArXiv | 2485 | [10.48550/arxiv.2210.02186](https://doi.org/10.48550/arxiv.2210.02186) | — |
| 35 | 3.11 | 94 | [WITRAN: Water-wave Information Transmission and Recurrent Acceleration Network for Long-range Time Series Forecasting](https://consensus.app/papers/witran-waterwave-information-transmission-and-recurrent-jia-lin/3336a50b437b573289e0a20ff10426c5/?utm_source=chatgpt) | Yuxin Jia, Youfang Lin, Xinyan Hao, Yan Lin, S. Guo, Huaiyu Wan | 2023 | — | 62 | — | — |
| 36 | 3.12 | 97 | [ModernTCN: A Modern Pure Convolution Structure for General Time Series Analysis](https://consensus.app/papers/moderntcn-a-modern-pure-convolution-structure-for-general-luo-wang/55d4bf17fe205d938b6293ad4162bffa/?utm_source=chatgpt) | Donghao Luo, Xue Wang | 2024 | — | 493 | — | — |

### 第四章：线性注意力

| # | 书中章节 | PDF 页 | 文献 | 作者 | Consensus 年份 | 发表载体 | 引用数* | DOI | 本仓库笔记 |
|---:|---|---:|---|---|---:|---|---:|---|---|
| 37 | 4.1 | 100 | [SwiftFormer: Efficient Additive Attention for Transformer-based Real-time Mobile Vision Applications](https://consensus.app/papers/swiftformer-efficient-additive-attention-for-shaker-maaz/46ac1cd916b8520ba21b11147e0bd61f/?utm_source=chatgpt) | Abdelrahman M. Shaker, M. Maaz, H. Rasheed, Salman H. Khan, Ming Yang, F. Khan | 2023 | 2023 IEEE/CVF International Conference on Computer Vision (ICCV) | 258 | [10.1109/iccv51070.2023.01598](https://doi.org/10.1109/iccv51070.2023.01598) | — |
| 38 | 4.2 | 101 | [EfficientViT: Multi-Scale Linear Attention for High-Resolution Dense Prediction](https://consensus.app/papers/efficientvit-multiscale-linear-attention-for-cai-li/805df9cd700455809aeb53a8c9334a48/?utm_source=chatgpt) | Han Cai, Junyan Li, Muyan Hu, Chuang Gan, Song Han | 2022 | — | 114 | [10.48550/arxiv.2205.14756](https://doi.org/10.48550/arxiv.2205.14756) | — |
| 39 | 4.3 | 104 | [Agent Attention: On the Integration of Softmax and Linear Attention](https://consensus.app/papers/agent-attention-on-the-integration-of-softmax-and-linear-han-ye/2e832d7400105288a27f1c171e1899d4/?utm_source=chatgpt) | Dongchen Han, Tianzhu Ye, Yizeng Han, Zhuofan Xia, Shiji Song, Gao Huang | 2023 | ArXiv | 284 | [10.48550/arxiv.2312.08874](https://doi.org/10.48550/arxiv.2312.08874) | — |
| 40 | 4.4 | 107 | [Demystify Mamba in Vision: A Linear Attention Perspective](https://consensus.app/papers/demystify-mamba-in-vision-a-linear-attention-perspective-han-wang/fe9d03421502512394bec7b9605b3903/?utm_source=chatgpt) | Dongchen Han, Ziyi Wang, Zhuofan Xia, Yizeng Han, Yifan Pu, Chunjiang Ge, Jun Song, Shiji Song, Bo Zheng, Gao Huang | 2024 | ArXiv | 269 | [10.48550/arxiv.2405.16605](https://doi.org/10.48550/arxiv.2405.16605) | — |

### 第五章：Mamba 系列

| # | 书中章节 | PDF 页 | 文献 | 作者 | Consensus 年份 | 发表载体 | 引用数* | DOI | 本仓库笔记 |
|---:|---|---:|---|---|---:|---|---:|---|---|
| 41 | 5.1 | 110 | [Mamba: Linear-Time Sequence Modeling with Selective State Spaces](https://consensus.app/papers/mamba-lineartime-sequence-modeling-with-selective-state-gu-dao/05dd434bcc4b5cbf9b326abcc58d7aec/?utm_source=chatgpt) | Albert Gu, Tri Dao | 2023 | ArXiv | 8593 | [10.48550/arxiv.2312.00752](https://doi.org/10.48550/arxiv.2312.00752) | — |
| 42 | 5.2 | 113 | [PointMamba: A Simple State Space Model for Point Cloud Analysis](https://consensus.app/papers/pointmamba-a-simple-state-space-model-for-point-cloud-liang-zhou/33459959da2557ffb5fdebcd8d2b56c5/?utm_source=chatgpt) | Dingkang Liang, Xin Zhou, Wei Xu, Xingkui Zhu, Zhikang Zou, Xiaoqing Ye, Xiao Tan, Xiang Bai | 2024 | ArXiv | 347 | [10.48550/arxiv.2402.10739](https://doi.org/10.48550/arxiv.2402.10739) | — |
| 43 | 5.3 | 114 | [VMRNN: Integrating Vision Mamba and LSTM for Efficient and Accurate Spatiotemporal Forecasting](https://consensus.app/papers/vmrnn-integrating-vision-mamba-and-lstm-for-efficient-and-tang-dong/0595017bcd4f5ddb861aaebe87e376ef/?utm_source=chatgpt) | Yujin Tang, Peijie Dong, Zhenheng Tang, Xiaowen Chu, Junwei Liang | 2024 | 2024 IEEE/CVF Conference on Computer Vision and Pattern Recognition Workshops (CVPRW) | 80 | [10.1109/cvprw63382.2024.00575](https://doi.org/10.1109/cvprw63382.2024.00575) | — |
| 44 | 5.4 | 117 | [FusionMamba: dynamic feature enhancement for multimodal image fusion with Mamba](https://consensus.app/papers/fusionmamba-dynamic-feature-enhancement-for-multimodal-xie-cui/5afcaa08d19357d0bcdb9b6b1e505559/?utm_source=chatgpt) | Xinyu Xie, Yawen Cui, Tao Tan, Xubin Zheng, Zitong Yu | 2024 | Visual Intelligence | 258 | [10.1007/s44267-024-00072-9](https://doi.org/10.1007/s44267-024-00072-9) | — |
| 45 | 5.5 | 119 | [Mamba in Speech: Towards an Alternative to Self-Attention](https://consensus.app/papers/mamba-in-speech-towards-an-alternative-to-selfattention-zhang-zhang/df315209608f56ba843b19b98388949f/?utm_source=chatgpt) | Xiangyu Zhang, Qiquan Zhang, Hexin Liu, Tianyi Xiao, Xinyuan Qian, Beena Ahmed, E. Ambikairajah, Haizhou Li, Julien Epps | 2024 | IEEE Transactions on Audio, Speech and Language Processing | 130 | [10.1109/taslpro.2025.3566210](https://doi.org/10.1109/taslpro.2025.3566210) | — |
| 46 | 5.6、6.7 | 121、136 | [CM-UNet: Hybrid CNN-Mamba UNet for Remote Sensing Image Semantic Segmentation](https://consensus.app/papers/cmunet-hybrid-cnnmamba-unet-for-remote-sensing-image-liu-dan/07bcb5de7ae45f4e84c76084755eeec2/?utm_source=chatgpt) | Mushui Liu, Jun Dan, Ziqian Lu, Yunlong Yu, Yingming Li, Xi Li | 2024 | ArXiv | 136 | [10.48550/arxiv.2405.10530](https://doi.org/10.48550/arxiv.2405.10530) | — |
| 47 | 5.7 | 123 | [WaterMamba: Visual State Space Model for Underwater Image Enhancement](https://consensus.app/papers/watermamba-visual-state-space-model-for-underwater-image-guan-xu/78cd7d86053252de837c4ff8effe0332/?utm_source=chatgpt) | Meisheng Guan, Haiyong Xu, G. Jiang, Mei Yu, Yeyao Chen, Ting Luo, Yang Song | 2024 | ArXiv | 15 | [10.48550/arxiv.2405.08419](https://doi.org/10.48550/arxiv.2405.08419) | — |
| 48 | 5.8 | 125 | [Shuffle Mamba: State Space Models With Random Shuffle for Multi-Modal Image Fusion](https://consensus.app/papers/shuffle-mamba-state-space-models-with-random-shuffle-for-cao-he/321f37eb9bc15893b933a653f3dc06e5/?utm_source=chatgpt) | Ke Cao, Xuanhua He, Tao Hu, Chengjun Xie, Man Zhou, Jie Zhang | 2024 | IEEE Transactions on Circuits and Systems for Video Technology | 12 | [10.1109/tcsvt.2026.3668923](https://doi.org/10.1109/tcsvt.2026.3668923) | — |
| 49 | 5.9 | 126 | [MedMamba: Vision Mamba for Medical Image Classification](https://consensus.app/papers/medmamba-vision-mamba-for-medical-image-classification-yue-li/6aa70fadd6f45902a1a10f0db8e785e4/?utm_source=chatgpt) | Yubiao Yue, Zhenzhang Li | 2024 | ArXiv | 246 | [10.48550/arxiv.2403.03849](https://doi.org/10.48550/arxiv.2403.03849) | — |
| 50 | 5.10 | 128 | [HTD-Mamba: Efficient Hyperspectral Target Detection With Pyramid State Space Model](https://consensus.app/papers/htdmamba-efficient-hyperspectral-target-detection-with-shen-zhu/b75bb2f200af54fa98835fac87857273/?utm_source=chatgpt) | Dunbin Shen, Xuanbing Zhu, Jiacheng Tian, Jianjun Liu, Zhenrong Du, Hongyu Wang, Xiaorui Ma | 2024 | IEEE Transactions on Geoscience and Remote Sensing | 13 | [10.1109/tgrs.2025.3547019](https://doi.org/10.1109/tgrs.2025.3547019) | — |

### 第六章：特征融合与常用模块

| # | 书中章节 | PDF 页 | 文献 | 作者 | Consensus 年份 | 发表载体 | 引用数* | DOI | 本仓库笔记 |
|---:|---|---:|---|---|---:|---|---:|---|---|
| 51 | 6.2、6.4 | 131、133 | [SHISRCNet: Super-resolution And Classification Network For Low-resolution Breast Cancer Histopathology Image](https://consensus.app/papers/shisrcnet-superresolution-and-classification-network-xie-li/f6c4ff3dc4245acbaf4f56eec76db809/?utm_source=chatgpt) | Luyuan Xie, Cong Li, Xin Zhang, Boyan Chen, Qingni Shen, Zhonghai Wu | 2023 | — | 42 | [10.48550/arxiv.2306.14119](https://doi.org/10.48550/arxiv.2306.14119) | — |
| 52 | 6.5 | 134 | [Spatially-Adaptive Feature Modulation for Efficient Image Super-Resolution](https://consensus.app/papers/spatiallyadaptive-feature-modulation-for-efficient-sun-dong/188114aff97e5aceaa09f529ffe18d62/?utm_source=chatgpt) | Long Sun, Jiangxin Dong, Jinhui Tang, Jin-shan Pan | 2023 | 2023 IEEE/CVF International Conference on Computer Vision (ICCV) | 248 | [10.1109/iccv51070.2023.01213](https://doi.org/10.1109/iccv51070.2023.01213) | — |
| 53 | 6.6 | 135 | [TransXNet: Learning Both Global and Local Dynamics With a Dual Dynamic Token Mixer for Visual Recognition](https://consensus.app/papers/transxnet-learning-both-global-and-local-dynamics-with-a-lou-zhang/1e34bd5bb3dc5b44a6162190bb900c5e/?utm_source=chatgpt) | Meng Lou, Shu Zhang, Hong-Yu Zhou, Sibei Yang, Chuan Wu, Yizhou Yu | 2023 | IEEE Transactions on Neural Networks and Learning Systems | 136 | [10.1109/tnnls.2025.3550979](https://doi.org/10.1109/tnnls.2025.3550979) | — |
| 54 | 6.8 | 138 | [STNet: Spatial and Temporal feature fusion network for change detection in remote sensing images](https://consensus.app/papers/stnet-spatial-and-temporal-feature-fusion-network-for-ma-yang/22955aae60215668a83cb5b9f6088756/?utm_source=chatgpt) | Xiaowen Ma, Jiawei Yang, Tingfeng Hong, Mengting Ma, Zi-Shu Zhao, Tianwei Feng, Wei Zhang | 2023 | 2023 IEEE International Conference on Multimedia and Expo (ICME) | 38 | [10.1109/icme55011.2023.00375](https://doi.org/10.1109/icme55011.2023.00375) | — |
| 55 | 6.9 | 140 | [Multivariate Time-Series Anomaly Detection based on Enhancing Graph Attention Networks with Topological Analysis](https://consensus.app/papers/multivariate-timeseries-anomaly-detection-based-on-liu-huang/1d5ce42e3ca85ee2a74350d73e6ab9cb/?utm_source=chatgpt) | Zhe Liu, Xiang Huang, Jingyun Zhang, Zhifeng Hao, L. Sun, Hao Peng | 2024 | Proceedings of the 33rd ACM International Conference on Information and Knowledge Management | 57 | [10.1145/3627673.3679614](https://doi.org/10.1145/3627673.3679614) | — |
| 56 | 6.10 | 141 | [ViT-CoMer: Vision Transformer with Convolutional Multi-scale Feature Interaction for Dense Predictions](https://consensus.app/papers/vitcomer-vision-transformer-with-convolutional-xia-wang/5d1377d16b12512d895a92f4ff2ca6f8/?utm_source=chatgpt) | Chunlong Xia, Xinliang Wang, Feng Lv, Xin Hao, Yifeng Shi | 2024 | 2024 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR) | 169 | [10.1109/cvpr52733.2024.00525](https://doi.org/10.1109/cvpr52733.2024.00525) | — |

\* 引用次数来自 Consensus 在 2026-08-25 返回的快照，会随时间变化。

## 参与和许可

新增学习笔记前请阅读 [贡献指南](CONTRIBUTING.md) 和 [版权与来源边界](docs/copyright-and-sources.md)。如果修改了 `readme/` 中的章节，请运行：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/build-readme.ps1
```

除另有说明外，本仓库中的原创文字采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。未来加入的原创代码将使用 MIT License。论文、第三方代码、图片、商标和其他第三方材料不包含在上述授权中。
