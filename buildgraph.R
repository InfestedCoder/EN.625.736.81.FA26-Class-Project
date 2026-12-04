# Source: https://r.igraph.org/
library(igraph)

output_dir <- "Outputs"

proteins <- read.csv(file.path(output_dir, "eczema_143_proteins_R.csv"))
edges <- read.csv(file.path(output_dir, "STRING_bipartite_edges_400.csv"))

eczema <- proteins$gene_symbol[proteins$disease_group == "Eczema/psoriasis"]

swap <- !(edges$gene_A %in% eczema)
edges[swap, c("gene_A", "gene_B")] <- edges[swap, c("gene_B", "gene_A")]

vertices <- data.frame(
  name = unique(c(edges$gene_A, edges$gene_B)),
  stringsAsFactors = FALSE
)
vertices$eczema <- vertices$name %in% eczema

g <- graph_from_data_frame(
  edges[, c("gene_A", "gene_B", "combined_score")],
  directed = FALSE,
  vertices = vertices
)

V(g)$type <- V(g)$eczema

stopifnot(is_bipartite(g))

# RDS is an R object we can use in other scripts
saveRDS(g, file.path(output_dir, "bipartite_graph.rds"))

# Build a png to verify visually
layout_matrix <- matrix(NA_real_, vcount(g), 2)
for (side in c(TRUE, FALSE)) {
  idx <- which(V(g)$eczema == side)
  idx <- idx[order(degree(g)[idx], decreasing = TRUE)]
  layout_matrix[idx, 1] <- if (side) 0 else 1
  layout_matrix[idx, 2] <- seq(1, 0, length.out = length(idx))
}

png(
  file.path(output_dir, "bipartite_graph.png"),
  width = 1600,
  height = 2800,
  res = 160
)

plot(
  g,
  layout = layout_matrix,
  asp = 0,
  margin = -0.05,
  vertex.size = ifelse(V(g)$eczema, 10, 6),
  vertex.color = ifelse(V(g)$eczema, "#c45c26", "#4c6a8a"),
  vertex.label.cex = ifelse(V(g)$eczema, 0.85, 0.65),
  vertex.label.degree = ifelse(V(g)$eczema, pi, 0),
  vertex.label.dist = ifelse(V(g)$eczema, 2.2, 1.4),
  vertex.label.color = "black",
  vertex.label.family = "sans",
  edge.width = 0.3 + 1.6 * (E(g)$combined_score - 400) / 600,
  edge.color = "#b0b7c0"
)

# Need this to close the png file and write it
# Source: https://www.datamentor.io/r-programming/saving-plot
dev.off()

# sanity chekc
cat("Vertices:", vcount(g), "\n")
cat("Eczema:", sum(V(g)$eczema), "\n")
cat("Other:", sum(!V(g)$eczema), "\n")
cat("Edges:", ecount(g), "\n")
