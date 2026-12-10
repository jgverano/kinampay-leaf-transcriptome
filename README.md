# Kinampay Greater Yam (*Dioscorea alata* L.) Leaf Transcriptome — Analysis Scripts and Parameter Files

This repository stores the analysis scripts, workflow parameters, local software patch, cleaned gene-level expression matrix, and derived result tables for the Philippine Journal of Science manuscript:

> Veraño JOG, Apostol VL, Batalon-Gaviña LJS, Oway SMC, Manuel MCC, Laude TP, Lalusin AG. *Candidate anthocyanin-pathway homologs and putative MYB and bHLH transcription factors in the ‘Kinampay’ greater yam (Dioscorea alata L.) leaf transcriptome.*

## Data Availability
- **Reference genome:** *Dioscorea alata* TDa95/00328 assembly `GCA_020875875.1` (`Dalata_v2`, Bredeson et al., 2022).
- **Raw RNA-seq reads:** NCBI Sequence Read Archive under BioProject `[insert BioProject accession]`, BioSample `[insert BioSample accession]`, and SRA accessions `[insert SRA accessions]`.

## Repository Layout
```text
kinampay-leaf-transcriptome/
├── nf-core/
│   ├── samplesheet.csv                                  # nf-core/rnaseq v3.18.0 paired-end input sheet
│   ├── resourceLimits.config                            # Nextflow CPU limit config
│   └── run_nfcore_rnaseq.sh                             # Exact nf-core/rnaseq + TPM reformatting commands
├── annotation/
│   ├── README.md                                        # KIPEs3, MYB_annotator, bHLH_annotator, eggNOG-mapper settings
│   └── bHLH_annotator_diamond.patch                     # Local DIAMOND backend patch against commit 5b17780
├── scripts/
│   └── Genome_to_KIPEs_Enrichment_Plan.qmd              # R/Quarto workflow (zFPKM, singscore, Figures 1 and 2)
├── data/
│   └── salmon.merged.gene_tpm_cleaned.tsv               # Reformatted Salmon pseudo-alignment gene-level TPM (25,143 genes)
├── results/
│   ├── appendix_I_software.tsv                          # Software and versions (Appendix I)
│   ├── appendix_II_candidates_170.tsv                   # Complete 170-label candidate set and mean zFPKM (Appendix II)
│   ├── singscore_ALL_scores.csv                         # Directional single-sample gene-set scores (knownDirection = TRUE)
│   ├── Gene_Family_Annotations_Expression.csv           # Combined candidate expression and annotation summary
│   ├── Gene_Family_Annotations_Anthocyanin_Biosynthesis.csv
│   ├── Gene_Family_Annotations_MYB.csv
│   ├── Gene_Family_Annotations_bHLH.csv
│   └── Regulatory_Network_Edges.csv                     # Undirected bipartite membership network edges
└── figures/
    ├── Figure1_targeted_scores.png                      # Figure 1: Top 10 targeted directional scores
    └── Integrated_Network_Named_Article_version.png     # Figure 2: Top 50 candidate-bearing term membership network
```

## Study Scope Note
The two sequenced RNA-seq libraries (`Kinampay_1` and `Kinampay_2`) are technical libraries from one biological leaf sample (`n = 1`). All downstream scripts perform within-sample candidate detection (`zFPKM > -3` on untransformed TPM), directional single-sample gene-set scoring (`singscore`, `knownDirection = TRUE`), and annotation-context membership network summary. No differential expression testing is performed.

## Software Versions
All software versions, commits, and citations appear in `results/appendix_I_software.tsv`.

## License
See `LICENSE`.
