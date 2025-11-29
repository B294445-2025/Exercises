#!/bin/bash
# MyFirstPipeline.sh
# Author: Bxxxxxx-2025
# RNAseq pipeline for Trypanosoma congolense RNAi experiment

# === VARIABLES ===
WORKDIR="/localdisk/data/BPSM/MyFirstPipeline"
FASTQDIR="$WORKDIR/fastq"
GENOMEDIR="$WORKDIR/Tcongo_genome"
BEDFILE="$WORKDIR/TriTrypDB-46_TcongolenseIL3000_2019.bed"
THREADS=4

cd "$WORKDIR" || exit
mkdir -p QC Reports Alignments Counts Results

# QC #1: Run FastQC on all .fq.gz files

for fq in $FASTQDIR/*.fq.gz; do

    fastqc -t $THREADS -o QC "$fq"

done

# Create index (only once)
bowtie2-build $GENOMEDIR/Tcongo_genome.fasta $GENOMEDIR/Tcongo_genome_index


