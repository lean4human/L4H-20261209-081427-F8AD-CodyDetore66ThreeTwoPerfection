# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The (3,2)-Perfection Problem (Cody–Detore Question 6.6)

## Original statement

    Which simple graphs are $(3,2)$-perfect? In an induced subgraph $H$ of $G$, the perfection equality is
    $$
    \chi^3_2(H)=\left\lceil\frac{\omega^3_2(H)}{2}\right\rceil.
    $$
    Does this equality hold in every nonempty induced subgraph of $G$ exactly when $G$ admits a two-subcoloring? Does the same characterization hold for all induced subgraphs if the empty graph is given chromatic number zero? If positive palettes are required even for the empty induced subgraph, is the class of $(3,2)$-perfect graphs empty?

## Source or original work

    Brent Cody and Rose Detore, Metric general position extensions of classical graph invariants and perfection, arXiv:2601.04351v2 (2026), DOI 10.48550/arXiv.2601.04351. Section 6, p. 21, Question 6.6. The defining invariants and equality are in Definition 1.1(2)–(3), p. 2, and Definition 3.1, p. 8.

## Definitions and assumptions

    The graph $G$ may be finite or infinite. All shortest paths used for an induced subgraph $H$ are computed in $H$ and have at most two edges. The $(3,2)$-clique number $\omega^3_2(H)$ is the supremum of the sizes of vertex sets whose every three-element subset lies on one such path. The path may vary with the subset. The $(3,2)$-chromatic number $\chi^3_2(H)$ is the least positive palette size for a coloring in which each such path contains fewer than three vertices of any one color. The equality requires a finite admissible palette. The zero-palette convention also admits zero colors for the empty graph. A two-subcoloring assigns one of two labels to each vertex of $G$ so that every connected component of the graph induced by a single label is a clique. Either label may be unused.
