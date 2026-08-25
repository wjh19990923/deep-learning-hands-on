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

- `readme/`：中文版 README 的章节源文件，按文件名排序。
- `readme-en/`：英文版 README 的章节源文件，按文件名排序。
- `scripts/build-readme.ps1`：一次生成根目录的 `README.md` 和 `README_EN.md`。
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
5. [005 - 中英文 README 与语言切换](docs/plan/005-bilingual-readme.md)

当前已有：

- [SENet 精读笔记](papers/senet.md)
- [SKNet 精读笔记](papers/sknet.md)
- [CBAM 精读笔记](papers/cbam.md)
- [重标定、路由与空间选择：横向比较](topics/recalibration-routing-and-spatial-selection.md)
