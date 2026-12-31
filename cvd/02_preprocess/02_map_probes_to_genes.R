# File:     cvd/02_preprocess/02_map_probes_to_genes.R
# Language: R (>= 4.2)
# Purpose:  Map GSE100927 probes to gene symbols and average the probes
#           belonging to each gene (on the log2 scale).
# Inputs:   data/raw/GSE100927/ (downloaded by the stage 1 script)
# Outputs:  results/stage02/GSE100927_gene_expression.tsv
#           results/stage02/GSE100927_case_genes_probes.tsv
#           results/stage02/GSE100927_mapping_log.txt
# Dependencies: GEOquery, Biobase

suppressPackageStartupMessages({
  library(GEOquery)
  library(Biobase)
})

raw_dir <- "data/raw/GSE100927"
out_dir <- "results/stage02"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

log_file <- file.path(out_dir, "GSE100927_mapping_log.txt")
cat("", file = log_file)
log_msg <- function(...) {
  msg <- paste0(...)
  cat(msg, "\n")
  cat(msg, "\n", file = log_file, append = TRUE)
}

# 1. Load the expression set (uses the cached files from stage 1)
gse <- getGEO("GSE100927", GSEMatrix = TRUE, destdir = raw_dir)
eset <- gse[[1]]
x  <- exprs(eset)
fd <- fData(eset)
sym <- trimws(as.character(fd$GENE_SYMBOL))
log_msg("Total probes: ", nrow(x))

# 2. Decide which probes to keep
no_symbol <- is.na(sym) | sym == ""
multi_gene <- grepl("///", sym)            # one probe mapped to several genes
keep <- !no_symbol & !multi_gene
log_msg("Probes without gene symbol (removed): ", sum(no_symbol))
log_msg("Probes mapped to several genes (removed): ", sum(multi_gene & !no_symbol))
log_msg("Probes kept: ", sum(keep))

# 3. Average the kept probes for each gene
xk <- x[keep, , drop = FALSE]
gene <- factor(sym[keep])
n_probes <- as.vector(table(gene))
gene_mat <- rowsum(xk, group = gene, reorder = TRUE) / n_probes

log_msg("Genes after averaging: ", nrow(gene_mat))
log_msg("Probes per gene (number of genes with that many probes):")
print_tab <- table(n_probes)
for (k in names(print_tab)) {
  log_msg(sprintf("  %s probe(s): %d genes", k, print_tab[[k]]))
}
stopifnot(!anyNA(gene_mat))
stopifnot(identical(colnames(gene_mat), colnames(eset)))

# 4. Save the gene-level expression matrix
gene_out <- data.frame(gene_symbol = rownames(gene_mat), gene_mat,
                       check.names = FALSE, stringsAsFactors = FALSE)
write.table(gene_out, file.path(out_dir, "GSE100927_gene_expression.tsv"),
            sep = "\t", quote = FALSE, row.names = FALSE)

# 5. Case-gene table: how each case gene was represented
case_genes <- c("GGCX", "SLC22A4", "LAMC1", "MIA3",
                "SLC22A5", "P4HA2", "PDLIM4")
cg <- data.frame(gene_symbol   = case_genes,
                 n_probes_all  = NA_integer_,
                 n_probes_used = NA_integer_,
                 probe_ids     = NA_character_,
                 mean_expression = NA_real_,
                 stringsAsFactors = FALSE)
for (i in seq_along(case_genes)) {
  g <- case_genes[i]
  idx_all <- which(sym == g)
  idx_used <- which(sym == g & keep)
  cg$n_probes_all[i]  <- length(idx_all)
  cg$n_probes_used[i] <- length(idx_used)
  cg$probe_ids[i]     <- paste(rownames(x)[idx_all], collapse = ";")
  if (g %in% rownames(gene_mat)) {
    cg$mean_expression[i] <- round(mean(gene_mat[g, ]), 3)
  }
}
write.table(cg, file.path(out_dir, "GSE100927_case_genes_probes.tsv"),
            sep = "\t", quote = FALSE, row.names = FALSE)
print(cg)

# 6. Record software versions
writeLines(capture.output(sessionInfo()),
           file.path(out_dir, "GSE100927_mapping_sessionInfo.txt"))
log_msg("\nStage 2 mapping finished.")
