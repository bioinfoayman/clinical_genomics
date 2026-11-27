#!/bin/bash
# Alignment, sorting and duplicate marking.
# Note: the BAM used for the reported results carries the read-group label LB:WGS_Lib1
# (a cosmetic labelling error; this exome was generated with a WXS library).
set -euo pipefail

REF=refs/hg38/hg38.fa
mkdir -p refs/hg38 results

if [ ! -f "$REF" ]; then
  echo "=== Downloading hg38 reference ==="
  wget -c -O refs/hg38/hg38.fa.gz "${REF_URL:?set REF_URL to the reference source and record it in the README}"
  gunzip refs/hg38/hg38.fa.gz
fi

echo "=== Indexing reference ==="
[ -f "$REF.bwt" ] || bwa index "$REF"
[ -f "$REF.fai" ] || samtools faidx "$REF"
[ -f "refs/hg38/hg38.dict" ] || gatk CreateSequenceDictionary -R "$REF"

echo "=== BWA-MEM alignment ==="
bwa mem -t 6 -R '@RG\tID:SRR38481741\tSM:Patient1\tPL:ILLUMINA\tLB:WXS_Lib1' "$REF" trimmed_files/patient_1.paired.fastq.gz trimmed_files/patient_2.paired.fastq.gz > results/patient_mapped.sam

echo "=== Sorting and indexing ==="
samtools view -@ 2 -u results/patient_mapped.sam | samtools sort -@ 4 -o results/patient_sorted.bam -
samtools index results/patient_sorted.bam
rm results/patient_mapped.sam

echo "=== Marking duplicates ==="
gatk MarkDuplicates -I results/patient_sorted.bam -O results/patient_dedup.bam -M results/patient_dup_metrics.txt --CREATE_INDEX true
samtools flagstat results/patient_dedup.bam > results/patient_flagstat.txt
