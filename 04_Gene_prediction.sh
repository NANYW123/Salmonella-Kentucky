#!/bin/bash
# 04_Gene_prediction
## Part4 Gene prediction ##

Assembly=./02_Assembly
Gene_prediction=./04_Gene_prediction

# Create directories
mkdir -p ${Gene_prediction}/{01_sample_list,02_prokka_annotation}

# Generate sample list
ls ${Assembly}/ > ${Gene_prediction}/01_sample_list/Sample_ID_list.txt

###Gene prediction

    prokka --outdir ${Gene_prediction}/02_prokka_annotation/${i}.fasta \
           --locustag ${i} \
           --prefix ${i} \
           --cpus 32 \
           --genus Salmonella \
           --force \
           ${Assembly}/${i}/assembly.fasta