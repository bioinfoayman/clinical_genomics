"""Convert the ANNOVAR multianno table into a clean, typed TSV for MySQL (genotype fields split out)."""
import pandas as pd

d = pd.read_csv('results/t_annotated.hg38_multianno.txt', sep='\t', low_memory=False, quoting=3, dtype=str)
rows = [dict(zip(f.split(':'), s.split(':'))) for f, s in zip(d['Otherinfo12'], d['Otherinfo13'])]

def ab(r):
    try:
        a = [int(x) for x in r['AD'].split(',')]
        return a[1] / (a[0] + a[1])
    except Exception:
        return None

def txt(col):
    return d[col].replace('.', pd.NA)

out = pd.DataFrame({
    'chr': d['Chr'],
    'start_pos': pd.to_numeric(d['Start']),
    'end_pos': pd.to_numeric(d['End']),
    'ref': d['Ref'],
    'alt': d['Alt'],
    'func': txt('Func.refGene'),
    'gene': txt('Gene.refGene'),
    'exonic_func': txt('ExonicFunc.refGene'),
    'aachange': txt('AAChange.refGene'),
    'af': pd.to_numeric(d['AF'], errors='coerce'),
    'af_popmax': pd.to_numeric(d['AF_popmax'], errors='coerce'),
    'clnsig': txt('CLNSIG'),
    'clnrevstat': txt('CLNREVSTAT'),
    'clndn': txt('CLNDN'),
    'gt': [r.get('GT') for r in rows],
    'dp': pd.to_numeric([r.get('DP') for r in rows], errors='coerce'),
    'gq': pd.to_numeric([r.get('GQ') for r in rows], errors='coerce'),
    'ab': [ab(r) for r in rows],
    'qual': pd.to_numeric(d['Otherinfo2'], errors='coerce'),
})
for c in ['dp', 'gq']:
    out[c] = out[c].astype('Int64')
out.to_csv('results/exome_variants_load.tsv', sep='\t', index=False, header=False, na_rep='\\N')
print(len(out), 'rows written')
