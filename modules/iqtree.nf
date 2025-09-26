#!/usr/bin/env nextflow

process IQTREE {
    label 'iqtree'
    container 'staphb/iqtree3:3.0.1'
    publishDir "${params.outdir}/iqtree", mode: 'copy'
    tag { "IQ-TREE on ${alignment_file.baseName}" }
    cpus 20
    memory '128 GB'

    input:
    path alignment_file

    output:
    path "*"

    script:
    """
    iqtree3 -s ${alignment_file} -m MFP -nt ${task.cpus} -mem ${task.memory.toGiga()}
    """
}