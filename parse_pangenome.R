#!/usr/bin/env Rscript

devtools::install_github("jtlovell/GENESPACE")

library(GENESPACE)
wd = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd"
path2mcscanx = '/home/ac05869/miniconda/envs/genespace/bin'
setwd(wd)

load(file = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd/results/gsParams.rda")

pangenes <- query_pangenes(
  gsParam,
  refGenome = 'C.roseus',
  showArrayMem = TRUE,
  showNSOrtho = FALSE,
  showUnPlacedPgs = FALSE
)
save(pangenes, file = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd/results/pangenes.rda")