#!/bin/bash
# Variant calling restricted to coding targets, separate SNP/indel hard filters, normalisation.
set -euo pipefail

REF=refs/hg38/hg38.fa
BAM=results/patient_dedup.bam
TARGETS=refs/targets/cds_pad100.primary.bed   # GENCODE v50 CDS +/-100 bp, primary chromosomes (proxy for the unnamed capture kit)
[ -f "$TARGETS" ] || { echo "Target BED missing: $TARGETS"; exit 1; }

echo "=== HaplotypeCaller (targets only) ==="
gatk HaplotypeCaller -R $REF -I $BAM -L $TARGETS -O results/patient_targets.raw.vcf.gz --native-pair-hmm-threads 4

echo "=== Splitting SNPs and indels ==="
gatk SelectVariants -R $REF -V results/patient_targets.raw.vcf.gz --select-type-to-include SNP -O results/t.snp.vcf.gz
gatk SelectVariants -R $REF -V results/patient_targets.raw.vcf.gz --select-type-to-include INDEL -O results/t.indel.vcf.gz

echo "=== Hard filters (GATK-recommended starting thresholds) ==="
gatk VariantFiltration -R $REF -V results/t.snp.vcf.gz -O results/t.snp.f.vcf.gz \
  --filter-name QD2 --filter-expression 'QD < 2.0' \
  --filter-name QUAL30 --filter-expression 'QUAL < 30.0' \
  --filter-name SOR3 --filter-expression 'SOR > 3.0' \
  --filter-name FS60 --filter-expression 'FS > 60.0' \
  --filter-name MQ40 --filter-expression 'MQ < 40.0' \
  --filter-name MQRS --filter-expression 'MQRankSum < -12.5' \
  --filter-name RPRS --filter-expression 'ReadPosRankSum < -8.0'
gatk VariantFiltration -R $REF -V results/t.indel.vcf.gz -O results/t.indel.f.vcf.gz \
  --filter-name QD2 --filter-expression 'QD < 2.0' \
  --filter-name QUAL30 --filter-expression 'QUAL < 30.0' \
  --filter-name FS200 --filter-expression 'FS > 200.0' \
  --filter-name RPRS --filter-expression 'ReadPosRankSum < -20.0'

echo "=== Merge, keep PASS, normalise ==="
gatk MergeVcfs -I results/t.snp.f.vcf.gz -I results/t.indel.f.vcf.gz -O results/t.filtered.vcf.gz
bcftools view -f PASS results/t.filtered.vcf.gz -Oz -o results/t.pass.vcf.gz
bcftools norm -m -any -f $REF results/t.pass.vcf.gz -Oz -o results/t.norm.vcf.gz
bcftools index -t results/t.norm.vcf.gz
bcftools stats results/t.norm.vcf.gz > results/t.norm.stats.txt
