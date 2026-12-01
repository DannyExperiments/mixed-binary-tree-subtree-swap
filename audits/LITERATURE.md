# #149 · Q4758 · A bijection of two mixed binary-tree avoidance classes

**Verdict and confidence.** High confidence in the exact source and pattern match. Moderate confidence that the explicit right-edge-preserving bijection is distinct from the primary results checked on 1 December 2026.

## Exact statement

Petr Gregor, Torsten Mütze and Namrata, *Combinatorial generation via permutation languages. VI. Binary trees*, Eur. J. Combin. 122 (2024), 104020, §8.3 at the end, printed pp. 36–37 in the author copy, explicitly ask for a bijection of the avoidance classes of $(31245,0\text{-}1\text{-})$ and $(31245,1\text{-}0\text{-})$. Section 9, p. 39, asks the same via a possible path bijection. Section 2.2 gives the orientation of noncontiguous descents and Figure 31 gives the two mixed patterns. Confirmed the same open Wilf comparison in Namrata’s University of Warwick dissertation §4.9, printed p. 141/PDF p. 158. [Version of record](https://doi.org/10.1016/j.ejc.2024.104020) · [Author v4, §8.3](https://arxiv.org/pdf/2306.08420v4#page=36) · [Author v4, §9](https://arxiv.org/pdf/2306.08420v4#page=39) · [Warwick dissertation](https://wrap.warwick.ac.uk/id/eprint/190281/1/WRAP_Theses_Namrata_2024.pdf#page=158)

    Pattern A, rooting at r                 Pattern B, rooting at r
          r                                      r
     L ↙   ↘ R                              L ↙   ↘ R
       a     c (immediate)       (immediate) a     c
        ↘ b   ↘ d                             ↘ b   ↘ d
    Both final descents head into the right subtree of their parent.

## Closest prior work

- The journal article's Table 3 lists coinciding initial counts and marks the relevant cross-class comparison as conjectural. Section 8.3 and Figure 31 contain earlier bijections within each class cluster, including transfers to nearby 12534 patterns, but explicitly retain the requested cross-cluster bridge. Its Lemma 23 identifies a different mixed pattern, $(12435,10\text{-}\text{-})$, with the OEIS A176677 enumeration; coinciding counts for short trees and the same OEIS marker are insufficient to deduce the target bijection. [Author v4, Table 3](https://arxiv.org/pdf/2306.08420v4#page=22) · [Author v4, §§8–9](https://arxiv.org/pdf/2306.08420v4#page=36)
- The same authors’ ISAAC 2023 extended abstract is a preliminary source for the mixed-pattern framework and its short-pattern table. The classical contiguous and noncontiguous counting methods discussed in the article use uniform edge conditions. The article’s mesh-pattern encoding Theorem 2 supplies translations of these mixed conditions. It supplies no equality of the resulting pair of mesh-pattern avoidance classes. [ISAAC 2023, article 33](https://doi.org/10.4230/LIPIcs.ISAAC.2023.33) · [Journal article, Theorem 2](https://doi.org/10.1016/j.ejc.2024.104020)

The proof contributes a local bijection. A subtree has no right edge, has a right edge away from its root but no right child at its root, or has a right child at its root. The two patterns forbid the opposite asymmetric ordered pairs of child types, together with the same pair of type-two children. Swapping exactly the asymmetric pair recognized by the inverse gives a recursive bijection preserving size and total right edges. Queries used both literal pattern strings, authors and DOI, the equivalent avoidance wording, the Motzkin sequence and nearby tree- and mesh-pattern equivalences. No earlier matching cross-bijection was located in these sources.
