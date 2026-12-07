#!/bin/bash
#SBATCH --job-name=GS
#SBATCH --partition=batch
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=100G
#SBATCH --time=24:00:00
#SBATCH --output=/scratch/ac05869/apocynaceae_comparative/Genespace/Apocynaceae_with_gese/err_out/%x_%j.out
#SBATCH --error=/scratch/ac05869/apocynaceae_comparative/Genespace/Apocynaceae_with_gese/err_out/%x_%j.err
#SBATCH --mail-user=ac05869@uga.edu
#SBATCH --mail-type=END,FAIL

#load the prerequisite modules

eval "$(conda shell.bash hook)"

conda activate genespace

# run genespace
cd /scratch/ac05869/apocynaceae_comparative/Genespace/Apocynaceae_with_gese
Rscript genespace.R