## S1: GSE100927 validation (ATH branch)
- 104 samples: 69 atherosclerosis (case), 35 control.
- Arterial beds: carotid (29/12), femoral (26/12), infrapopliteal (14/11). Both groups appear in all beds, so disease is not confounded with bed.
- Sex: 19 female, 85 male. Females are 12/69 cases and 7/35 controls.
- Donor IDs are not in GEO metadata. Non-independence of samples from the same donor is an open limitation.
- Proposed limma design: ~ group + arterial_bed + sex, to be confirmed in S4.
- MIA3 has male-specific evidence, so a males-only sensitivity analysis is planned.
