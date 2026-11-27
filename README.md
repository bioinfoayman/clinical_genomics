# Clinical exome pipeline: NPC patient WES (GRCh38)

An end-to-end whole-exome analysis in Bash on Linux: QC, alignment, duplicate marking, GATK variant calling, ANNOVAR annotation, MySQL filtering. Applied to a public exome from a Niemann-Pick type C (NPC) patient. It recovers a compound-heterozygote candidate in NPC1 and four incidental carrier findings. The pipeline has not yet been benchmarked against a truth set (see Limitations).

## Data

| Item | Value |
|---|---|
| Run / experiment | SRR38481741 / SRX33296895 |
| BioProject / sample | PRJNA1464104 / SAMN59682936 |
| Study | Research on genetic modifiers in patients with Niemann Pick type C disease (Institute of Psychiatry and Neurology) |
| Platform | Illumina NovaSeq 6000, paired-end, 81.4M read pairs |
| Capture kit | Not stated in the SRA record ("some capture technology") |
| Reference | hg38 from UCSC (https://hgdownload.soe.ucsc.edu/goldenPath/hg38/bigZips/hg38.fa.gz), 455 contigs including 261 ALT contigs, md5 b2aee9f885accc00531e59c4736bee63 |

## Pipeline

    scripts/01_PipelineSetup.sh            setup
    scripts/02_QCandTrim.sh                FastQC, Trimmomatic
    scripts/03_AlignmentandProcessing.sh   BWA-MEM, sort, MarkDuplicates
    scripts/03b_MakeTargets.sh             proxy target BED (GENCODE v50 CDS +/-100 bp)
    scripts/04_GatkVariantCalling.sh       HaplotypeCaller on targets, SNP/indel hard filters, normalisation
    scripts/05_annotate.sh                 ANNOVAR (refGene, gnomAD exome 2.1.1, ClinVar 2026-08-29)
    scripts/06_dbload.sh                   typed MySQL load
    sql/funnel.sql                         filter funnel and candidate queries

Tools: BWA 0.7.17, samtools 1.19.2, bcftools 1.19, GATK 4.6.2.0, bedtools 2.31.1, mosdepth 0.3.6, FastQC 0.12.1, Trimmomatic 0.39, MySQL 8.0.46, ANNOVAR (release dated 2022-08-02). Environment: envs/environment.yml.
ANNOVAR and Trimmomatic are not redistributed here; install them separately.

## QC

| Metric | Value |
|---|---|
| Mapped / properly paired | 99.39% / 98.12% |
| Duplicates (GATK MarkDuplicates) | 15.9% |
| Reads on ALT/random/unplaced contigs | 5,918,215 (about 3.7% of mapped reads) |
| Proxy target size | 82.6 Mb (GENCODE v50 CDS +/-100 bp, primary chromosomes) |
| On-target rate (unique mapped reads) | 74.9% |
| Mean target depth | 97.3x |
| Target bases at 10x / 20x / 30x | 91.1% / 89.3% / 85.0% |
| Reads dropped by mapping-quality filter in HaplotypeCaller | 7,547,739 of 126,456,787 processed (about 6%) |

## Variants

64,557 PASS sites; 65,427 biallelic records after normalisation (53,780 SNPs, 11,563 indels), Ti/Tv 2.40 (padding flanks lower the ratio).

Filter funnel (sql/funnel.sql):

| Step | Variants |
|---|---|
| All variants | 65,427 |
| Coding or splicing | 21,549 |
| DP >= 10, GQ >= 20 | 21,520 |
| Heterozygous allele balance 0.25-0.75 | 21,097 |
| Not synonymous | 10,398 |
| gnomAD popmax AF < 0.01 or absent | 982 |
| ClinVar pathogenic / likely pathogenic, no conflict | 4 |
| ClinVar conflicting or uncertain (review tier) | 134 |

## Findings

**Compound-heterozygote candidate: NPC1** (the gene matching the patient's reported disease). Both variants are heterozygous, rare, well covered, and ClinVar lists each as conflicting classifications:

| Variant | Position | gnomAD popmax | Depth | Allele balance |
|---|---|---|---|---|
| p.G992W (exon 20) | chr18:23538609 | 6.5e-5 | 182 | 0.50 |
| p.E451K (exon 9) | chr18:23554960 | 3.0e-4 | 106 | 0.48 |

Phase could not be determined (single-sample exome, variants about 16 kb apart, no parental data), so this is a candidate, not a diagnosis. Of four genes with two or more rare heterozygous non-benign variants (ARID4A, ETFB, NPC1, RUNX1), only NPC1 matches the phenotype.

**Low priority:** NPC2 p.V148I (chr14:74480701), heterozygous, conflicting ClinVar, popmax 0.64%.

**Incidental carrier findings (all heterozygous, recessive genes):** DBT p.R301C, HEXA p.R137X, RSPH1 p.E29X, SMPD1 p.R566del.

**Excluded by allele balance:** SLC9B1 frameshift (allele balance 0.13).

An earlier run of this pipeline called variants without restricting to targets and without marking duplicates, giving 461,958 variants, 95% of them off-target. Restricting to coding targets gave 65,427.

## Limitations

- Single sample, no parents: phase and inheritance cannot be established.
- The capture kit is unknown; coverage and on-target figures use a gene-annotation proxy BED and are not kit-specific.
- Reference includes ALT contigs and BWA-MEM was not run in ALT-aware mode; about 3.7% of reads map to non-primary contigs.
- Hard-filter thresholds are GATK starting values and were not tuned. Accuracy against a truth set (GIAB HG002) has not been measured yet.
- ClinVar "conflicting" labels need manual review of submissions and literature before any clinical interpretation. This is a research analysis, not a clinical report.
- Exome sequencing misses non-coding variants, many structural variants and repeat expansions.
- A cosmetic read-group error: the BAM used for the results carries LB:WGS_Lib1 although the library is exome.
