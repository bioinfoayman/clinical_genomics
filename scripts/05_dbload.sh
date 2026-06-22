#!/bin/bash

echo "=== Loading ANNOVAR Annotations into Indexed Relational Database ==="

csvsql --db mysql://root:password@localhost/clinical_genomics \
  --insert -t --tables patient_variants \
  results/patient_annotated.hg38_multianno.txt

echo "=== Data Successfully Imported ==="


