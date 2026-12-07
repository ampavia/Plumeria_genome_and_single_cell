#!/bin/bash
#SBATCH --job-name=mcscan_plumeria                   # Job name
#SBATCH --partition=batch		                        # Partition (queue) name
#SBATCH --ntasks=1			                            # Single task job
#SBATCH --cpus-per-task=8		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBATCH --mem=20G		                            # Total memory for job
#SBATCH --time=72:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/err_out/%x_%j.out	# Location of standard output and error log files (replace cbergman with your myid)
#SBATCH --error=/scratch/ac05869/err_out/%x_%j.err		# Standard error log, e.g., testBowtie2_12345.err
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail (replace cbergman with your myid)
#SBATCH --mail-type=END,FAIL                            # Mail events (BEGIN, END, FAIL, ALL)

eval "$(conda shell.bash hook)"

conda activate jcvi #jcvi 1.6.5.dev1+g9b7af7f0c

cd /scratch/ac05869/Plumeria/data

# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/plob_v4/plob_v4_SGA.working_models.repr.gff3 .
# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/plob_v4/plob_v4_SGB.working_models.repr.gff3 .
# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/plob_v4/plob_v4_SGA.working_models.repr.cds.fa .
# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/plob_v4/plob_v4_SGB.working_models.repr.cds.fa .
# 
# 
# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/plru_v2/plru_v2_hap1.working_models.repr.gff3 .
# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/plru_v2/plru_v2_hap2.working_models.repr.gff3 .
# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/plru_v2/plru_v2_hap1.working_models.repr.cds.fa .
# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/plru_v2/plru_v2_hap2.working_models.repr.cds.fa .
# 
# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/cro_v3/cro_v3.gene_models.repr.cds.fa .
# cp /work/crblab/ac05869/apocynaceae_comparative/genomes/cro_v3/cro_v3.gene_models.repr.gff3 .


##Convert repr GFF to BED
#python -m jcvi.formats.gff bed --type=mRNA --key=Name plob_v4_SGA.working_models.repr.gff3 -o ../jcvi_MCScan/Plumeria_SW_SGA.bed
python -m jcvi.formats.gff bed --type=mRNA --key=Name plob_v4_SGB.working_models.repr.gff3 -o ../jcvi_MCScan/Plumeria_SW_SGB.bed
python -m jcvi.formats.gff bed --type=mRNA --key=Name plru_v2_hap1.working_models.repr.gff3 -o ../jcvi_MCScan/Prubra_hap1.bed
python -m jcvi.formats.gff bed --type=mRNA --key=Name plru_v2_hap2.working_models.repr.gff3 -o ../jcvi_MCScan/Prubra_hap2.bed
python -m jcvi.formats.gff bed --type=mRNA --key=Name cro_v3.gene_models.repr.gff3 -o ../jcvi_MCScan/Croseus.bed

##reformat repr cds fasta files
#python -m jcvi.formats.fasta format plob_v4_SGA.working_models.repr.cds.fa ../jcvi_MCScan/Plumeria_SW_SGA.cds
python -m jcvi.formats.fasta format plob_v4_SGB.working_models.repr.cds.fa ../jcvi_MCScan/Plumeria_SW_SGB.cds
python -m jcvi.formats.fasta format plru_v2_hap1.working_models.repr.cds.fa ../jcvi_MCScan/Prubra_hap1.cds
python -m jcvi.formats.fasta format plru_v2_hap2.working_models.repr.cds.fa ../jcvi_MCScan/Prubra_hap2.cds
python -m jcvi.formats.fasta format cro_v3.gene_models.repr.cds.fa ../jcvi_MCScan/Croseus.cds

## get syntenic ratios and syntenic depth plots
cd ../jcvi_MCScan/
python -m jcvi.compara.catalog ortholog Prubra_hap1 Plumeria_SW_SGA --no_strip_names # 2:2 syntenic ratio
python -m jcvi.compara.synteny depth --histogram Prubra_hap1.Plumeria_SW_SGA.anchors
python -m jcvi.compara.catalog ortholog Croseus Plumeria_SW_SGA --no_strip_names #1:2 syntenic ratio
python -m jcvi.compara.synteny depth --histogram Croseus.Plumeria_SW_SGA.anchors

## Syntenic anchors for synteny plots
## Macrosynteny visualization
# croseus to plumeria SW A, to plumeria SW B, to p.rubra hap1, to p.rubra hap2

python -m jcvi.compara.catalog ortholog Prubra_hap2 Prubra_hap1 --no_strip_names
python -m jcvi.compara.catalog ortholog Prubra_hap1 Plumeria_SW_SGB --no_strip_names
python -m jcvi.compara.catalog ortholog Plumeria_SW_SGB Plumeria_SW_SGA --no_strip_names
python -m jcvi.compara.catalog ortholog Plumeria_SW_SGA Croseus --no_strip_names

## Finally this command generates a .simple file which is a more succinct form than the .anchors file.
python -m jcvi.compara.synteny screen --minspan=30 --simple Prubra_hap2.Prubra_hap1.anchors Prubra_hap2.Prubra_hap1.anchors.new
python -m jcvi.compara.synteny screen --minspan=30 --simple Prubra_hap1.Plumeria_SW_SGB.anchors Prubra_hap1.Plumeria_SW_SGB.anchors.new
python -m jcvi.compara.synteny screen --minspan=30 --simple Plumeria_SW_SGB.Plumeria_SW_SGA.anchors Plumeria_SW_SGB.Plumeria_SW_SGA.anchors.new
python -m jcvi.compara.synteny screen --minspan=30 --simple Croseus.Plumeria_SW_SGA.anchors Croseus.Plumeria_SW_SGA.anchors.new

## Aside from the BED files and synteny files we already have, we need to prepare two additional files.
## First is the seqids file, which tells the plotter which set of chromosomes to include.
## Here, we've removed unplaced and small scaffolds. The first line contains chromosomes from the first line in the layout file, and so on
## seqids:
# Chr2b,Chr16b
# Chr2a,Chr16a
# Chr2b,Chr16b
# Chr2a,Chr16a
# Chr3


## Second is the layout file, which tells the plotter where to draw what. The whole canvas is 0-1 on x-axis and 0-1 on y-axis.
## First, three columns specify the position of the track. Then rotation, color, label, vertical alignment (va), and then the genome BED file.
## Track 0 is now Prubra_hap2, track 1 is now Prubra_hap1.
## The next stanza specifies what edges to draw between the tracks. e, 0, 1 asks to draw edges between track 0 and 1, using information from the .simple file.
## layout:
# y, xstart, xend, rotation, color, label, va,  bed
 .6,     .1,    .8,		0,      , P. rubra\nhap2, top, Prubra_hap2.bed
 .5,     .1,    .8,		0,      , P. rubra\nhap1, top, Prubra_hap1.bed
 .4,     .1,    .8,		0,      , Plumeria\nSW SGB, top, Plumeria_SW_SGB.bed
 .3,     .1,    .8,		0,      , Plumeria\nSW SGA, top, Plumeria_SW_SGA.bed
 .2,     .1,    .8,     0,      , C. roseus, bottom, Croseus.bed
# edges
e, 0, 1, Prubra_hap2.Prubra_hap1.anchors.simple
e, 1, 2, Prubra_hap1.Plumeria_SW_SGB.anchors.simple
e, 2, 3, Plumeria_SW_SGB.Plumeria_SW_SGA.anchors.simple
e, 3, 4, Croseus.Plumeria_SW_SGA.anchors.simple

## What if we want to highlight a specific block? We should go into the .simple file, locate the relevant block, and put "*g" in front of that row with no spaces
## We have then highlighted (with color 'g' green) a particular synteny block in the figure
## Please note that each line in the .simple file is a synteny blocks, with start and stop grape gene, then start and stop peach gene, final two columns are score and orientation.
python -m jcvi.graphics.karyotype seqids layout

# sbatch ~/NIH/Plumeria_genomes/jcvi_MCScan.sh