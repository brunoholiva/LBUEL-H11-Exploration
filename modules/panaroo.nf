#!/usr/bin/env nextflow


process PANAROO {
    label 'panaroo'
    container 'staphb/panaroo:1.5.2'
    publishDir "${params.outdir}/panaroo/", mode: 'copy'
    tag { "Core-Genome analysis" }
    publishDir "${params.outdir}/panaroo/"

    input:
    path gff_files

    output:
    path "*"

    script:
    """
    panaroo -i *.gff3 --clean-mode strict -t ${task.cpus} --remove-invalid-genes -a pan -o .
    """
}