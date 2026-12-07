#!/bin/bash
#SBATCH --job-name=parse                    			# Job name
#SBATCH --partition=batch		                    # Partition (queue) name
#SBATCH --ntasks=1			                            # Single task job
#SBATCH --cpus-per-task=8		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBATCH --mem=5GB			                            # Total memory for job
#SBATCH --time=72:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/apocynaceae_comparative/err_out/%x_%j.out
#SBATCH --error=/scratch/ac05869/apocynaceae_comparative/err_out/%x_%j.out
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail
#SBATCH --mail-type=END,FAIL                            # Mail events (BEGIN, END, FAIL, ALL)

ml seqtk/1.4-GCC-13.3.0
WD="/work/crblab/ac05869/apocynaceae_comparative/genomes/plob_v4"
INPUT="plob_v4.asm.fa"
INPUT2="plob_v4.hc_gene_models.repr.gff3"
INPUT3="plob_v4.hc_gene_models.repr.pep.fa"
INPUT4="plob_v4.hc_gene_models.repr.cds.fa"

cd $WD
echo "Subgenome A: $(grep -c '>' plob_v4.SGA.fa) chromosomes"
echo "Subgenome B: $(grep -c '>' plob_v4.SGB.fa) chromosomes"
# Extract subgenome A chromosome names
grep ">" $INPUT | tr -d ">" | tr " " "\n" | grep -E "^Chr[0-9]+a$" > subgenomeA_names.txt

# Extract subgenome B chromosome names
grep ">" $INPUT | tr -d ">" | tr " " "\n" | grep -E "^Chr[0-9]+b$" > subgenomeB_names.txt

# Use seqtk to pull out the sequences
seqtk subseq $INPUT subgenomeA_names.txt > plob_v4.SGA.fa
seqtk subseq $INPUT subgenomeB_names.txt > plob_v4.SGB.fa

echo "Done!"

echo "Gene models"
grep ">" $INPUT3 | tr -d ">" | tr " " "\n" | grep "aG" > subgenomeA_genemodel_names.txt
grep ">" $INPUT3 | tr -d ">" | tr " " "\n" | grep "bG" > subgenomeB_genemodel_names.txt

# Use seqtk to pull out the sequences
seqtk subseq $INPUT3 subgenomeA_genemodel_names.txt > plob_v4.SGA.hc_gene_models.repr.pep.fa
seqtk subseq $INPUT3 subgenomeB_genemodel_names.txt > plob_v4.SGB.hc_gene_models.repr.pep.fa
seqtk subseq $INPUT4 subgenomeA_genemodel_names.txt > plob_v4.SGA.hc_gene_models.repr.cds.fa
seqtk subseq $INPUT4 subgenomeB_genemodel_names.txt > plob_v4.SGB.hc_gene_models.repr.cds.fa

echo "Done!"

echo "Keep header lines plus subgenome A and B chromosomes for gff"

grep "^#" $INPUT2 > plob_v4.SGA.hc_gene_models.repr.gff3
grep -E "^Chr[0-9]+a\s" $INPUT2 >> plob_v4.SGA.hc_gene_models.repr.gff3
grep "^#" $INPUT2 > plob_v4.SGB.hc_gene_models.repr.gff3
grep -E "^Chr[0-9]+b\s" $INPUT2 >> plob_v4.SGB.hc_gene_models.repr.gff3

echo "Done!"

echo "Plumeria rubra"
WD="/work/crblab/ac05869/apocynaceae_comparative/genomes/plru_v2"
INPUT="plru_v2.asm.fa"
INPUT2="plru_v2.hc_gene_models.repr.gff3"
INPUT3="plru_v2.hc_gene_models.repr.pep.fa"
INPUT4="plru_v2.hc_gene_models.repr.cds.fa"

cd $WD
echo "Haplotype A: $(grep -c '>' plru_v2.hapA.fa) chromosomes"
echo "Haplotype B: $(grep -c '>' plru_v2.hapB.fa) chromosomes"
grep ">" $INPUT | tr -d ">" | tr " " "\n" | grep -E "^Chr[0-9]+a$" > haplotypeA_names.txt
grep ">" $INPUT | tr -d ">" | tr " " "\n" | grep -E "^Chr[0-9]+b$" > haplotypeB_names.txt
seqtk subseq $INPUT haplotypeA_names.txt > plru_v2.hapA.fa
seqtk subseq $INPUT haplotypeB_names.txt > plru_v2.hapB.fa

echo "Done!"

echo "Gene models"
grep ">" $INPUT3 | tr -d ">" | tr " " "\n" | grep "aG" > haplotypeA_genemodel_names.txt
grep ">" $INPUT3 | tr -d ">" | tr " " "\n" | grep "bG" > haplotypeB_genemodel_names.txt

# Use seqtk to pull out the sequences
seqtk subseq $INPUT3 haplotypeA_genemodel_names.txt > plru_v2.hapA.hc_gene_models.repr.pep.fa
seqtk subseq $INPUT3 haplotypeB_genemodel_names.txt > plru_v2.hapB.hc_gene_models.repr.pep.fa
seqtk subseq $INPUT4 haplotypeA_genemodel_names.txt > plru_v2.hapA.hc_gene_models.repr.cds.fa
seqtk subseq $INPUT4 haplotypeB_genemodel_names.txt > plru_v2.hapB.hc_gene_models.repr.cds.fa

echo "Done!"
echo "Keep header lines plus subgenome A and B chromosomes for gff"

grep "^#" $INPUT2 > plob_v4.SGA.hc_gene_models.repr.gff3
grep -E "^Chr[0-9]+a\s" $INPUT2 >> plru_v2.hapA.hc_gene_models.repr.gff3
grep "^#" $INPUT2 > plob_v4.SGB.hc_gene_models.repr.gff3
grep -E "^Chr[0-9]+b\s" $INPUT2 >> plru_v2.hapB.hc_gene_models.repr.gff3
echo "Done!"
