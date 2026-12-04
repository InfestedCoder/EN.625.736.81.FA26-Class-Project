library(igraph)

g <- readRDS("Outputs/bipartite_graph.rds")

# Degree of a protein is the number of eczema/psoriasis proteins it shares a STRING edge with.
neighbor_list <- function(protein) {
  partners <- as_ids(neighbors(g, protein))
  paste(sort(partners), collapse = ", ")
}

degrees <- data.frame(
  protein = V(g)$name,
  side = ifelse(V(g)$type, "Eczema/psoriasis", "Other"),
  degree = as.integer(degree(g)),
  neighbors = vapply(V(g)$name, neighbor_list, character(1)),
  stringsAsFactors = FALSE
)
degrees <- degrees[order(degrees$side, -degrees$degree, degrees$protein), ]
rownames(degrees) <- NULL

eczema <- degrees[degrees$side == "Eczema/psoriasis", ]
multiple <- degrees[degrees$side == "Other" & degrees$degree >= 2, ]

cat("Eczema/psoriasis proteins\n")
print(eczema[, c("protein", "side", "degree")], row.names = FALSE)
cat("\nOther proteins connected to more than one eczema/psoriasis protein:",
    nrow(multiple), "\n")
print(multiple, row.names = FALSE)
cat("\nOther proteins connected to exactly one:",
    sum(degrees$side == "Other" & degrees$degree == 1), "\n")

write.csv(degrees, "Outputs/vertex_degrees.csv", row.names = FALSE)
