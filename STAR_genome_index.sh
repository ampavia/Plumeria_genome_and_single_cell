#!/bin/bash
#SBATCH --job-name=star_index		# Job name 
#SBATCH --partition=batch		# Partition name (batch, highmem_p, or gpu_p)
#SBATCH --ntasks=1			# Run job in single task, by default using 1 CPU core on a single node
#SBATCH --cpus-per-task=16	 	# CPU core count per task, by default 1 CPU core per task
#SBATCH --mem=50G			# Memory per node (30GB); by default using M as unit
#SBATCH --time=12:00:00              	# Time limit hrs:min:sec or days-hours:minutes:seconds
#SBATCH --output=/scratch/ac05869/plob_sc/err_out/%x_%j.out		# Standard output log, e.g., testBowtie2_12345.out
#SBATCH --error=/scratch/ac05869/plob_sc/err_out/%x_%j.err		# Standard error log, e.g., testBowtie2_12345.err
#SBATCH --mail-user=ac05869@uga.edu    # Where to send mail
#SBATCH --mail-type=END,FAIL          	# Mail events (BEGIN, END, FAIL, ALL)

################################################################################
#Project: single cell processing
#       Script function: create genome index of plumera obtusa and chloroplast and mitochondrial assemblies
#       Input: genome.fa and annotation.gtf
#       Output 1: genome index
################################################################################

#cd /scratch/ac05869/STAR_index/data
#ml AGAT/1.4.2-GCC-13.3.0
#agat_convert_sp_gff2gtf.pl --gff plob_v4.working_models.repr.gff3 -o plob_v4.working_models.repr.agat.gtf
#same with chloroplast and mitochondria
#manually remove headers for all 3 GTF's
# cat nuclear asm, chloroplast asm, and mitochondria asm. Do the same with gtf's. Move to STAR_index/
 
cd /scratch/ac05869/plob_sc/STAR_index/
ml STAR/2.7.10b-GCC-11.3.0

STAR --runThreadN 16 \
--runMode genomeGenerate mode \
--genomeDir . \
--genomeFastaFiles plob_v4.nucl.mit.chloro.asm.fa \
--sjdbGTFfile plob_v4.repr_working.mit.chloro.agat.gtf

#sbatch /scratch/ac05869/plob_sc/scripts/STAR_genome_index.sh