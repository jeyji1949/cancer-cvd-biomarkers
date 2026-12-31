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
## S5-prep: scope of the CVD analysis (decided after S4 results were seen)

**Loci in scope.** The CVD analysis covers four genetically prioritised loci: GGCX, SLC22A4, LAMC1 and MIA3. It is not a genome-wide analysis of all genes shared by cancer and CVD.

**Evidence strength.** SLC22A4 is classed as exploratory because its colocalisation posterior probability (PPH4) is below 0.70. The PPH4 values come from the colocalisation analysis supplied with the project. They have not been re-verified in this stage, so the source must be cited in the final report.

**Order of analysis.** Results for the seven original genes (GGCX, SLC22A4, LAMC1, MIA3, SLC22A5, P4HA2, PDLIM4) were already printed in the S4 differential expression run before the locus list was defined. The locus list was therefore not chosen independently of those expression results. Any expression-based conclusion about these genes is exploratory.

**Consequence.** Reports of locus-level expression results must state this order of analysis. The genome-wide DEG results are not affected by this choice.
