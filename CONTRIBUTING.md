# Contributing

## Branches
- `main` holds reviewed work only. Do not commit to it directly.
- Create one branch per task: `feature/<stage>-<short-name>`, e.g. `feature/S1-cvd-validate-gse100927`.

## Commits
- Start each message with the stage: `S1: add case/control check for GSE100927`.
- Keep commits small and focused.

## Pull requests
- Every change goes through a pull request into `main`.
- The other collaborator reviews and approves before merging.
- Merge with **Squash and merge**.
- Update `docs/progress.md` in the same pull request.
- Record methodological decisions in `docs/decisions.md`.

## Secrets
- Never commit credentials, API tokens or raw data.
