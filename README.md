# Plumeria_genome_and_single_cell
![alt text](https://github.com/ampavia/Plumeria_genome_and_single_cell/blob/main/Apocynaceae_with_gese/Plumeria_cros_synteny_riparian_all.png "Genespace")

## Single cell analyses  
  
1. **single_cell_workflow.txt** : Notes for running pipeline
2. **pipseeker.sh** : demultiplex barcodes 
3. **STAR_genome_index.sh** : index plob_v4 assembly
4. **STAR_alignment.sh** : align reads
5. **STARsolo_CellFiltering.sh** : apply the STARsolo EM algorithm

6. **plob_leaf_sc_seurat.Rmd** : processing, filtering, integrating, dimension reduction, annotating UMAPs, extracting counts matrices, and single-cell data-vis

## Genome analysis

1. **smudgeplot.sh** : running smudgeplot to investigate Plumeria ploidy
2. **genomescope.sh** : GenomeScope k-mer analysis
3. **SubPhaser.sh** : attempt to phase chromosomes of Plumeria rubra into subgenomes. Not assigned due to low statistical support for subgenome presence.
4. **SubPhaser_plob.sh** : phased plob.asm.fa chromosomes into subgenomes A and B because it is an interspecies hybrid.
5. **plumeria_KAT.sh** : KAT plots, kmer analyses

6. **parse_genomes.sh** : extracting subgenome A & B and haplotypes 1 and 2 representative gene models from Plumeria genomes.

7. **TPS_blast.sh** : identify TPS genes in Plumeria  
8. **extract_filter_TPS.sh** : take blast hits for TPSs and apply cutoffs and filtering
9. **tree_TPS.sh** : script to make TPS gene tree

10. **run_plantismash.sh** : PlantSMASH analysis on Apocynaceae genomes  

11. **run_parse_orthofinder.sh** : script to initiate the R-script "parse_orthofinder_cafe5_plumeria.R" 
12. **parse_orthofinder_cafe5_plumeria.R**  : parse the output of the OrthoFinder/Genespace run for input into cafe5. Filter orthogroups.
13. **run_cafe5.sh** : command line for cafe5

## Comparative genomics

1. **parse_annotation.R** : before running genespace, the peptides and gffs need to be converted into bed files and formated appropriately.
2. **genespace.R** : run genespace analysis
3. **run_genespace.sh** : initiate R-script for "genespace.R"
4. **parse_pangenome.R** : parse output of genespace run to get syntelogs across species 
5. **run_parse_pangenome.sh** : initiate R-script "parse_pangenome.R"
7. **Apocynaceae_with_gese** : a directory containing the genespace run with only Apocynaceae and Gelsemium (gese_v1) as input; 
	- **run_genespace.sh**
	- **genespace.R**
	- **parse_syntelogs.Rmd** : analysis to extract syntelogs across apocynaceae and Gelsemium species; data visualization for riparian plots
	- **cro_gels_plu_syntelogs.csv** : filtered syntelogs across C. roseus, G. sempervirens, and Plumeria
	- **annotated_MIA_syntelogs_cro-plu.csv** : identification of MIA pathway syntelogs in Plumeria
	- **all_syntelogs_showArray.tsv** : full genespace pangenome with array members

8. **my_expert_config.txt** : expert file for ksrates analysis
9. **ksr_config.txt** : config file fo ksrates analysis
10. **run_ksrate_nextflow** : run nextflow pipelines for ksrates analysis

11. **jcvi_MCScan.sh** : syntenic ratios between apocynaceae species
12. **jcvi_MCScan_microsynteny.sh** : make microsynteny plot for BGC  

