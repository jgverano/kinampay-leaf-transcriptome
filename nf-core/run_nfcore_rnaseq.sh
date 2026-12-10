#!/usr/bin/env bash
set -euo pipefail

# Reference: Dioscorea alata TDa95/00328 (Dalata_v2, GCA_020875875.1)
# Update paths below to match your local reference and FASTQ directories.

REF_FASTA="${REF_FASTA:-ref/genomic.fa}"
REF_GTF="${REF_GTF:-ref/genomic.gtf}"
REF_BED="${REF_BED:-ref/genomic.bed}"
ADAPTERS="${ADAPTERS:-adapters/TruSeq3-PE-2.fa}"
OUTDIR="${OUTDIR:-results_nfcore}"

nextflow run nf-core/rnaseq \
  -r 3.18.0 \
  --input nf-core/samplesheet.csv \
  --outdir "${OUTDIR}" \
  --gtf "${REF_GTF}" \
  --gene_bed "${REF_BED}" \
  --fasta "${REF_FASTA}" \
  -profile conda \
  --trimmer fastp \
  --extra_fastp_args "--adapter_fasta ${ADAPTERS} --detect_adapter_for_pe --trim_poly_g --overrepresentation_analysis" \
  --aligner star_salmon \
  --pseudo_aligner salmon \
  --extra_salmon_quant_args "--seqBias --gcBias --numBootstraps 100" \
  --save_reference \
  --save_trimmed \
  -c nf-core/resourceLimits.config

# Reformat the Salmon pseudo-alignment gene-level TPM table to keep gene_id and both libraries.
awk -F'\t' -v OFS='\t' '{ print $1, $3, $4 }' \
  "${OUTDIR}/salmon/salmon.merged.gene_tpm.tsv" \
  > data/salmon.merged.gene_tpm_cleaned.tsv
