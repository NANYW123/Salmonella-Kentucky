#!/bin/bash
#06_Phylogenetic_analysis
##Part6 Phylogenetic analysis##

Assembly=./02_Assembly
Phylogenetic_analysis=./06_Phylogenetic_analysis

#Per-sample alignment with snippy

snippy --cpus 20 --outdir ${Phylogenetic_analysis}/$Sample_ID --ref Reference.fasta --ctgs ${Assembly}/${SampleID}/assembly.fasta

cd ${Phylogenetic_analysis}

#Core alignment generation
snippy-core --ref Reference.fasta ${Phylogenetic_analysis}/$Sample_ID 

#SNP matrix conversion
snp-sites -b -c -o phylo.aln core.full.aln

#Alignment cleaning (unusual character removal)
snippy-clean_full_aln core.full.aln > clean.full.aln

#Recombination removal with Gubbins
run_gubbins.py --threads 20 -p gubbins clean.full.aln

#Maximum likelihood phylogeny (RAxML)
raxmlHPC -f a -x 12345 -# 1000 -p 12345 -m GTRGAMMA -s core.aln -n ex -T 64