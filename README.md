# LBUEL-H11-Exploration
This repository contains the exact code used to explore _Proteus mirabilis_ genomes for our paper. Shared for transparency and reproducibility.

## Data
All genomes were retrieved from NCBI's GenBank. Inclusion criteria: _Proteus mirabilis_ (scaffold or above), isolated from humans, and with CheckM ≥ 95% (GenBank). Total: 103 genomes (as of August 14, 2025) + our strain: LBUEL-H11.

## Pipeline Overview
The analysis is orchestrated using a Nextflow pipeline that automates the following steps:
1.  **Annotation:** All genomes were consistently re-annotated with Bakta to generate GFF3 files.
2.  **Pangenome Analysis:** The annotated files are processed with Panaroo to create a pangenome, identify the core genome, and generate a gene presence/absence matrix.
3.  **Phylogeny:** A core-gene alignment from Panaroo is used to construct a maximum-likelihood tree with IQ-TREE.
4.  **Co-evolution Analysis:** The gene presence/absence matrix and the phylogenetic tree are analyzed using `panaroo-spydrpick` to identify co-evolving genes.

## How to reproduce
**Dependencies:**
* Nextflow
* Singularity

**Instructions:**
1.  Clone this repository.
2.  Download the Bakta database (the original analysis used v6.0). The absolute path to this database must be provided at runtime.
3.  Place all genome files (`.fna`) in a `genomes/` directory at the root of the repository.
4.  Execute the pipeline using the following command. You must replace `<absolute_path_to_your_bakta_db>` with the correct path to the database you downloaded.

    ```bash
    nextflow run main.nf --bakta_db_dir <absolute_path_to_your_bakta_db>
    ```
The final results will be organized in the `results/` directory.

This code is provided as a record of our methods for the paper.