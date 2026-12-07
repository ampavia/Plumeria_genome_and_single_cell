#!/usr/bin/env Rscript

## Load libraries
library(ape)
library(data.table)
library(phytools)
library(phangorn)
library(RColorBrewer)
library(ggplot2)
library(dplyr)
library(tidyverse)

tre <- read.tree('./SpeciesTree_rooted.txt' )#check if tree is ultrametric and time calibrate using timetree.org
is.rooted(tre)
is.binary(tre)
is.ultrametric(tre)

#calibrate nodes using https://timetree.org/
nodes<-c(findMRCA(tre,c("C.roseus","H.carnosa")),
   findMRCA(tre,c("C.calisaya","O.pumila")),
   findMRCA(tre,c("P.rubra_A","H.carnosa")),
   findMRCA(tre,c("P.rubra_A","G.sempervirens")),
   findMRCA(tre,c("H.carnosa", "A.pictum")))
   
#Based on the CI of divergence times between species from https://timetree.org/
age.min=c(34.4,64.9,31.9,45.3,9.9)
age.max=c(54,82.8,54.0,68.0,49.0)
calibration<-makeChronosCalib(tre,node=nodes, age.min=age.min,age.max=age.max)

pl.tree<-chronos(tre,calibration=calibration)

# #Warning message:false convergence (8)
write.tree(pl.tree, './SpeciesTree_rooted_ultram_calib.txt')

# #can just do calibration without set dates to avoid warning until I know more about it 
pl.tree <- chronos(tre)
write.tree(pl.tree, './SpeciesTree_rooted_ultram.txt')

#parse the heirarchichal orthogroups to be input for Cafe5
hog <- fread('./N0.tsv')
hog[, OG := NULL]
hog[, `Gene Tree Parent Clade` := NULL]
hog <- melt(hog, id.vars='HOG', variable.name='species', value.name='pid')
hog <- hog[pid != '']
hog$n <- sapply(hog$pid, function(x) length(strsplit(x, ', ')[[1]]))

# Exclude HOGs with lots of genes in a one or more species. 
# See also cafe tutorial about filtering gene families
keep <- hog[, list(n_max=max(n)), HOG][n_max < 100]$HOG
hog <- hog[HOG %in% keep]

# Exclude HOGs present in only 1 species
keep <- hog[, .N, HOG][N > 1]$HOG
hog <- hog[HOG %in% keep]

counts <- dcast(hog, HOG ~ species, value.var='n', fill=0)
counts[, Desc := 'n/a']
setcolorder(counts, 'Desc')
fwrite(counts, './hog_gene_counts.tsv', sep='\t')
