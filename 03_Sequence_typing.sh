#!/bin/bash
# 03_Sequence_typing
## Part3 Sequence typing ##

# Define variables for directories and software
CleanData=./01_CleanData
Assembly=./02_Assembly
Sequence_typing=./03_Sequence_typing
SeqSero2=~/bin/SeqSero2_package.py
SISTR=~/bin/SISTR
mlst=~/bin/mlst.py

# Define sample ID (should be set or passed as a parameter)
SampleID="your_sample_name"  # Replace with actual sample name

# Create output directories
mkdir -p ${Sequence_typing}/{SeqSero2_result,SISTR_result,mlst_result}

# Salmonella Serotyping by Whole Genome Sequencing using SeqSero2
echo "Running SeqSero2 for Salmonella serotyping..."
${SeqSero2} -m k -t 4 -i ${Assembly}/${SampleID}/assembly.fasta -d ${Sequence_typing}/SeqSero2_result/${SampleID}

# Salmonella in silico typing resource using SISTR
echo "Running SISTR for in silico typing..."
${SISTR} --qc -vv \
  --alleles-output ${Sequence_typing}/SISTR_result/${SampleID}_allele-results.json \
  --novel-alleles ${Sequence_typing}/SISTR_result/${SampleID}_novel-alleles.fasta \
  --cgmlst-profiles ${Sequence_typing}/SISTR_result/${SampleID}_cgmlst-profiles.csv \
  -f tab -o ${Sequence_typing}/SISTR_result/${SampleID}_sistr-output.tab \
  ${Assembly}/${SampleID}/assembly.fasta

# Multilocus sequence typing using mlst
echo "Running MLST for sequence typing..."
${mlst} -s senterica \
  -p ~/path/to/mlst_db/ \  # Replace with actual path to mlst database
  -i ${Assembly}/${SampleID}/assembly.fasta \
  -o ${Sequence_typing}/mlst_result/${SampleID}_mlst_result

echo "Sequence typing analysis completed!"