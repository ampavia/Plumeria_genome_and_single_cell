#!/usr/bin/env Rscript

devtools::install_github("jtlovell/GENESPACE")

library(GENESPACE)

#change the working directory path to match your own
wd = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd"
path2mcscanx = '/home/ac05869/miniconda/envs/genespace/bin'

#Everything copied over from Apocynaceae run, except for Gelsemium. Need to use unpublished v1 assembly for plumeria manuscript
parsedPaths <- parse_annotations(
  rawGenomeRepo = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/GenomeRepo", 
  genomeDirs = c("C.roseus", "H.carnosa" , "A.pictum", "P.rubra_A","P.rubra_B", "P.obtusa_A", "P.obtusa_B", "C.calisaya", "O.pumila","C.canephora", "V.vinifera","A.thaliana"),
  genomeIDs = c("C.roseus", "H.carnosa" , "A.pictum", "P.rubra_A","P.rubra_B", "P.spp_A", "P.spp_B", "C.calisaya", "O.pumila","C.canephora", "V.vinifera","A.thaliana"),
  gffString = "gff",
  faString = "fa",
  headerEntryIndex = 1, 
  gffIdColumn = "ID",
  genespaceWd = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd")
  
  
  parsedPaths <- parse_annotations(
  rawGenomeRepo = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/GenomeRepo", 
  genomeDirs = c("G.sempervirens"),
  genomeIDs = c("G.sempervirens"),
  gffString = "gff",
  faString = "fa",
  headerEntryIndex = 1, 
  gffIdColumn = "ID",
  gffStripText = "augustus_masked-",
  headerStripText = "augustus_masked-",
  genespaceWd = "/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/wd")
