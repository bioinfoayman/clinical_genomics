#!/bin/bash

# Download raw sequencing reads (Add your actual URLs here)
echo "=== Fetching Raw Reads ==="
wget -c -O raw_files/patient_R1.fastq.gz "URL_1"
wget -c -O raw_files/patient_R2.fastq.gz "URL_2"

# Initial Quality Control
echo "=== Running Initial FastQC ==="
fastqc raw_files/*.fastq.gz -t 6 -o results/

# Adapter and Quality Trimming via Trimmomatic
echo "=== Trimming Adapters & Low-Quality Bases ==="
java -jar /path_to/trimmomatic-0.39.jar PE -threads 6 -phred33 \
  raw_files/patient_R1.fastq.gz raw_files/patient_R2.fastq.gz \
  trimmed_files/patient_1.paired.fastq.gz trimmed_files/patient_1.unpaired.fastq.gz \
  trimmed_files/patient_2.paired.fastq.gz trimmed_files/patient_2.unpaired.fastq.gz \
  LEADING:3 TRAILING:3 SLIDINGWINDOW:4:15

# Clean up unneeded unpaired files to save storage
rm trimmed_files/*unpaired.fastq.gz

# Post-trim Quality Control Evaluation
echo "=== Running Post-Trim FastQC ==="
fastqc trimmed_files/*.paired.fastq.gz -t 6 -o results/
