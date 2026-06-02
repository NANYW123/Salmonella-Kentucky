##### Emergence and stepwise evolution of highly drug-resistant Salmonella Kentucky ST198 lineages in China.

This directory contains scripts related to the manuscript "Emergence and stepwise evolution of highly drug-resistant Salmonella Kentucky ST198 lineages in China".
Before running, you must ensure that all required softwares and databases are installed successfully.

###### How to Reference?  
If you have used this script in your research, please use the following link for references to our script: https://github.com/NANYW123/Salmonella-Kentucky.
Please also cite the corresponding software.

### Software and database installation

Most of the softwares can be installed through [conda](https://www.anaconda.com/products/individual). The installation method refer to the manual of each software. The following published software is used in our script.
The name, version and availablity of the software are as follows:  

|Software|Availability|
|:--------|:-----------|
|fastp (v0.23.4) | https://github.com/OpenGene/fastp|
|Unicycler (v0.4.8) | https://github.com/rrwick/Unicycler|
|Prokka (v1.14.5) | https://github.com/tseemann/prokka|
|SeqSero2 (v1.3.1) | https://github.com/denglab/SeqSero2|
|SISTR (v1.1.2) | https://github.com/phac-nml/sistr_cmd|
|MLST (v2.22.0) | https://bitbucket.org/genomicepidemiology/mlst/src/master/|
|ABRicate (v1.0.1) | https://github.com/tseemann/abricate|
|PlasmidFinder (v2.1) | https://bitbucket.org/genomicepidemiology/plasmidfinder/src/master/|
|ResFinder (v4.1) | https://bitbucket.org/genomicepidemiology/resfinder/src/master/|
|PointFinder (v4.1 ) | https://bitbucket.org/genomicepidemiology/pointfinder_db/src/master/|
|SPIFinder (v2.0) | https://bitbucket.org/genomicepidemiology/spifinder/src/master/|
|MobileElementFinder (v1.0.5) | https://bitbucket.org/mhkj/mge_finder/src/master/|
|ImageGP platform | (http://www.ehbio.com/ImageGP/)
|Snippy (v4.7.0) | https://github.com/tseemann/snippy|
|Gubbins (v3.4) | https://github.com/nickjcroucher/gubbins|
|SNP-sites (v2.5.1) | https://github.com/sanger-pathogens/snp-sites|
|RAxML (v8.2.12) | https://github.com/stamatak/standard-RAxML|
|GrapeTree (v1.5.0) | https://github.com/achtman-lab/GrapeTree|
|BLAST (v2.10.1+) | https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/LATEST/|
|Gephi (v0.10.1) | https://github.com/gephi/gephi|

### Note: The version are only the version used in the paper, most of database are constantly updated.

### OVERVIEW OF PIPELINE

The scripts of whole-genome sequencing analysis are placed in the "[Pipeline](https://github.com/NANYW123/Salmonella-Kentucky)" directory. There are six steps in the pipeline.

#### Part1: 01_Data_preprocessing.sh

Whole-genome sequencing data pre-processing: adapters and low-quality regions (read trimming) read removal, generating high-quality sequences. 

#### Part2: 02_Assembly.sh

Whole-genome sequencing and sequence assembly: Assemble short reads into long contigs.

#### Part3: 03_Sequence_typing.sh

A total of three scripts in this module, including serovar prediction, and multilocus sequence typing (MLST version 2.22.0).
Salmonella serovars were predicted using the SeqSero2 version 1.3.1 (Salmonella Serotyping by Whole Genome Sequencing) and SISTR version 1.1.2 (Salmonella in silico typing resource), and sequence types (STs) were used to determine.

#### Part4: 04_Gene_prediction.sh 

Annotation of genome sequences was performed, and the number of contigs and protein-coding sequences (CDSs) of each isolate were summarized.

#### Part5: 05_Function_annotation.sh

The acquired antimicrobial resistance genes and antimicrobial resistance associated with genomic point mutations, virulence factors, Salmonella Pathogenic Islands, mobile genetic elements, plasmid replicon types annotation were performed by aligning the genome sequence to ResFinder, PointFinder, VFDB, SPIFinder, MobileElementFinder and PlasmidFinder databases.

#### Part6: 06_Phylogenetic_analysis.sh

Population structure analysis based on single nucleotide polymorphisms (SNPs) was performed on strains of the same serotype to infer the population relationships among strains from different sources.

### Statistical analysis and visualization

Multiple comparisons were performed by the Kruskal-Wallis test and Mann Whitney U test (unpaired t-test) using GraphPad Prism version 9.0. Interactions between the sampling period, host, serovar, and geographic regions were used to identify specific dynamics. Heatmaps were plotted using the ImageGP platform. The minimum spanning tree of multi-locus STs was generated using GrapeTree v1.5.0. 

## Limitations
 
This workflow was designed specifically for "Emergence and stepwise evolution of highly drug-resistant Salmonella Kentucky ST198 lineages in China"; editing and revisions might be required before applying to other projects.