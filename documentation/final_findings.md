# Downstream Clinical Filtration Results

Using an indexed MySQL relational database setup, 462,000 raw annotated variants were filtered down to 4 high-confidence pathogenic candidates in under 0.4 seconds.

## High-Confidence Actionable Variants
+--------------+-------+-----------+------------------------+-------------+------------------------------+
| Gene.refGene | Chr   | Start     | ExonicFunc.refGene     | AF          | CLNSIG                       |
+--------------+-------+-----------+------------------------+-------------+------------------------------+
| DBT          | chr1  | 100214855 | nonsynonymous SNV      | 0.000500000 | Pathogenic/Likely_pathogenic |
| SMPD1        | chr11 |   6394537 | nonframeshift deletion | 0.000200000 | Pathogenic                   |
| HEXA         | chr15 |  72355562 | stopgain               | 0.000023870 | Pathogenic                   |
| RSPH1        | chr21 |  42493049 | stopgain               | 0.000300000 | Pathogenic                   |
+--------------+-------+-----------+------------------------+-------------+------------------------------+
## Variant Insights
* **HEXA & RSPH1**: Stopgain mutations causing premature truncation of translation. Highly rare, Tier-1 clinical red flags.
* **DBT**: Rare missense mutation changing a critical amino acid residue.
* **SMPD1**: Rare nonframeshift deletion.
---

## Comprehensive Clinical Breakdown & Phenotype Mapping

### 1. HEXA (chr15:72355562) — Stopgain
* **Associated Disorder:** Tay-Sachs Disease (MIM #272800)
* **Pathology:** Severe deficiency of the lysosomal hexosaminidase A alpha subunit, causing a toxic, progressive intra-neuronal accumulation of GM2 gangliosides across the central nervous system.
* **Core Symptoms:**
  * *Infantile Neurodegeneration:* Rapid psychomotor regression/deterioration, loss of milestone motor functions (crawling, rolling over, sitting up), and generalized hypotonia progressing to paralysis.
  * *Acoustic Hypersensitivity:* Involuntary, repetitive, and highly exaggerated acoustic startle response to sudden noises.
  * *Ophthalmologic Finding:* Definitive **cherry-red spot in the macula** of the retina caused by prominent lipid accumulation in the ganglion cells surrounding the fovea, leading to progressive blindness.
  * *Advanced Stage:* Refractory tonic-clonic seizures, macrocephaly, and decerebrate rigidity.
* **Database Reference:** [OMIM *606869](https://www.omim.org/entry/606869)

### 2. DBT (chr1:100214855) — Nonsynonymous SNV
* **Associated Disorder:** Maple Syrup Urine Disease (MSUD), Type II (MIM #248610)
* **Pathology:** Deficiency in the dihydrolipoamide branched-chain transacylase (E2) component of the multi-enzyme BCKDH complex, blocking the essential catabolic pathway of branched-chain amino acids (leucine, isoleucine, valine).
* **Core Symptoms:**
  * *Pathognomonic Biomarker:* Characteristically **sweet, maple syrup or burnt-sugar odor** in cerumen (earwax) and physiological fluids (urine) within days of birth.
  * *Acute Encephalopathy:* Severe neonatal feeding problems, anorexia, vomiting, and extreme lethargy/somnolence.
  * *Stereotyped Motor Reflexes:* Distinct, alternating patterns of hypertonia/hypotonia, severe muscular arching (opisthotonus), and involuntary "fencing" or "bicycling" limb movements.
  * *Milder/Intermittent Manifestations:* Global developmental delay, progressive cerebellar ataxia, and stress-induced metabolic decompensation (ketoacidosis/hallucinations triggered by febrile illness).
* **Database Reference:** [OMIM *248610](https://www.omim.org/entry/248610)

### 3. SMPD1 (chr11:6394537) — Nonframeshift Deletion
* **Associated Disorder:** Niemann-Pick Disease, Type A / B (MIM #257200 / #257220)
* **Pathology:** Deficient lysosomal acid sphingomyelinase (ASM) activity, disrupting cell membrane sphingomyelin recycling and causing extensive lipid storage within monocyte-macrophage lineages.
* **Core Symptoms:**
  * *Visceral Involvement:* Severe, progressive **hepatosplenomegaly** (pronounced enlargement of both liver and spleen) manifesting as abdominal distension.
  * *Neurological Decline (Type A):* Rapid infantile neurodegenerative loss of motor skills, failure to thrive, persistent hypotonia, and a retinal cherry-red spot.
  * *Pulmonary Pathology (Type B):* Chronic interstitial lung disease, progressive respiratory insufficiency, and a high frequency of recurrent pulmonary infections due to lipid-laden "foam cells" infiltrating alveolar spaces.
* **Database Reference:** [OMIM *607608](https://www.omim.org/entry/607608)

### 4. RSPH1 (chr21:42493049) — Stopgain
* **Associated Disorder:** Primary Ciliary Dyskinesia 24 (CILD24; MIM #615442)
* **Pathology:** Premature translation termination of radial spoke head component 1, leading to structural defects in the axonemal radial spokes that paralyze or severely dysregulate the beating of motile cilia.
* **Core Symptoms:**
  * *Mucociliary Clearance Deficit:* Neonatal respiratory distress syndrome at birth, chronic productive cough, persistent nasal congestion, and severe, recurrent upper/lower respiratory tract infections.
  * *Secondary Respiratory Sequelae:* Progressive bronchiectasis (permanent airway widening and mucosal scarring) and severe chronic sinusitis/otitis media.
  * *Atypical Phenotypic Feature:* Distinctively lower incidence of *situs inversus* (visceral organ reversal) relative to standard outer/inner dynein arm mutations, due to preserved embryonic nodal ciliary symmetry.
  * *Reproductive System:* Reduced flagellar motility resulting in asthenozoospermia and male infertility.
* **Database Reference:** [OMIM *609314](https://www.omim.org/entry/609314)
