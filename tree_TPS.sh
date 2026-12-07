#!/bin/bash
#SBATCH --job-name=TPS_tree2	                    # Job name
#SBATCH --partition=batch	                        # Partition (queue) name
#SBATCH --ntasks=16			                            # Single task job
#SBATCH --cpus-per-task=2		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBATCH --mem=128gb			                            # Total memory for job
#SBATCH --time=120:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/plu_comparative_final/err_out/%x_%j.out	# Location of standard output and error log files 
#SBATCH --error=/scratch/ac05869/plu_comparative_final/err_out/%x_%j.err		# Standard error log
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail (replace cbergman with your myid)
#SBATCH --mail-type=END,FAIL                           # Mail events (BEGIN, END, FAIL, ALL)
################################################################################
#Project: Run tree with TPS peptide sequences
################################################################################

wd='/scratch/ac05869/plu_comparative_final/TPS_evolution/TPS_tree2'

ml RAxML/8.2.13-gompi-2023b-avx2 #version 8.2.12 released by Alexandros Stamatakis on May 2018
ml OpenMPI/4.1.6-GCC-13.2.0

mpirun -np 16 raxmlHPC-HYBRID-AVX2 \
  -s TPS_clustalo_align.phy \
  -w $wd \
  -n TPS_clustalo_raxml20260109.1 \
  -m PROTGAMMAAUTO \
  -p 1234 \
  -N 1000 \
  -T 2 \
  --print-identical-sequences


#sbatch /scratch/ac05869/plu_comparative_final/tree_TPS.sh

