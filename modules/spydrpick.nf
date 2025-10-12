#!/usr/bin/env nextflow

/*
 * Module: panaroo-spydrpick
 * Inputs:
 * - presence_absence matrix (generated from panaroo)
 * - treefile (generated from iqtree)
 * Outputs:
 * - spydrpick/outputs
 */

process SPYDRPICK {
    label 'spydrpick'
    container 'staphb/panaroo:1.5.2'
    publishDir "${params.outdir}/spydrpick", mode: 'copy'
    tag {" co-evolution "}

    input:
    tuple path(panaroo_matrix), path(iqtree_treefile)

    output:
    path "*"

    script:
    """
    mkdir -p spydrpick_out
    panaroo-spydrpick --input ${panaroo_matrix} --tree ${iqtree_treefile} -o spydrpick_out
    """
}