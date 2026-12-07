#!/bin/bash
#SBATCH --job-name=plantismash	                    # Job name
#SBATCH --partition=batch		                        # Partition (queue) name
#SBATCH --ntasks=1			                            # Single task job
#SBATCH --cpus-per-task=16		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBTACH --array=1-8				# Array element range from 0 to 1, i.e. 2 element jobs
#SBATCH --mem=50gb			                            # Total memory for job
#SBATCH --time=48:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/Plumeria/err_out/%x_%j.out			# Location of standard output and error log files (replace cbergman with your myid)
#SBATCH --error=/scratch/ac05869/Plumeria/err_out/%x_%j.err			# Location of standard output and error log files (replace cbergman with your myid)
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail (replace cbergman with your myid)
#SBATCH --mail-type=END,FAIL                            # Mail events (BEGIN, END, FAIL, ALL)
GENOME=`head -n ${SLURM_ARRAY_TASK_ID} ${INFILE} | cut -f 1 | tail -n 1`

eval "$(conda shell.bash hook)"
conda activate plantismash


WD='/scratch/ac05869/Plumeria/plantismash/'
IN='/scratch/ac05869/Plumeria/plantismash/genomes'
OUT='/scratch/ac05869/Plumeria/plantismash/results'

cd $WD
[ -d $OUT ] || mkdir -p $OUT 
[ -d $OUT/$GENOME ] || mkdir -p $OUT/$GENOME
[ -d $OUT/${GENOME}_KnownClusters ] || mkdir -p $OUT/${GENOME}_KnownClusters

#python ~/plantismash/run_antismash.py -h

python ~/plantismash/run_antismash.py --cpus $SLURM_CPUS_PER_TASK --verbose --debug --statusfile $OUT/${GENOME}_status.txt --limit -1 --taxon plants --outputfolder ${OUT}/${GENOME} --use_phase --gff ${IN}/${GENOME}/${GENOME}.gff ${IN}/${GENOME}/${GENOME}.fa 

python ~/plantismash/run_antismash.py --cpus $SLURM_CPUS_PER_TASK --knownclusterblast --verbose --debug --statusfile $OUT/${GENOME}_KnownClusters_status.txt --limit -1 --taxon plants --outputfolder ${OUT}/${GENOME}_KnownClusters --use_phase --gff ${IN}/${GENOME}/${GENOME}.gff ${IN}/${GENOME}/${GENOME}.fa 

#sbatch --array 1-8 --export=INFILE=/scratch/ac05869/Plumeria/plantismash/infile_genomes.txt ~/NIH/Plumeria_genomes/run_plantismash.sh
