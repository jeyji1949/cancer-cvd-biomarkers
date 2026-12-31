# Cancer and CVD Biomarker Discovery

Multi-omics analysis of breast cancer (TCGA-BRCA) and atherosclerosis (GEO GSE100927), with shared and disease-specific biomarkers, network analysis, machine learning and a Neo4j Knowledge Graph linking results to previously reported genetic associations.

## Structure

- `cvd/`: atherosclerosis branch (owner: [Your Name])
- `cancer/`: breast cancer branch (owner: [Partner Name])
- `integration/`: cross-disease comparison, Knowledge Graph, case-gene investigation (both)
- `shared/`: shared output specification, helper functions and tests (both)
- `outputs/`: validated tables released from both branches

## Status

See [docs/progress.md](docs/progress.md).

## Data

Raw data are not stored in this repository. Download scripts are provided in each `01_download_validate/` folder.

## Limitations

See [docs/limitations.md](docs/limitations.md). Computational candidates are not clinically validated biomarkers.

## Licence

To be decided.
