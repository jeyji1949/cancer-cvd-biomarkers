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

## Data policy

This repository contains code, configuration files, documentation and summary tables only.

- **GEO datasets (GSE100927):** publicly available from NCBI GEO. Download scripts are provided, but the data are not redistributed here.
- **TCGA-BRCA:** accessed through the GDC Data Portal under its data use terms. Those terms generally do not permit redistribution, so no TCGA raw or processed patient-level data are stored in this repository.
- **Directories `data/` and `results/`:** excluded by `.gitignore`. Anyone reproducing the analysis must download the data themselves using the scripts in each `01_download_validate/` folder.
- **Outputs in `outputs/`:** only aggregate results (e.g. gene-level statistics and model metrics) are released. Any table that could identify individual patients must not be committed.

Users must comply with the access terms of each data source.

## Limitations

See [docs/limitations.md](docs/limitations.md). Computational candidates are not clinically validated biomarkers.

## Licence

To be decided.
