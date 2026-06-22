#!/bin/bash

echo "=== Executing Variant Discovery (GATK HaplotypeCaller) ==="
gatk HaplotypeCaller \
  -R refs/hg38.fa \
  -I results/patient_sorted.bam \
  -O results/patient_raw.vcf.gz \
  --native-pair-hmm-threads 6

# Variant Filtering using Standard GATK Hard Filters
echo "=== Applying Quality Hard Filters ==="
gatk VariantFiltration \
  -R refs/hg38.fa \
  -V results/patient_raw.vcf.gz \
  -O results/patient_filtered.vcf.gz \
  --filter-expression "QD < 2.0 || FS > 60.0 || MQ < 40.0 || SOR > 3.0" \
  --filter-name "GATK_HARD_FILTER"

# Extract only the variants that successfully passed filtration
bcftools view -f PASS results/patient_filtered.vcf.gz -Oz -o results/patient_final.vcf.gz
tabix -p vcf results/patient_final.vcf.gz

# Functional Annotation with ANNOVAR
echo "=== Running Functional Variant Annotation via ANNOVAR ==="
perl table_annovar.pl results/patient_final.vcf.gz humandb/ \
  -buildver hg38 \
  -out results/patient_annotated \
  -remove \
  -protocol refGene,gnomad211_genome,clinvar_20221231 \
  -operation g,f,f \
  -nastring . \
  -vcfinput
