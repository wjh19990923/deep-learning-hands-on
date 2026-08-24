# Deep Learning Paper Notes

这是一个以原始论文和官方代码为主要来源的个人学习仓库，记录深度学习模块的阅读、比较、复现与反思。

## 项目原则

- 从原始论文出发，不把二手资料改写成公开替代品。
- 明确区分论文结论、他人观点与个人判断。
- 不收录购买资料的原文、截图、配图或配套代码。
- 图示尽量自行绘制；第三方代码和素材必须核对许可证。
- 笔记不仅回答“怎么做”，还记录证据、局限、失败与开放问题。

## 仓库结构

- `docs/plan/`：分阶段实施计划和验收记录。
- `bibliography/`：论文元数据、阅读状态和引用信息。
- `papers/`：按论文组织的原创笔记。
- `topics/`：跨论文的主题综述与对比。
- `experiments/`：复现实验、环境和结果。
- `diagrams/`：自行绘制且可公开的图示。

## 当前路线图

1. [001 - 仓库基础与版权边界](docs/plan/001-repository-foundation.md)
2. [002 - 首批论文索引与笔记模板](docs/plan/002-paper-index-and-template.md)
3. [003 - 首批原创笔记与主题对比](docs/plan/003-first-notes-and-synthesis.md)

三个初始计划均已完成。当前已有：

- [SENet 笔记](papers/senet.md)
- [SKNet 笔记](papers/sknet.md)
- [CBAM 笔记](papers/cbam.md)
- [重标定、路由与空间选择：横向比较](topics/recalibration-routing-and-spatial-selection.md)

## 来源说明

本仓库的选题起点受到《大队长手把手带你发论文》的启发，但公开内容以原始论文、论文项目页和官方代码仓库为依据，采用个人语言重新组织。本仓库不包含该书原文、截图、配图或配套代码，也不能替代原书。

## 许可

除另有说明外，本仓库中的原创文字采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。未来加入的原创代码将使用 MIT License。论文、第三方代码、图片、商标及其他第三方材料不包含在上述授权中。
