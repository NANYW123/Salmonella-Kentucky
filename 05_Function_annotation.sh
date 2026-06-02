#!/bin/bash
# 05_Function
##Part5 Functional annotation##

Assembly=./02_Assembly
Function=./05_Function
ResFinder=~/bin/run_resfinder.py
abricate=~/bin/abricate
SPIFinder=~/bin/spifinder.py
MobileElementFinder=~/bin/mefinder
PlasmidFinder=~/bin/plasmidfinder.py
blastp=~/bin/blastp

mkdir 05_Function
cd 05_Function
mkdir ResFinder_result PointFinder_result VFDB_result SPIFinder_result MobileElementFinder_result PlasmidFinder_result

#ResFinder

python3 run_resfinder.py -ifa ${name} -s 'salmonella' -l 0.9 -t 0.95 --acquired --point -o ${name%.fasta}_result

#VFDB
abricate --db salmonella ${name} > ../${name}.tab

#SPIFinder
python spifinder.py -i ${name} -l 0.6 -t 0.95 -p $path/spifinder_db -o . -x 

#MobileElementFinder
mefinder find --min-coverage 0.9 -c ${name} -g ${name%.fasta}

#PlasmidFinder
python plasmidfinder.py -i ${name} -l 0.6 -t 0.9 -p $path/plasmidfinder_db -o . -x
 