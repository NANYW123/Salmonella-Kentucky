#!/bin/bash
# 02_Assembly
## Part2 Assembly: CleanData to Contigs ##

# Define variables for directories and software
Unicycler=~/bin/Unicycler
CleanData=./01_CleanData
Assembly=./02_Assembly

# Create output directory if it doesn't exist
mkdir -p $Assembly

# Define sample ID
SampleID="your_sample_name"

# Run Unicycler assembly with specified parameters
$Unicycler \
  --min_kmer_frac 0.6 \
  --max_kmer_frac 0.99 \
  --kmer_count 3 \
  --min_fasta_length 500 \
  -1 ${CleanData}/${SampleID}_clean_1.fastq.gz \
  -2 ${CleanData}/${SampleID}_clean_2.fastq.gz \
  -o ${Assembly}/${SampleID} \
  -t 10
