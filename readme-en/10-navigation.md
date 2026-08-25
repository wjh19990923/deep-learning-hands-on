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
