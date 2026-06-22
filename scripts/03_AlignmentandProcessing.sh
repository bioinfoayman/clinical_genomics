#!/bin/bash
# Reference genome download
echo "=== Downloading & Extracting hg38 Reference Genome ==="
wget -c -O refs/hg38.fa.gz "REFERENCE_URL"
gunzip refs/hg38.fa.gz

# Reference Preparation
echo "=== Indexing Reference Genome via BWA & Samtools ==="
bwa index refs/hg38.fa
samtools faidx refs/hg38.fa
gatk CreateSequenceDictionary -R refs/hg38.fa

# BWA-MEM Alignment with Read Group parameters required by GATK
echo "=== Executing Sequence Alignment ==="
bwa mem -t 6 \
  -R '@RG\tID:SRR38481741\tSM:Patient1\tPL:ILLUMINA\tLB:WXS_Lib1' \
  refs/hg38.fa \
  trimmed_files/patient_1.paired.fastq.gz \
  trimmed_files/patient_2.paired.fastq.gz \
  > results/patient_mapped.sam

# SAM to Sorted BAM conversion using multi-threading streams
echo "=== Sorting and Indexing BAM File ==="
samtools view -@ 2 -u results/patient_mapped.sam | samtools sort -@ 4 -o results/patient_sorted.bam -
samtools index results/patient_sorted.bam

# Clean up bulky raw SAM file to safeguard drive space
rm results/patient_mapped.sam
