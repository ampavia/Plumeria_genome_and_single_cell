#!/usr/bin/env Rscript

devtools::install_github("jtlovell/GENESPACE")

library(GENESPACE)

#change the working directory path to match your own
wd = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd"
path2mcscanx = '/home/ac05869/miniconda/envs/genespace/bin'
# 
# gpar <- init_genespace( wd = wd, path2mcscanx = path2mcscanx, nCores = 32,
#                         genomeIDs = c("C.roseus", "H.carnosa" , "A.pictum", "P.rubra_A","P.rubra_B", "P.spp_A", "P.spp_B", "C.calisaya", "O.pumila","C.canephora", "G.sempervirens","V.vinifera","A.thaliana"),
#                         ploidy = c( 1, 1, 1, 1,1,1,1,1,1,1,1,1,1),
#                         ignoreTheseGenomes = c("V.vinifera","A.thaliana"),
#                         orthofinderInBlk = TRUE )
# out <- run_genespace(gpar, overwrite = T)

load(file = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd/results/gsParams.rda")

# pangenes <- query_pangenes(
#   gsParam,
#   refGenome = 'C.roseus',
#   showArrayMem = TRUE,
#   showNSOrtho = FALSE,
#   showUnPlacedPgs = FALSE
# )
# save(pangenes, file = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd/results/pangenes.rda")

pangenes2 <- query_pangenes(
  gsParam,
  refGenome = 'C.roseus',
  showArrayMem = FALSE,
  showNSOrtho = FALSE,
  showUnPlacedPgs = FALSE
)
save(pangenes2, file = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd/results/pangenes_noArray.rda")
