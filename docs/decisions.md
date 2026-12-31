## S1: GSE100927 validation (ATH branch)
- 104 samples: 69 atherosclerosis (case), 35 control.
- Arterial beds: carotid (29/12), femoral (26/12), infrapopliteal (14/11). Both groups appear in all beds, so disease is not confounded with bed.
- Sex: 19 female, 85 male. Females are 12/69 cases and 7/35 controls.
- Donor IDs are not in GEO metadata. Non-independence of samples from the same donor is an open limitation.
- Proposed limma design: ~ group + arterial_bed + sex, to be confirmed in S4.
- MIA3 has male-specific evidence, so a males-only sensitivity analysis is planned.
## S2: probe-to-gene mapping
- Probes without a gene symbol (4,117 of 47,264) are removed.
- Genes with several probes are represented by the average of those probes (on the log2 scale).
- The rule is applied without using group labels, so it does not bias the case-control comparison.
- Number of probes per gene is recorded for each case gene.
