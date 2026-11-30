library(igraph)

g <- readRDS("Outputs/bipartite_graph.rds")

# Source: https://r.igraph.org/reference/matching.html
m <- max_bipartite_match(
  g,
  types = V(g)$type,
  weights = E(g)$combined_score
)

# type == TRUE identifies the eczema side of the bipartite graph
eczema <- V(g)$type & !is.na(m$matching)
eczema_names <- V(g)$name[eczema]
partner_names <- unname(m$matching[eczema])

edge_ids <- get_edge_ids(g, as.vector(rbind(eczema_names, partner_names)))
matches <- data.frame(
  eczema = eczema_names,
  partner = partner_names,
  combined_score = E(g)$combined_score[edge_ids]
)
matches <- matches[order(matches$combined_score, decreasing = TRUE), ]
rownames(matches) <- NULL
print(matches)

# Highest-scoring pairs at the top
n <- nrow(matches)
y <- rev(seq_len(n))
scores <- matches$combined_score

# Draw a png to help visualize the matchings
# Source: https://www.irurueta.com/programming-languages/r/base-graphics-and-devices.html
png("Outputs/matching.png", width = 1500, height = 980, res = 160)
par(mar = rep(0.6, 4), family = "sans")
plot.new()
plot.window(xlim = c(-0.55, 1.62), ylim = c(0.4, n + 0.6))

segments(
  0, y, 1, y,
  col = ifelse(scores >= 700, "#1f4e79", "#9aafc2"),
  lwd = 1.4 + 3.2 * (scores - 400) / 600
)

labels <- as.character(scores)
half_width <- strwidth(labels, cex = 0.85) / 2 + 0.015
half_height <- strheight(labels, cex = 0.85) / 2 + 0.04

rect(
  0.5 - half_width, y - half_height,
  0.5 + half_width, y + half_height,
  col = "white", border = NA
)
text(0.5, y, labels, cex = 0.85, col = "#222222")

points(rep(0, n), y, pch = 16, col = "#c45c26", cex = 2.4)
points(rep(1, n), y, pch = 16, col = "#4c6a8a", cex = 2.4)
text(-0.045, y, matches$eczema, adj = 1, cex = 0.95)
text(1.045, y, matches$partner, adj = 0, cex = 0.95)
dev.off()