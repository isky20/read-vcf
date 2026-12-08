import gzip
from collections import Counter

def count_snps_per_chrom(path):
    counts = Counter()
    opener = gzip.open if path.endswith(".gz") else open
    with opener(path, "rt") as f:
        for line in f:
            if line.startswith("#"):
                continue
            fields = line.split("\t", 5)
            chrom, ref, alt = fields[0], fields[3], fields[4]
            if len(ref) == 1 and all(len(a) == 1 and a != "*" for a in alt.split(",")):
                counts[chrom] += 1
    return counts
