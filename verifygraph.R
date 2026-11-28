library(igraph)

g <- readRDS("Outputs/bipartite_graph.rds")

stopifnot(inherits(g, "igraph"))

# only checks whether the graph has a vertex attribute called 'type'
# this does not check if the graph is bipartite in the mathematical sense,
# so we have to do that below 
# Source: https://www.rdocumentation.org/packages/igraph/versions/1.3.5/topics/is_bipartite
stopifnot(is_bipartite(g))

# check if the graph is bipartite in the mathematical sense
ends <- ends(g, E(g))
side <- setNames(V(g)$type, V(g)$name)
stopifnot(!any(side[ends[, 1]] == side[ends[, 2]]))

cat("Bipartite graph:", vcount(g), "vertices,", ecount(g), "edges\n")
cat("Eczema side:", sum(V(g)$type), "\n")
cat("Other side:", sum(!V(g)$type), "\n")
