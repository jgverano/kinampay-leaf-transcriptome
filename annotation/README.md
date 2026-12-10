# Targeted and Proteome-Wide Annotation Parameters

All workflows took the predicted protein sequences extracted from reference-guided StringTie v2.2.3 assemblies after ORFanage v1.2.0 open reading frame assignment and gffread v0.12.7 extraction (`38,269` predicted proteins).

## 1. Structural Homologs (KIPEs3)
- **Repository commit:** `391c1de`
- **Settings:** Default settings with bundled flavonoid-pathway baits and conserved-residue files.
- **Uniform filter:** `>= 40%` sequence similarity, `>= 40%` conserved residues, `>= 40%` conserved regions, deduplicated at highest similarity per transcript (`67` retained labels from `388` raw hits).
- **Unfiltered check:** All `388` raw KIPEs3 hits and published *D. alata* loci (Chen et al., 2025) were also checked against the assembly and Salmon quantification matrix.

## 2. MYB Candidates (MYB_annotator)
- **Version / commit:** `v1.0.1` (`b955f3d`)
- **Reference:** Bundled MYB bait sequences and *Arabidopsis thaliana* reference MYBs.
- **Filter:** 90th percentile of observed patristic distance (`<= 0.64` substitutions per site), then 90th percentile of edge distance among retained mappings (`<= 12` branches), keeping the best mapping per reference label (`43` labels).

## 3. bHLH Candidates (bHLH_annotator + DIAMOND Patch)
- **Base version / commit:** `v1.04` (`5b17780`)
- **Local patch:** Apply `bHLH_annotator_diamond.patch` to enable DIAMOND (`v2.1.13`) as the initial similarity-search backend:
  ```bash
  git clone https://github.com/bpucker/bHLH_annotator.git
  cd bHLH_annotator
  git checkout 5b17780
  git apply ../annotation/bHLH_annotator_diamond.patch
  ```
- **Filter:** 90th percentile of observed patristic distance (`<= 6` substitutions per site), then 90th percentile of edge distance (`<= 8` branches), keeping the best mapping per reference label (`60` labels).

## 4. Proteome-Wide Functional Annotation (eggNOG-mapper)
- **Version / build:** `v2.1.13` (`da99bcc`)
- **Search mode:** DIAMOND orthology search, followed by a second pass with `--pfam_realign realign` on the seed-ortholog table.
- **Filter:** `E-value <= 1e-5` (`36,364` retained proteins across `23,271` gene loci).
- **Databases resolved for scoring:** `go-basic.obo` (10 Oct 2025), KEGG/EC via KEGGREST (`v1.46.0`), and Pfam-A release `38.0`.
