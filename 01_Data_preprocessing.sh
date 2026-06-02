#!/bin/bash
# 01_Data_preprocessing
## Part1 QC: Rawdata to CleanData ##

fastp=~/bin/fastp
RawData=./00_RawData
CleanData=./01_CleanData

# Only create output directory
mkdir -p $CleanData

# Define sample ID
SampleID="your_sample_name"

# No need to change directory, use relative paths
$fastp -i ${RawData}/${SampleID}_1.fastq.gz \
       -o ${CleanData}/${SampleID}_clean_1.fastq.gz \
       -I ${RawData}/${SampleID}_2.fastq.gz \
       -O ${CleanData}/${SampleID}_clean_2.fastq.gz \
       -h ${CleanData}/${SampleID}.filt.html \
       -j ${CleanData}/${SampleID}.filt.json \
       --cut_tail -W 4 -M 20 -n 5 -c -l 50 -w 3
