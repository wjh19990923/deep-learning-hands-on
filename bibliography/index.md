# 文献目录

## 两种数据层级

### 全书显式文献目录

- [Markdown 阅读版](all-papers.md)
- [CSV 数据版](consensus-catalog.csv)

该目录来自《大队长手把手带你发论文》V2 工房版 PDF 文本层中明确标注的“标题”字段。共发现 58 次记录，去重后为 56 篇。标题和元数据于 2026-08-25 通过 Consensus 逐篇搜索并抓取详情；引用次数是动态快照。

这份目录适合发现、导航和安排阅读，但仍属于二级索引。准备引用、复现或撰写公开精读笔记时，应继续核对论文官网、出版社页面、作者预印本和官方代码仓库。

### 一手来源进一步核验的精选条目

| ID | Paper | Publication | Primary paper | Preprint | Official code | Status |
|---|---|---|---|---|---|---|
| `senet-2018` | [Squeeze-and-Excitation Networks](../papers/senet.md) | CVPR 2018, 7132-7141 | [CVF](https://openaccess.thecvf.com/content_cvpr_2018/html/Hu_Squeeze-and-Excitation_Networks_CVPR_2018_paper.html) | [arXiv:1709.01507](https://arxiv.org/abs/1709.01507) | [hujie-frank/SENet](https://github.com/hujie-frank/SENet) | noted |
| `sknet-2019` | [Selective Kernel Networks](../papers/sknet.md) | CVPR 2019, 510-519 | [CVF](https://openaccess.thecvf.com/content_CVPR_2019/html/Li_Selective_Kernel_Networks_CVPR_2019_paper.html) | [arXiv:1903.06586](https://arxiv.org/abs/1903.06586) | [implus/SKNet](https://github.com/implus/SKNet) | noted |
| `cbam-2018` | [CBAM: Convolutional Block Attention Module](../papers/cbam.md) | ECCV 2018, 3-19 | [CVF](https://openaccess.thecvf.com/content_ECCV_2018/html/Sanghyun_Woo_Convolutional_Block_Attention_ECCV_2018_paper.html) | [arXiv:1807.06521](https://arxiv.org/abs/1807.06521) | [Jongchan/attention-module](https://github.com/Jongchan/attention-module) | noted |
| `triplet-attention-2021` | Rotate to Attend: Convolutional Triplet Attention Module | WACV 2021, 3139-3148 | [CVF](https://openaccess.thecvf.com/content/WACV2021/html/Misra_Rotate_to_Attend_Convolutional_Triplet_Attention_Module_WACV_2021_paper.html) | [arXiv:2010.03045](https://arxiv.org/abs/2010.03045) | [LandskapeAI/triplet-attention](https://github.com/LandskapeAI/triplet-attention) | queued |
| `coordinate-attention-2021` | Coordinate Attention for Efficient Mobile Network Design | CVPR 2021, 13713-13722 | [CVF](https://openaccess.thecvf.com/content/CVPR2021/html/Hou_Coordinate_Attention_for_Efficient_Mobile_Network_Design_CVPR_2021_paper.html) | [arXiv:2103.02907](https://arxiv.org/abs/2103.02907) | [Andrew-Qibin/CoordAttention](https://github.com/Andrew-Qibin/CoordAttention) | queued |

代码链接本身不构成复用授权；复制或改写代码前仍需核查许可证。
