#!/usr/bin/env nextflow
// takes all genomes from a folder and annotate them with BAKTA. Only gff3 files are kept in the results

process BAKTA {
    label 'bakta'
    container 'oschwengers/bakta:v1.11.3'
    publishDir "${params.outdir}/bakta", mode: 'copy'
    tag { "Annotation of ${genome.baseName}" }


    input:
    path genome
    path bakta_db_dir

    output:
    path "${genome.baseName}_annotation/${genome.baseName}.gff3"

    script:
    """
      bakta \
      --db "${bakta_db_dir}" \
      --output ${genome.baseName}_annotation \
      --prefix ${genome.baseName} \
      --skip-plot \
      --threads ${task.cpus} \
      --tmp-dir ./ \
      ${genome}
    """
}