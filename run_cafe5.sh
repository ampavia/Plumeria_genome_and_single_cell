#!/bin/bash
#SBATCH --job-name=cafe5	                    # Job name
#SBATCH --partition=batch		                        # Partition (queue) name
#SBATCH --ntasks=1			                            # Single task job
#SBATCH --cpus-per-task=32		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBATCH --mem=100gb			                            # Total memory for job
#SBATCH --time=24:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/plu_comparative_final/Cafe5/manuscript_GS2/err_out/%x_%j.out	# Location of standard output and error log files 
#SBATCH --error=/scratch/ac05869/plu_comparative_final/Cafe5/manuscript_GS2/err_out/%x_%j.err		# Standard error log
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail (replace cbergman with your myid)
#SBATCH --mail-type=FAIL,END                            # Mail events (BEGIN, END, FAIL, ALL)
################################################################################
#Project: Run cafe5 with orthofinder output from genespace run
################################################################################
eval "$(conda shell.bash hook)"

conda activate cafe5

cd /scratch/ac05869/plu_comparative_final/Cafe5/manuscript_GS2/time_calibrated

cafe5 -i ./hog_gene_counts.tsv -t ./SpeciesTree_rooted_ultram_calib.txt -o ./results_calib --cores 32
cafe5 -i ./hog_gene_counts.tsv -t ./SpeciesTree_rooted_ultram_calib.txt -o ./results_calib_k3 --cores 32 -k 3
cafe5 -i ./hog_gene_counts.tsv -t ./SpeciesTree_rooted_ultram_calib.txt -o ./results_calib_p_k3 --cores 32 -p -k 3

#cafe5 -i ./hog_gene_counts.tsv -t ./SpeciesTree_rooted_ultram.txt -o ./results --cores 32
#cafe5 -i ./hog_gene_counts.tsv -t ./SpeciesTree_rooted_ultram.txt -o ./results_k3 --cores 32 -k 3
#cafe5 -i ./hog_gene_counts.tsv -t ./SpeciesTree_rooted_ultram.txt -o ./results_p_k3 --cores 32 -p -k 3
