#!/bin/bash
# Build the typed table, convert the ANNOVAR output, and load it into MySQL (database: clinical_genomics).
set -euo pipefail

DB=clinical_genomics
MYSQL="mysql --local-infile=1 -u ${DB_USER:-root} -p"

python3 scripts/make_load_table.py
$MYSQL $DB < sql/schema.sql
$MYSQL $DB -e "SET GLOBAL local_infile=1; TRUNCATE TABLE exome_variants; LOAD DATA LOCAL INFILE '$PWD/results/exome_variants_load.tsv' INTO TABLE exome_variants FIELDS TERMINATED BY '\t' LINES TERMINATED BY '\n' (chr,start_pos,end_pos,ref,alt,func,gene,exonic_func,aachange,af,af_popmax,clnsig,clnrevstat,clndn,gt,dp,gq,ab,qual); SELECT COUNT(*) FROM exome_variants;"
