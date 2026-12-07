#!/bin/bash
#SBATCH --job-name=TPS_all	                    # Job name
#SBATCH --partition=batch		                        # Partition (queue) name
#SBATCH --ntasks=1			                            # Single task job
#SBATCH --cpus-per-task=8		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBTACH --array=1-12
#SBATCH --mem=120gb			                            # Total memory for job
#SBATCH --time=12:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/plu_comparative_final/err_out/%x_%j.out	# Location of standard output and error log files 
#SBATCH --error=/scratch/ac05869/plu_comparative_final/err_out/%x_%j.err		# Standard error log
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail (replace cbergman with your myid)
#SBATCH --mail-type=END,FAIL                            # Mail events (BEGIN, END, FAIL, ALL)
################################################################################
#Project: blast TPS in plumeria and related species
################################################################################

LIB=`head -n ${SLURM_ARRAY_TASK_ID} ${INFILE} | cut -f 1 | tail -n 1`

#set output directory and input file variables
OUTDIR="/scratch/ac05869/plu_comparative_final/TPS_evolution/blast_out"
OUTDIR2="/scratch/ac05869/plu_comparative_final/TPS_evolution/TPS_genes"

DB="/scratch/ac05869/plu_comparative_final/TPS_evolution/pep_db"
QUERY="/scratch/ac05869/plu_comparative_final/TPS_evolution/TPS_query/uniprotkb_all_TPS_fam.fa"
#if directory doesn't exist, create it
[ -d $OUTDIR ] || mkdir -p $OUTDIR 
[ -d $OUTDIR2 ] || mkdir -p $OUTDIR2 
[ -d $DB ] || mkdir -p $DB 

#cp /scratch/ac05869/plu_comparative_final/genomes/repr_pep/*.fa $DB
cd $DB

# load blast module and make database
ml BLAST+/2.14.1-gompi-2023a
ml SeqKit/2.9.0

makeblastdb -in $DB/${LIB}.pep.fa -parse_seqids -dbtype prot

# run blast against local copy of NCBI nucleotide database
blastp -num_threads 8 \
       -query $QUERY \
       -db $DB/${LIB}.pep.fa \
       -evalue 1E-5 \
       -outfmt 6 \
       -out $OUTDIR/${LIB}_TPS.tsv

awk '{print $2}' $OUTDIR/${LIB}_TPS.tsv | sort -u > $OUTDIR/${LIB}_unique_TPS.txt
seqkit grep -f $OUTDIR/${LIB}_unique_TPS.txt $DB/${LIB}.pep.fa | seqkit seq --min-len 350 > $OUTDIR/${LIB}_350bp_TPS.pep.fa
seqkit seq $OUTDIR/${LIB}_350bp_TPS.pep.fa -n -i > $OUTDIR2/${LIB}_unique_350bp_TPS.txt

#extract cds.fa
seqkit grep -f $OUTDIR2/${LIB}_unique_350bp_TPS.txt ../repr_cds/${LIB}.cds.fa | seqkit seq --min-len 350 > ../TPS_cds/${LIB}_350bp_TPS.cds.fa

## Split Plumeria genes by haplotype


# #Bedfile of all TPS genes in Plumeria
# awk -F '\t' -v idfile="$OUTDIR2/Pobtusa_A_repr_hc_pep_unique_350bp_TPS.txt" '
# BEGIN {
#     OFS = "\t"  # Set output field separator to tab
#     while ((getline < idfile) > 0)
#         ids[$1] = 1
# }
# $3 == "gene" {
#     # Extract gene ID from the 9th column (format: ID=...;)
#     match($9, /ID=([^;]+)/, m)
#     gene_id = m[1]
# 
#     if (gene_id in ids) {
#         print $1, $4, $5, gene_id
#     }
# }' /scratch/ac05869/plu_comparative_final/genomes/Pobtusa_A/Pobtusa_A_repr_hc_genes.gff > $OUTDIR2/Pobtusa_A_TPS_bed.txt
# 
# awk -F '\t' -v idfile="$OUTDIR2/Pobtusa_B_repr_hc_pep_unique_350bp_TPS.txt" '
# BEGIN {
#     OFS = "\t"  # Set output field separator to tab
#     while ((getline < idfile) > 0)
#         ids[$1] = 1
# }
# $3 == "gene" {
#     # Extract gene ID from the 9th column (format: ID=...;)
#     match($9, /ID=([^;]+)/, m)
#     gene_id = m[1]
# 
#     if (gene_id in ids) {
#         print $1, $4, $5, gene_id
#     }
# }' /scratch/ac05869/plu_comparative_final/genomes/Pobtusa_B/Pobtusa_B_repr_hc_genes.gff > $OUTDIR2/Pobtusa_B_TPS_bed.txt



#sbatch --array 1-12 --export=INFILE=/scratch/ac05869/plu_comparative_final/TPS_evolution/species_ids.txt /scratch/ac05869/plu_comparative_final/TPS_blast.sh