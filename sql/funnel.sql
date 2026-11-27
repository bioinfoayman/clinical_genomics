-- Filter funnel for the NPC patient exome (table: exome_variants). Run: mysql -t -u root -p clinical_genomics < sql/funnel.sql

-- 1. Funnel counts at each step
SELECT '0 all variants' AS step, COUNT(*) AS n FROM exome_variants
UNION ALL SELECT '1 coding or splicing', COUNT(*) FROM exome_variants WHERE (func LIKE '%exonic%' OR func LIKE '%splicing%') AND func NOT LIKE 'ncRNA%'
UNION ALL SELECT '2 DP>=10, GQ>=20', COUNT(*) FROM exome_variants WHERE (func LIKE '%exonic%' OR func LIKE '%splicing%') AND func NOT LIKE 'ncRNA%' AND dp>=10 AND gq>=20
UNION ALL SELECT '3 het allele balance', COUNT(*) FROM exome_variants WHERE (func LIKE '%exonic%' OR func LIKE '%splicing%') AND func NOT LIKE 'ncRNA%' AND dp>=10 AND gq>=20 AND (gt<>'0/1' OR ab BETWEEN 0.25 AND 0.75)
UNION ALL SELECT '4 not synonymous', COUNT(*) FROM exome_variants WHERE (func LIKE '%exonic%' OR func LIKE '%splicing%') AND func NOT LIKE 'ncRNA%' AND dp>=10 AND gq>=20 AND (gt<>'0/1' OR ab BETWEEN 0.25 AND 0.75) AND (exonic_func IS NULL OR exonic_func<>'synonymous SNV')
UNION ALL SELECT '5 popmax AF<0.01 or absent', COUNT(*) FROM exome_variants WHERE (func LIKE '%exonic%' OR func LIKE '%splicing%') AND func NOT LIKE 'ncRNA%' AND dp>=10 AND gq>=20 AND (gt<>'0/1' OR ab BETWEEN 0.25 AND 0.75) AND (exonic_func IS NULL OR exonic_func<>'synonymous SNV') AND (af_popmax IS NULL OR af_popmax<0.01)
UNION ALL SELECT '6a ClinVar P/LP, no conflict', COUNT(*) FROM exome_variants WHERE (func LIKE '%exonic%' OR func LIKE '%splicing%') AND func NOT LIKE 'ncRNA%' AND dp>=10 AND gq>=20 AND (gt<>'0/1' OR ab BETWEEN 0.25 AND 0.75) AND (exonic_func IS NULL OR exonic_func<>'synonymous SNV') AND (af_popmax IS NULL OR af_popmax<0.01) AND clnsig LIKE '%athogenic%' AND clnsig NOT LIKE '%onflicting%'
UNION ALL SELECT '6b ClinVar conflicting or uncertain', COUNT(*) FROM exome_variants WHERE (func LIKE '%exonic%' OR func LIKE '%splicing%') AND func NOT LIKE 'ncRNA%' AND dp>=10 AND gq>=20 AND (gt<>'0/1' OR ab BETWEEN 0.25 AND 0.75) AND (exonic_func IS NULL OR exonic_func<>'synonymous SNV') AND (af_popmax IS NULL OR af_popmax<0.01) AND (clnsig LIKE '%onflicting%' OR clnsig LIKE '%ncertain%');

-- 2. Final candidates: ClinVar pathogenic/likely pathogenic (no conflict) plus all NPC1/NPC2 variants passing filters
SELECT gene, chr, start_pos, ref, alt, exonic_func, aachange, af_popmax, clnsig, clnrevstat, gt, dp, gq, ROUND(ab,2) AS ab
FROM exome_variants
WHERE gt IN ('0/1','1/1') AND dp>=10 AND gq>=20 AND (gt<>'0/1' OR ab BETWEEN 0.25 AND 0.75)
  AND (func LIKE '%exonic%' OR func LIKE '%splicing%') AND func NOT LIKE 'ncRNA%'
  AND (exonic_func IS NULL OR exonic_func<>'synonymous SNV') AND (af_popmax IS NULL OR af_popmax<0.01)
  AND ((clnsig LIKE '%athogenic%' AND clnsig NOT LIKE '%onflicting%') OR SUBSTRING_INDEX(gene,';',1) IN ('NPC1','NPC2'))
ORDER BY gene, start_pos;

-- 3. Compound-heterozygote screen: genes with >=2 rare het protein-altering variants, non-benign ClinVar entry, popmax < 0.1%
SELECT SUBSTRING_INDEX(gene,';',1) AS g, COUNT(*) AS n_het, GROUP_CONCAT(DISTINCT LEFT(clnsig,40) SEPARATOR ' | ') AS clinvar, MAX(af_popmax) AS max_popmax
FROM exome_variants
WHERE gt='0/1' AND dp>=10 AND gq>=20 AND ab BETWEEN 0.25 AND 0.75
  AND (func LIKE '%exonic%' OR func LIKE '%splicing%') AND func NOT LIKE 'ncRNA%'
  AND (exonic_func IS NULL OR exonic_func<>'synonymous SNV') AND (af_popmax IS NULL OR af_popmax<0.001)
  AND clnsig IS NOT NULL AND clnsig NOT LIKE '%enign%'
GROUP BY g HAVING n_het>=2 ORDER BY n_het DESC;
