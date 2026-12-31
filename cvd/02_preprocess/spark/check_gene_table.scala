// File:     cvd/02_preprocess/spark/check_gene_table.scala
// Language: Scala 2.13 (run inside spark-shell)
// Purpose:  Check that Spark reads the S2 gene table correctly.
//           No values are changed.
// Input:    results/stage02/GSE100927_gene_expression.tsv
// Run from the project root with:
//   spark-shell -i cvd/02_preprocess/spark/check_gene_table.scala

val path = "results/stage02/GSE100927_gene_expression.tsv"

val start = System.nanoTime()
val df = spark.read
  .option("sep", "\t")
  .option("header", "true")
  .option("inferSchema", "true")
  .csv(path)

val nGenes = df.count()
val seconds = (System.nanoTime() - start) / 1e9

println(s"Rows (genes): $nGenes")
println(s"Columns: ${df.columns.length} (expect 105: gene_symbol + 104 samples)")
println(s"Duplicated gene symbols: ${nGenes - df.select("gene_symbol").distinct().count()}")
println(f"Time to read and count: $seconds%.2f seconds")
