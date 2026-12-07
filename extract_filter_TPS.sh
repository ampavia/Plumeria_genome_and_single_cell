#!/bin/bash
#SBATCH --job-name=TPS_extract_filt		                    # Job name
#SBATCH --partition=batch		                        # Partition (queue) name
#SBATCH --ntasks=1			                            # Single task job
#SBATCH --cpus-per-task=8		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBATCH --array=1-10
#SBATCH --mem=120gb			                            # Total memory for job
#SBATCH --time=2:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/plu_comparative/err_out/%x_%j.out	# Location of standard output and error log files 
#SBATCH --error=/scratch/ac05869/plu_comparative/err_out/%x_%j.err		# Standard error log
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail (replace cbergman with your myid)
#SBATCH --mail-type=BEGIN,END                            # Mail events (BEGIN, END, FAIL, ALL)
################################################################################
#Project: extract sequences of unique TPS and filter 350 amino acids
################################################################################
LIB=`head -n ${SLURM_ARRAY_TASK_ID} ${INFILE} | cut -f 1 | tail -n 1`
BASENAME=$(basename "$LIB")
QUERY='/scratch/ac05869/plu_comparative/TPS_blast/unique_TPS.txt'

#set output directory and input file variables
OUTDIR="/scratch/ac05869/plu_comparative/TPS_blast"

cd $OUTDIR

# load blast module and make database
ml SeqKit/2.9.0
seqkit grep -f $QUERY $LIB | seqkit seq --min-len 350 > $OUTDIR/${BASENAME}_350bp_TPS.pep.fa

#sbatch --array 1-9 --export=INFILE=/scratch/ac05869/plu_comparative/paths_blastp.txt /scratch/ac05869/plu_comparative/extract_filter_TPS.sh

