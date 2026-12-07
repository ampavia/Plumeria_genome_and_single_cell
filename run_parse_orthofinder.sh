#!/bin/bash
#SBATCH --job-name=cafe5_input
#SBATCH --partition=batch
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=12
#SBATCH --mem=20G
#SBATCH --time=12:00:00
#SBATCH --output=/scratch/ac05869/plu_comparative_final/Cafe5/manuscript_GS2/err_out/%x_%j.out
#SBATCH --error=/scratch/ac05869/plu_comparative_final/Cafe5/manuscript_GS2/err_out/%x_%j.err
#SBATCH --mail-user=ac05869@uga.edu
#SBATCH --mail-type=END,FAIL
ml R/4.4.2-gfbf-2024a
# run script
Rscript parse_orthofinder_cafe5.R

#This uses the output of the genespace run using Gentianales genomes and only Arabidopsis, as well as the v1 gelsemium genome
