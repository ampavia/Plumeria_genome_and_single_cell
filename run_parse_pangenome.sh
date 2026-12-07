#!/bin/bash
#SBATCH --job-name=pangenes
#SBATCH --partition=batch
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=100G
#SBATCH --time=12:00:00
#SBATCH --output=/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/err_out/%x_%j.out
#SBATCH --error=/scratch/ac05869/plu_comparative_final/Genespace/manuscript_GS/err_out/%x_%j.err
#SBATCH --mail-user=ac05869@uga.edu
#SBATCH --mail-type=END,FAIL

#load the prerequisite modules

eval "$(conda shell.bash hook)"

conda activate genespace

# run genespace
Rscript parse_pangenome.R
