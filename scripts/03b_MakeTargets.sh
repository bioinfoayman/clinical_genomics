#!/bin/bash
# Build the proxy target BED: GENCODE v50 CDS, primary chromosomes, merged, +/-100 bp.
# Used because the capture kit for this run is not named in the SRA record.
set -euo pipefail

mkdir -p refs/targets
cd refs/targets
GTF=gencode.v50.annotation.gtf.gz

if [ ! -f "$GTF" ] || ! gzip -t "$GTF" 2>/dev/null; then
  wget -c https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/release_50/$GTF
  gzip -t "$GTF"
fi

cut -f1,2 ../hg38/hg38.fa.fai > hg38.genome
zcat "$GTF" | awk 'BEGIN{OFS="\t"} $3=="CDS" && $1 ~ /^chr([0-9]+|X|Y)$/ {print $1,$4-1,$5}' | sort -k1,1 -k2,2n | bedtools merge -i - | bedtools slop -i - -g hg38.genome -b 100 | sort -k1,1 -k2,2n | bedtools merge -i - > cds_pad100.primary.bed

wc -l cds_pad100.primary.bed
awk '{s+=$3-$2} END{print s/1e6 " Mb"}' cds_pad100.primary.bed
