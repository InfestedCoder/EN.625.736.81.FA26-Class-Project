library(igraph)

g <- readRDS("Outputs/bipartite_graph.rds")
eczema <- V(g)$type
endpoints <- ends(g, E(g), names = FALSE)

stopifnot(all(eczema[endpoints[, 1]] != eczema[endpoints[, 2]]))
matching <- max_bipartite_match(g, types = eczema)
stopifnot(matching$matching_size == sum(eczema))

cover <- data.frame(
  protein = V(g)$name[eczema],
  side = "Eczema/psoriasis",
  degree = degree(g)[eczema]
)
cover <- cover[order(-cover$degree, cover$protein), ]
write.csv(cover, "Outputs/minimum_vertex_cover.csv", row.names = FALSE)