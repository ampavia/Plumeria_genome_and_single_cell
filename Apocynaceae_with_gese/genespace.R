#!/usr/bin/env Rscript

devtools::install_github("jtlovell/GENESPACE")

library(GENESPACE)

#change the working directory path to match your own
wd = "/scratch/ac05869/apocynaceae_comparative/Genespace/Apocynaceae_with_gese/wd"
path2mcscanx = '/home/ac05869/miniconda/envs/genespace/bin'

gpar <- init_genespace( wd = wd, path2mcscanx = path2mcscanx, nCores = 32,
                        genomeIDs = c("P.rubra_A", "P.rubra_B", "P.obtusa_A", "P.obtusa_B", "H.carnosa", "C.roseus", "A.pictum", "G.sempervirens"),
                        ploidy = c("1", "1", "1", "1", "1", "1", "1","1" ))
out <- run_genespace(gpar, overwrite = T)

pangenes <- query_pangenes(
  out,
  refGenome = 'C.roseus',
  showArrayMem = FALSE,
  showNSOrtho = FALSE,
  showUnPlacedPgs = FALSE
)
save(pangenes, file = "/scratch/ac05869/apocynaceae_comparative/Genespace/Apocynaceae_with_gese/wdresults/pangenes_cro_v3_ref.rda")

pangenes2 <- query_pangenes(
  out,
  refGenome = 'C.roseus',
  showArrayMem = TRUE,
  showNSOrtho = FALSE,
  showUnPlacedPgs = FALSE
)
save(pangenes2, file = "/scratch/ac05869/apocynaceae_comparative/Genespace/Apocynaceae_with_gese/wd/results/pangenes_cro_v3_ref_array.rda")

cnv <- query_cnv(out, bed = NULL, onlyArrayReps = TRUE, maxCopyNumber = 20)

save(cnv, file = "/scratch/ac05869/apocynaceae_comparative/Genespace/Apocynaceae_with_gese/wd/results/pangenes_cnv.rda")
