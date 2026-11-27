# Findings: NPC patient exome (SRR38481741)

All results come from `sql/funnel.sql` on the table `exome_variants` (65,427 variants called in coding targets). Thresholds: DP >= 10, GQ >= 20, heterozygous allele balance 0.25-0.75, gnomAD popmax AF < 0.01 (< 0.001 for the compound-heterozygote screen), ClinVar release 2026-08-29. Full candidate table: `results/final_candidates.tsv`.

## 1. NPC1 compound-heterozygote candidate

The study describes the sample as an NPC patient, and NPC is a recessive disease caused mainly by NPC1 variants.

| Variant | Position | Consequence | gnomAD popmax | Depth | Allele balance | ClinVar |
|---|---|---|---|---|---|---|
| NM_000271:c.G2974T p.G992W (exon 20) | chr18:23538609 | missense | 6.5e-5 | 182 | 0.50 | conflicting classifications |
| NM_000271:c.G1351A p.E451K (exon 9) | chr18:23554960 | missense | 3.0e-4 | 106 | 0.48 | conflicting classifications |

Both are heterozygous, rare and well covered, with mapping quality 58-60 on nearly all reads. Among genes with two or more rare heterozygous non-benign variants (ARID4A, ETFB, NPC1, RUNX1), NPC1 is the only one matching the reported disease. The ranking rests on gene-phenotype match, not on genotype alone.

What is not established:
- Phase: whether the two variants are on opposite chromosomes (required for recessive disease). They are about 16 kb apart, too far for read-backed phasing, and there are no parental samples.
- Pathogenicity: ClinVar lists both as conflicting. The submissions and literature need manual review.
- The clinical record of this individual is not public, so the phenotype match relies on the study description.

## 2. Low-priority NPC2 variant

NPC2 NM_001363688:c.G442A p.V148I (chr14:74480701): heterozygous, depth 166, conflicting ClinVar, popmax 0.64%. Conservative substitution and a frequency high for a rare-disease allele.

## 3. Incidental carrier findings

All heterozygous with depth 150-265 and allele balance 0.43-0.47. These genes cause recessive conditions, so each is a carrier finding, not a disease diagnosis, and none relates to NPC.

| Gene | Variant | gnomAD popmax | ClinVar |
|---|---|---|---|
| DBT | p.R301C | 1.0e-3 | Pathogenic/Likely pathogenic |
| HEXA | p.R137X (stop-gain) | 4.4e-5 | Pathogenic |
| RSPH1 | p.E29X (stop-gain) | 6.0e-4 | Pathogenic |
| SMPD1 | p.R566del | 5.0e-4 | Pathogenic |

## 4. Variant excluded by quality filter

SLC9B1 frameshift deletion (chr4:102901326): labelled Pathogenic in ClinVar but allele balance 0.13 (expected about 0.5) and popmax 0.99%, so excluded as probable artefact.

## 5. Next steps

1. Review the ClinVar submissions and literature for NPC1 p.G992W and p.E451K.
2. Inspect both sites in IGV (read support, strand balance, local mapping).
3. Check the study's BioProject page (PRJNA1464104) for reported variants.
4. Benchmark the pipeline on GIAB HG002 exome data to report precision and recall.

This is a research analysis and not a clinical report.
