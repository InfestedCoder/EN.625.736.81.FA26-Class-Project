# Final Presentation Outline

Exploring Eczema Associated Protein Interactions Through Graph Theory

Daphne Shaw and Jeff Ginn

## Introduction

- Group: Daphne Shaw and Jeff Ginn.
- Application: periostin partners in an epidermal model of atopic dermatitis 
- The study lists 143 proteins. Nine are already associated with eczema or psoriasis. The rest are other partners.
- Question: among STRING interactions between those two groups, which connections matter?
- Methods: maximum-weight bipartite matching, minimum vertex cover, and vertex degree.

## Theory 

- Bipartite graph: one side is the nine eczema/psoriasis proteins, the other side is the remaining proteins. An edge exists only when STRING reports an interaction between the two sides. Edges carry the STRING combined score as a weight.
- Maximum-weight matching: a set of edges with no shared vertex that maximizes the total score. Each eczema protein is paired with at most one partner.
- Maximum cardinality matching: the largest such set, ignoring scores. König's theorem says that, in a bipartite graph, this size equals the size of a minimum vertex cover.
- Minimum vertex cover: the smallest set of proteins that touches every edge.
- Degree: for a protein on the other side, the number of the nine it connects to.
- What these methods tell us:
  - The matching names one high-scoring partner for each of the nine.
  - The cover asks whether any smaller set accounts for every interaction.
  - Degree finds proteins shared by several of the nine, which a matching of size 9 cannot show, because each protein is used at most once.


## Application

- Data: supplementary spreadsheet of 143 proteins, mapped to human STRING v12.5.
- Cutoff: combined score 400. A cutoff of 700 left 11 bipartite edges, so the reported graph uses the medium-confidence cutoff.
- Show the bipartite graph (`Outputs/bipartite_graph.png`): 57 proteins, 64 edges, 9 on the eczema side and 48 on the other side.
- Show the weighted matching (`Outputs/matching.png`). All nine are matched. Total weight 6131. Highest pairs: SDC4–GPC1 (974), HSP90AA1–HSPE1 (955), S100A7–SERPINB3 (818).
- Show the cover (`Outputs/minimum_vertex_cover.csv`). The matching has size 9, so the cover has size 9. The cover is exactly the nine eczema/psoriasis proteins.
- Show the degrees (`Outputs/vertex_degrees.csv`). HSP90AA1 has 30 partners. Ten proteins on the other side connect to more than one of the nine. IL1RN and SERPINB3 connect to four. The other 38 connect to one.
- Quick overview of the scripts and the igraph library: `spreadsheetanalysis.Rmd`, `buildgraph.R`, `verifygraph.R`, `maxmatching.R`, `minvertexcover.R`, `vertexdegree.R`.

## Closing

- The weighted matching ranks one partner per eczema protein. The cover says those nine proteins are already the smallest set that meets every edge. Degree shows the shared partners the matching leaves out, especially HSP90AA1, IL1RN, and SERPINB3.