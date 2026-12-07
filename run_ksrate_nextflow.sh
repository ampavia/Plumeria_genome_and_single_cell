#!/bin/bash
#SBATCH --job-name=ksrates		                    # Job name
#SBATCH --partition=batch		                        # Partition (queue) name
#SBATCH --ntasks=1			                            # Single task job
#SBATCH --cpus-per-task=8		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBATCH --mem=20gb			                            # Total memory for job
#SBATCH --time=168:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/apocynaceae_comparative/ksrates/err_out/%x_%j.out	# Location of standard output and error log files 
#SBATCH --error=/scratch/ac05869/apocynaceae_comparative/ksrates/err_out/%x_%j.err		# Standard error log
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail (replace cbergman with your myid)
#SBATCH --mail-type=FAIL,END                            # Mail events (BEGIN, END, FAIL, ALL)

EXPERT="/scratch/ac05869/apocynaceae_comparative/ksrates/run_3/my_expert_config.txt"
CONFIG="/scratch/ac05869/apocynaceae_comparative/ksrates/run_3/ksr_config.txt"
cd /scratch/ac05869/apocynaceae_comparative/ksrates/run_3/
ml Nextflow/25.10.0
nextflow run VIB-PSB/ksrates -profile apptainer --config $CONFIG --expert $EXPERT --preserve -resume

#sbatch /work/crblab/ac05869/apocynaceae_comparative/scripts/run_ksrate_nextflow.sh