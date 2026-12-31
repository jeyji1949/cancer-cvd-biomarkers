# File:     01_validate_GSE100927.R
# Language: R (>= 4.2)
# Purpose:  Download GSE100927 from GEO and run structural checks before analysis.
# Inputs:   Internet access to NCBI GEO.
# Outputs:  data/raw/GSE100927/                      (downloaded GEO files)
#           results/stage01/GSE100927_sample_metadata.csv
#           results/stage01/GSE100927_feature_annotation.csv
#           results/stage01/GSE100927_validation_log.txt
#           results/stage01/GSE100927_sessionInfo.txt
# Dependencies: GEOquery, Biobase (Bioconductor)
#   install with:
#   install.packages("BiocManager")
#   BiocManager::install(c("GEOquery", "Biobase", "limma"))

suppressPackageStartupMessages({
  library(GEOquery)
  library(Biobase)
})

out_dir <- "results/stage01"
raw_dir <- "data/raw/GSE100927"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(raw_dir, recursive = TRUE, showWarnings = FALSE)

# Log every check to a file so the run is reproducible and auditable
log_file <- file.path(out_dir, "GSE100927_validation_log.txt")
cat("", file = log_file)
log_msg <- function(...) {
  msg <- paste0(...)
  cat(msg, "\n")
  cat(msg, "\n", file = log_file, append = TRUE)
}

# 1. Download the series matrix (processed data plus metadata)
gse <- getGEO("GSE100927", GSEMatrix = TRUE, destdir = raw_dir)
log_msg("Number of ExpressionSet objects returned: ", length(gse))
stopifnot(length(gse) == 1)          # expect a single platform
eset <- gse[[1]]

# 2. Basic structure
log_msg("Platform (annotation): ", annotation(eset))
log_msg("Features (probes): ", nrow(eset))
log_msg("Samples: ", ncol(eset))
stopifnot(annotation(eset) == "GPL17077")

# 3. Save metadata for manual inspection
pd <- pData(eset)
fd <- fData(eset)
write.csv(pd, file.path(out_dir, "GSE100927_sample_metadata.csv"))
write.csv(fd, file.path(out_dir, "GSE100927_feature_annotation.csv"))

log_msg("\nSample metadata columns (number of distinct values):")
for (col in colnames(pd)) {
  log_msg(sprintf("  %-45s %d", col, length(unique(pd[[col]]))))
}

# 4. Expression matrix checks
x <- exprs(eset)
log_msg("\nValue range: ", paste(signif(range(x, na.rm = TRUE), 4), collapse = " to "))
log_msg("Max value below 30 (suggests log2 scale): ", max(x, na.rm = TRUE) < 30)
log_msg("Missing values: ", sum(is.na(x)))
log_msg("Duplicated sample IDs: ", anyDuplicated(colnames(x)) > 0)
log_msg("Duplicated probe IDs: ", anyDuplicated(rownames(x)) > 0)

# 5. Gene identifiers and case-gene coverage
sym_col <- grep("symbol", colnames(fd), ignore.case = TRUE, value = TRUE)
log_msg("\nCandidate gene-symbol columns: ", paste(sym_col, collapse = ", "))
if (length(sym_col) > 0) {
  sym <- fd[[sym_col[1]]]
  log_msg("Probes without a gene symbol: ", sum(is.na(sym) | sym == ""))
  case_genes <- c("GGCX", "SLC22A4", "LAMC1", "MIA3",
                  "SLC22A5", "P4HA2", "PDLIM4")
  for (g in case_genes) {
    log_msg(sprintf("  %-8s probes on platform: %d",
                    g, sum(sym == g, na.rm = TRUE)))
  }
}

# 6. Optional: raw Agilent files (needed for background correction in limma).
#    Run only after the checks above look correct.
# getGEOSuppFiles("GSE100927", baseDir = raw_dir)

# 7. Record software versions
writeLines(capture.output(sessionInfo()),
           file.path(out_dir, "GSE100927_sessionInfo.txt"))
log_msg("\nStage 1 finished. Review the log before continuing.")
# 8. Standardised sample table (labels from the shared spec)
std <- data.frame(
  sample_id    = colnames(eset),
  dataset_id   = "GSE100927",
  disease_id   = "ATH",
  group        = ifelse(grepl("Atherosclerotic", pd$characteristics_ch1), "case", "control"),
  arterial_bed = ifelse(grepl("carotid", pd$characteristics_ch1), "carotid",
                 ifelse(grepl("femoral", pd$characteristics_ch1), "femoral", "infrapopliteal")),
  sex          = sub("gender: ", "", pd[["gender:ch1"]]),
  stringsAsFactors = FALSE
)
write.table(std, file.path(out_dir, "GSE100927_samples_standardised.tsv"),
            sep = "\t", quote = FALSE, row.names = FALSE)
log_msg("\nStandardised table: group by bed")
print(table(std$group, std$arterial_bed))
