#!/usr/bin/env nextflow


process PANSTRIPE {
    label  'panstripe'
    container '/temporario2/15402906/panstripe.sif'
    publishDir "${params.outdir}/panstripe/", mode: 'copy'
    tag { "Panstripe R analysis" }


    input:
    tuple path(gene_presence_absence), path(treefile)

    output:
    path "*"

    script:
    """
    #!/usr/bin/env Rscript

    library(ape)
    library(panstripe)
    library(ggplot2)
    library(patchwork)
    library(ggtree)


    set.seed(333)

    rtab_file <- "${gene_presence_absence}"
    tree_file <- "${treefile}"
    pa <- read_rtab(rtab_file)
    tree <- read.tree(tree_file)

    fit <- panstripe(pa, tree, family='quasipoisson')

    pangenome_param <- plot_pangenome_params(fit) + plot_pangenome_cumulative(fit) + patchwork::plot_layout(nrow = 1)
    ggsave("plot_pangenome_params.pdf",
        device = "pdf",
        plot = pangenome_param,
        width = 30,
        height = 20)

    gainloss <- plot_gain_loss(fit)
    ggsave(
      "plot_gain_loss.pdf",
      plot = gainloss,
      device = "pdf",
      width = 30,
      height = 20
    )

   all_genes <- c("mrpA", "mrpB", "mrpC", "mrpH", "mrpI", "mrpJ", "pmfA",
               "pmfC", "pmfD", "pmfE", "pmfF", "ucaA", "hlyD~~~emrA", "hlyD",
               "hpmA", "hpmB", "ureA", "ureB", "ureC", "ureD", "ureE", "ureF",
               "ureG", "ureR", "zapA", "zapB", "zapC", "zapD", "zapE", "zapG",
               "pta", "fepA", "fepB", "fepC", "fepD", "blaTEM~~~blaTEM1",
               "blaCTXM15~~~blaCTXM14", "blaKPC2", "blaOXA162", "blaCMY16",
               "blaCTXM2~~~blaCTXM14", "blaTEM1", "blaNDM~~~blaNDM1", "blaVEB5",
               "blaOXA~~~blaOXA1", "blaOXA23~~~blaOXA", "blaVIM78", "blaDH1~~~blaDHA",
               "blaOXA58", "blaOXA10", "blaCTXM14", "blaOXA", "aac3IId~~~aac3IIe", "aac3IIe~~~aac3IId", "aac3IVa", "aac3Ia",
               "aac6Ib", "aac6Ib~~~aac6IIc~~~ant2Ia", "ant3Ia", "aph3Ia",
               "aph3Ib", "aph3VI", "aph3VIa~~~aph3VIb", "aph3VIb", "aph4Ia", "aph6Id",
               "catA", "catA1", "catB3", "catB8",
               "dfrA1", "dfrA12", "dfrA17",
               "dfrA27~~~dfrA1~~~dfrA32~~~dfrA7~~~dfrA17", "dfrA5",
               "fosA3",
               "mPH1", "mphA", "mphE",
               "qnrB", "qnrD~~~qnrD1", "qnrS1",
               "sUL1", "sul2", "sul3", "sulA",
               "tetA", "tetB", "tetC", "tetG", "tetJ", "tetR", "tetRA",
               "tetRC", "tetRG", "tetR~~~tetRJ")

# Filter for genes that are actually present in the pan-genome data
genes_present <- all_genes[all_genes %in% colnames(pa)]

if (length(genes_present) > 0) {
    pa_ordered <- pa[, genes_present, drop = FALSE]

    treepa <- plot_tree_pa(tree, pa=pa_ordered, genes = genes_present, label_genes = TRUE, order = FALSE)

    treepa <- treepa +
      theme(
        axis.text.x = element_text(angle = 45, hjust = 1, size = 15),
        axis.text.y = element_text(size = 10),
        plot.margin = margin(20, 10, 10, 30)
      ) +
      coord_cartesian(clip = "off")

    ggsave(
      "orderedtree.pdf",
      plot = treepa,
      device = "pdf",
      width = 60,
      height = 30,
      limitsize = FALSE
    )
} else {
    # Create an empty file to signify that no genes were plotted
    file.create("orderedtree.pdf")
}
    """
}
