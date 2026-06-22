# End-to-End Clinical Whole Exome Sequencing (WXS) Pipeline

An optimized, production-grade bioinformatics and data engineering workflow for processing raw patient paired-end FASTQ data, executing high-fidelity variant calling, and isolating rare, clinically actionable pathogenic mutations using a relational database framework.

---

## Pipeline Workflow Architecture

1. **Quality Control & Trimming**: Initial raw data assessment using `FastQC`, followed by automated adapter pruning and low-quality base filtering via `Trimmomatic`.
2. **Genomic Alignment**: High-throughput read mapping to the human reference assembly (`hg38`) utilizing `BWA-MEM` configured with explicit Read Group annotations.
3. **Post-Alignment Processing**: Coordinate sorting, multi-threaded indexing, and duplicate marking using `Samtools`.
4. **Variant Discovery & Filtration**: Broad Institute `GATK HaplotypeCaller` variant extraction, followed by rigorous quality hard filtering criteria (`QD < 2.0 || FS > 60.0 || MQ < 40.0 || SOR > 3.0`) and `BCFtools` selection for true `PASS` records.
5. **Functional Annotation**: Scalable variant querying against `refGene`, `gnomAD` population frequencies, and `ClinVar` health significance tracking frameworks using `ANNOVAR`.
6. **Downstream Database Extraction**: Rapid relational dataset ingestion via `csvkit` and targeted `MySQL` optimization.

---

## Repository Infrastructure

* **scripts/**
  * `01_PipelineSetup.sh` — Instantiates baseline directory frameworks
  * `02_QCandTrim.sh` — Orchestrates quality control and data trimming
  * `03_AlignmentandProcessing.sh` — Handles BWA-MEM mapping and Samtools sort/index
  * `04_GatkVariantCalling.sh` — Executes multi-threaded GATK discovery and filtering
  * `05_dbload.sh` — Automates MySQL schema population
  * `database_analysis.sql` — Contains production downstream diagnostic queries
* **config/**
  * `pipeline_params.env` — Thread allocations and algorithmic variables
  * `requiremnets.txt` - Python dependencies used
* **documentation/**
  * `final_findings.md` — OMIM-validated disease phenotype and symptom mapping

---

## Computing Resource Optimization

To maximize throughput across processing intensive steps, hardware parameters are modularly configured inside `config/pipeline_params.env`:
* **BWA-MEM Alignment:** Parallelized across **6 threads** for rapid index streaming.
* **GATK Variant Calling:** Accelerated using **6 PairHMM threads** to optimize native computing math blocks.
* **Samtools Processing:** Split downstream resource allocations (**4 threads** for sorting; **2 threads** for alignment viewing).

---

## Downstream Diagnostic Metrics

By transitioning the raw annotated outputs into an indexed relational database layout, the pipeline successfully filtered **462,000 variants down to 4 high-confidence, Tier-1 clinical red flags in under 0.4 seconds**. 

### Actionable Pathogenic Candidates Isolated:
* **HEXA (chr15):** Stopgain mutation driving infantile neurodegeneration (**Tay-Sachs Disease**).
* **DBT (chr1):** Nonsynonymous SNV triggering neonatal metabolic encephalopathy (**Maple Syrup Urine Disease, Type II**).
* **SMPD1 (chr11):** Nonframeshift deletion causing lysosomal asset failure (**Niemann-Pick Disease, Type A/B**).
* **RSPH1 (chr21):** Stopgain mutation inducing structural axonemal mucociliary breakdown (**Primary Ciliary Dyskinesia 24**).

> *For an extensive clinical breakdown of core physiological symptoms, biological mechanisms, and verified database references, inspect the complete [documentation/final_findings.md](documentation/final_findings.md) report.*

---

## Getting Started

### 1. Initialize Project Framework
Generate the required directory structures locally by invoking the initialization module:
```bash
bash scripts/01_PipelineSetup.sh
