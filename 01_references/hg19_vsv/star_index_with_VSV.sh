#!/bin/sh
#PBS -N star_v19sjdb_ercc_fluidigm_spikeins
#PBS -o star_v19sjdb_ercc_fluidigm_spikeins.out
#PBS -e star_v19sjdb_ercc_fluidigm_spikeins.err
#PBS -V
#PBS -l walltime=4:00:00
#PBS -l nodes=1:ppn=16
#PBS -A yeo-group
#PBS -q home

# Go to the directory from which the script was called
cd $PBS_O_WORKDIR
STAR --runMode genomeGenerate \
--genomeDir star_index_with_VSV_2.4.0 \
--genomeFastaFiles hg19_and_vsv.fa \
--runThreadN 16 \
--sjdbGTFfile gencode/v19/gencode.v19.annotation.gtf \
--sjdbOverhang 100

