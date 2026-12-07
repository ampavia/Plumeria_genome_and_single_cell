#!/bin/bash
#SBATCH --job-name=SubPhaser_plob                   # Job name
#SBATCH --partition=highmem_p		                        # Partition (queue) name
#SBATCH --ntasks=1			                            # Single task job
#SBATCH --cpus-per-task=32		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBATCH --mem=300G		                            # Total memory for job
#SBATCH --time=72:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/plu_comparative_final/subphaser/err_out/%x_%j.out	# Location of standard output and error log files (replace cbergman with your myid)
#SBATCH --error=/scratch/ac05869/plu_comparative_final/subphaser/err_out/%x_%j.err		# Standard error log, e.g., testBowtie2_12345.err
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail (replace cbergman with your myid)
#SBATCH --mail-type=BEGIN,END,FAIL                            # Mail events (BEGIN, END, FAIL, ALL)

eval "$(conda shell.bash hook)"

conda activate SubPhaser

ASM="/scratch/ac05869/plu_comparative_final/subphaser/in_plob_v4/plob_v4.asm.fa"
CONFIG="/scratch/ac05869/plu_comparative_final/subphaser/in_plob_v4/sg.config"
OUT="/scratch/ac05869/plu_comparative_final/subphaser/out_plob_v4/"
[ -d $OUT ] || mkdir -p $OUT
cd $OUT

subphaser -i $ASM -c $CONFIG

#sbatch ~/NIH/Plumeria_genomes/SubPhaser_plob.sh