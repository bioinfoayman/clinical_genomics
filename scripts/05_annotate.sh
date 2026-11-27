#!/bin/bash
# Annotation with ANNOVAR (not redistributed in this repo; install it separately and set ANNOVAR_DIR).
# Databases used: refGene, gnomAD exome 2.1.1, ClinVar release 2026-08-29.
set -euo pipefail

ANNOVAR_DIR=${ANNOVAR_DIR:-annovar}
IN=results/t.norm.vcf.gz
OUT=results/t_annotated

gunzip -c $IN > results/t.norm.vcf
perl $ANNOVAR_DIR/table_annovar.pl results/t.norm.vcf $ANNOVAR_DIR/humandb/ -buildver hg38 -out $OUT -remove -protocol refGene,gnomad211_exome,clinvar_20260829 -operation g,f,f -nastring . -vcfinput -polish

wc -l ${OUT}.hg38_multianno.txt
