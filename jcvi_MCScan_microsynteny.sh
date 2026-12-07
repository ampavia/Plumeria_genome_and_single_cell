#!/bin/bash
#SBATCH --job-name=mcscan_micro                   # Job name
#SBATCH --partition=batch		                        # Partition (queue) name
#SBATCH --ntasks=1			                            # Single task job
#SBATCH --cpus-per-task=8		                        # Number of cores per task - match this to the num_threads used by BLAST
#SBATCH --mem=20G		                            # Total memory for job
#SBATCH --time=72:00:00  		                        # Time limit hrs:min:sec
#SBATCH --output=/scratch/ac05869/err_out/%x_%j.out	# Location of standard output and error log files (replace cbergman with your myid)
#SBATCH --error=/scratch/ac05869/err_out/%x_%j.err		# Standard error log, e.g., testBowtie2_12345.err
#SBATCH --mail-user=ac05869@uga.edu                    # Where to send mail (replace cbergman with your myid)
#SBATCH --mail-type=END,FAIL                            # Mail events (BEGIN, END, FAIL, ALL)

eval "$(conda shell.bash hook)"

conda activate jcvi #jcvi 1.6.5.dev1+g9b7af7f0c

cd /scratch/ac05869/Plumeria/jcvi_MCScan

## What if we want to look at local synteny? Local synteny mostly focuses on gene-level, showing matching regions along with aligned gene models.
## For this, we'll need to compute the layout for the gene-level matchings:

python -m jcvi.compara.synteny mcscan Croseus.bed Croseus.Plumeria_SW_SGA.lifted.anchors --iter=2 -o ../jcvi_microsynteny/Croseus.Plumeria_SW_SGA.i2.blocks

##we'll need a layout file just like in the macro-synteny plots.
##  Make a blocks.layout file selecting only the blocks you want from Croseus.Plumeria_SW_SGA.i2.blocks

##With command below, we can generate a local synteny plot:

python -m jcvi.formats.bed merge Croseus.bed Plumeria_SW_SGA.bed -o ../jcvi_microsynteny/Croseus_Plumeria_SW_SGA.bed
python -m jcvi.graphics.synteny ../jcvi_microsynteny/blocks ../jcvi_microsynteny/Croseus_Plumeria_SW_SGA.bed ../jcvi_microsynteny/blocks.layout --genelabelrotation=40 --genelabelsize=4 --genelabels=CRO_03G032350.1,CRO_03G032330.1,CRO_03G032340.1 --glyphcolor=orthogroup --glyphstyle=arrow --scalebar --outputprefix ../jcvi_microsynteny/Croseus_Plumeria_SW_SGA-labs --format=pdf
python -m jcvi.graphics.synteny ../jcvi_microsynteny/blocks ../jcvi_microsynteny/Croseus_Plumeria_SW_SGA.bed ../jcvi_microsynteny/blocks.layout --glyphcolor=orthogroup --glyphstyle=arrow --scalebar --outputprefix ../jcvi_microsynteny/Croseus_Plumeria_SW_SGA-nolabs --format=svg

# Make another layer of synteny, with Plumeria SGB and both rubra subgenomes. It would be nice to have a single 'reference', let's pick C.roseus for example, and align all Plumeria separately to Croseus

python -m jcvi.compara.catalog ortholog Croseus Plumeria_SW_SGA --cscore=.99 --no_strip_names
python -m jcvi.compara.catalog ortholog Croseus Plumeria_SW_SGB --cscore=.99 --no_strip_names
python -m jcvi.compara.catalog ortholog Croseus Prubra_hap1 --cscore=.99 --no_strip_names
python -m jcvi.compara.catalog ortholog Croseus Prubra_hap2 --cscore=.99 --no_strip_names

python -m jcvi.compara.synteny mcscan Croseus.bed Croseus.Plumeria_SW_SGA.lifted.anchors --iter=2 -o ../jcvi_microsynteny/Croseus.Plumeria_SW_SGA.i2.blocks
python -m jcvi.compara.synteny mcscan Croseus.bed Croseus.Plumeria_SW_SGB.lifted.anchors --iter=2 -o ../jcvi_microsynteny/Croseus.Plumeria_SW_SGB.i2.blocks
python -m jcvi.compara.synteny mcscan Croseus.bed Croseus.Prubra_hap1.lifted.anchors --iter=2 -o ../jcvi_microsynteny/Croseus.Prubra_hap1.i2.blocks
python -m jcvi.compara.synteny mcscan Croseus.bed Croseus.Prubra_hap2.lifted.anchors --iter=2 -o ../jcvi_microsynteny/Croseus.Prubra_hap2.i2.blocks

## Make new blocks.layout file will all the blocks and Croseus as the reference
cd ../jcvi_microsynteny/
python -m jcvi.formats.base join Croseus.Plumeria_SW_SGA.i2.blocks Croseus.Plumeria_SW_SGB.i2.blocks --column 0 --noheader | cut -f1,2,3,5,6 > Cros.SWA.SWB.blocks
python -m jcvi.formats.base join Croseus.Prubra_hap1.i2.blocks Croseus.Prubra_hap2.i2.blocks --column 0 --noheader | cut -f1,2,3,5,6 > Cros.RubraA.RubraB.blocks
python -m jcvi.formats.base join Cros.SWA.SWB.blocks Cros.RubraA.RubraB.blocks --column 0 --noheader | cut -f1,2,3,4,5,7,8,9,10 > Cros.SWA.SWB.RubraA.RubraB.blocks

# Now that I've combined the blocks, pick out the region corresonding to the BGC of interest again and make blocks2.layout
##With command below, we can generate a local synteny plot:
cd /scratch/ac05869/Plumeria/jcvi_MCScan
python -m jcvi.formats.bed merge Croseus.bed Plumeria_SW_SGA.bed Plumeria_SW_SGB.bed Prubra_hap1.bed Prubra_hap2.bed -o ../jcvi_microsynteny/Cros.SWA.SWB.RubraA.RubraB.bed
python -m jcvi.graphics.synteny ../jcvi_microsynteny/blocks2 ../jcvi_microsynteny/Cros.SWA.SWB.RubraA.RubraB.bed ../jcvi_microsynteny/blocks2.layout --genelabelrotation=90 --genelabelsize=4 --genelabels=CRO_03G032350.1,CRO_03G032330.1,CRO_03G032340.1,Pluru.v2.16aG002560.1,Pluru.v2.16aG002600.1 --glyphcolor=orthogroup --glyphstyle=arrow --scalebar --outputprefix ../jcvi_microsynteny/Croseus_all_plu-labs --format=pdf --figsize=8x6
python -m jcvi.graphics.synteny ../jcvi_microsynteny/blocks2 ../jcvi_microsynteny/Cros.SWA.SWB.RubraA.RubraB.bed ../jcvi_microsynteny/blocks2.layout --genelabelrotation=40 --genelabelsize=4 --genelabels=CRO_03G032350.1,CRO_03G032330.1,CRO_03G032340.1,Pluru.v2.16aG002560.1,Pluru.v2.16aG002600.1 --glyphcolor=orthogroup --glyphstyle=arrow --scalebar --outputprefix ../jcvi_microsynteny/Croseus_all_plu-labs --format=svg --figsize=8x6
python -m jcvi.graphics.synteny ../jcvi_microsynteny/blocks2 ../jcvi_microsynteny/Cros.SWA.SWB.RubraA.RubraB.bed ../jcvi_microsynteny/blocks2.layout --glyphcolor=orthogroup --glyphstyle=arrow --scalebar --outputprefix ../jcvi_microsynteny/Croseus_all_plu-nolabs --format=svg --figsize=8x6



#### what if I wanted to show all the plumeria synteny? Can't do this because the many to many comparisons are too complicated
python -m jcvi.compara.catalog ortholog Plumeria_SW_SGA Plumeria_SW_SGA --cscore=.99 --no_strip_names
python -m jcvi.compara.catalog ortholog Plumeria_SW_SGA Croseus --cscore=.99 --no_strip_names
python -m jcvi.compara.catalog ortholog Plumeria_SW_SGA Plumeria_SW_SGB --cscore=.99 --no_strip_names
python -m jcvi.compara.catalog ortholog Plumeria_SW_SGA Prubra_hap1 --cscore=.99 --no_strip_names
python -m jcvi.compara.catalog ortholog Plumeria_SW_SGA Prubra_hap2 --cscore=.99 --no_strip_names

python -m jcvi.compara.synteny mcscan Plumeria_SW_SGA.bed Plumeria_SW_SGA.Croseus.lifted.anchors --iter=1 -o ../jcvi_microsynteny/Plumeria_SW_SGA.Croseus.i1.blocks
python -m jcvi.compara.synteny mcscan Plumeria_SW_SGA.bed Plumeria_SW_SGA.Plumeria_SW_SGA.lifted.anchors --iter=4 -o ../jcvi_microsynteny/Plumeria_SW_SGA.Plumeria_SW_SGA.i4.blocks
python -m jcvi.compara.synteny mcscan Plumeria_SW_SGA.bed Plumeria_SW_SGA.Plumeria_SW_SGB.lifted.anchors --iter=2 -o ../jcvi_microsynteny/Plumeria_SW_SGA.Plumeria_SW_SGB.i2.blocks
python -m jcvi.compara.synteny mcscan Plumeria_SW_SGB.bed Plumeria_SW_SGB.Plumeria_SW_SGA.lifted.anchors --iter=2 -o ../jcvi_microsynteny/Plumeria_SW_SGB.Plumeria_SW_SGA.i2.blocks

python -m jcvi.compara.synteny mcscan Plumeria_SW_SGA.bed Plumeria_SW_SGA.Prubra_hap1.lifted.anchors --iter=2 -o ../jcvi_microsynteny/Plumeria_SW_SGA.Prubra_hap1.i2.blocks
python -m jcvi.compara.synteny mcscan Plumeria_SW_SGA.bed Plumeria_SW_SGA.Prubra_hap2.lifted.anchors --iter=2 -o ../jcvi_microsynteny/Plumeria_SW_SGA.Prubra_hap2.i2.blocks

## Make new blocks.layout file will all the blocks and Plumeria SWA as the reference, then each plumeria as a reference to the others
cd ../jcvi_microsynteny/
python -m jcvi.formats.base join Plumeria_SW_SGA.Croseus.i1.blocks Plumeria_SW_SGB.Plumeria_SW_SGA.i2.blocks --column 0,1 --noheader | cut -f1,2,4,5 > SWA.Cro.SWA.i2.blocks
python -m jcvi.formats.base join SWA.Cro.SWA.i2.blocks Plumeria_SW_SGA.Plumeria_SW_SGB.i2.blocks --column 0 --noheader | cut -f1,2,4,6,7 > SWA.Cro.SWA.SWB.blocks

python -m jcvi.formats.base join SWA.Cro.SWA.SWB.blocks Plumeria_SW_SGA.Prubra_hap1.i2.blocks --column 0 --noheader | cut -f1,2,3,5,6 > Cros.SWA.SWB.RubraA.blocks
python -m jcvi.formats.base join Cros.SWA.SWB.RubraA.blocks Plumeria_SW_SGA.Prubra_hap2.i2.blocks --column 0 --noheader | cut -f1,2,3,5,6 > Cros.RubraA.RubraB.blocks
python -m jcvi.formats.base join Cros.SWA.SWB.blocks Cros.RubraA.RubraB.blocks --column 0 --noheader | cut -f1,2,3,4,5,7,8,9,10 > Cros.SWA.SWB.RubraA.RubraB.blocks

## Make new blocks.layout file will all the blocks and chr2's to 2, and chr16's to 16's



