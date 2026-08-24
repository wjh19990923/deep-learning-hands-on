# Metadata and reading-status conventions

## Source priority

1. Official conference or publisher record.
2. Author-posted arXiv record.
3. Official code repository linked by the paper or an author.
4. Secondary indexes only as discovery aids.

Metadata is not accepted from a secondary book alone. Conflicts are documented rather than silently merged. For example, the CVPR publication record for SENet lists three publication authors, while the later arXiv record lists additional authors; this seed index follows the published CVPR record and preserves the arXiv identifier separately.

## Reading status

- `queued`: metadata verified; full paper note not started.
- `reading`: primary paper is being read.
- `noted`: complete primary-source note exists.
- `reproducing`: an implementation is being tested.
- `reproduced`: a documented reproduction has completed.
- `blocked`: a concrete reproducibility blocker is recorded.

## Code-license review

- A repository URL alone is not a license.
- Record the license name and where it was verified before copying or adapting code.
- `pending before code reuse` means the repository may be read but no code is copied into this project.
- Preserve required copyright and attribution notices for any compatible third-party code.
