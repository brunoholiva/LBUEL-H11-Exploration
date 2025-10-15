#!/usr/bin/env nextflow

nextflow.enable.dsl=2

include { BAKTA } from './modules/bakta.nf'
include { PANAROO } from './modules/panaroo.nf'
include { IQTREE } from './modules/iqtree.nf'
include { SPYDRPICK } from './modules/spydrpick.nf'
include { PANSTRIPE } from './modules/panstripe.nf'

workflow {

genomes_ch = Channel.fromPath('genomes/*.fna')

bakta_db_ch = Channel.value(params.bakta_db_dir)

gff_ch = BAKTA(genomes_ch, bakta_db_ch)

panaroo_out_ch = PANAROO(gff_ch.collect())

core_alignment_ch = panaroo_out_ch
                    .flatten()
                    .filter { it.name == 'core_gene_alignment_filtered.aln' }

iqtree_out_ch = IQTREE(core_alignment_ch)
presence_absence_ch = panaroo_out_ch
                        .flatten()
                        .filter { it.name == 'gene_presence_absence.Rtab' }


treefile_ch = iqtree_out_ch
                .flatten()
                .filter { it.name.endsWith('.treefile') }

pa_and_tree_ch = presence_absence_ch.combine(treefile_ch)

SPYDRPICK(pa_and_tree_ch)
PANSTRIPE(pa_and_tree_ch)
}