# Q4758 — A subtree-swap bijection for (31245,0-1-) and (31245,1-0-)

**Exact source.** Gregor, Mütze and Namrata, *Combinatorial generation via permutation languages. VI. Binary trees*, [version of record](https://doi.org/10.1016/j.ejc.2024.104020), [author copy §8.3, pp. 36–37](https://tmuetze.de/papers/jump6.pdf#page=36), [latest arXiv v4 §9, p. 39](https://arxiv.org/pdf/2306.08420v4#page=39). The paper says, “It remains an open problem to find a bijection between the tree patterns (31245, 0-1-) and (31245, 1-0-),” with the meaning of a bijection between the corresponding avoidance classes. The source discusses left/right subtree containment in §2.2 and draws both patterns in Figure 31. Let A be the first pattern (root-to-left edge noncontiguous, root-to-right edge contiguous), and B the second (the opposite constraints). Each non-root pattern arm is completed by a noncontiguous right edge, as in the catalog's statement. Namrata's [thesis §4.9, printed p. 141](https://wrap.warwick.ac.uk/id/eprint/190281/1/WRAP_Theses_Namrata_2024.pdf) repeats the challenge.

**Result.** The two avoidance classes admit an explicit size-preserving bijection. It also preserves the number of right edges.

## Proof

Classify a subtree by its right edges:

- Type 0: no right edge anywhere; includes the empty tree.
- Type 1: a right edge somewhere, but no right child at its root.
- Type 2: a right child at its root.

At any host vertex r with left and right subtrees L and R, an A occurrence rooted there exists exactly if L contains a right edge somewhere and the root of R has a right child. For the forward implication take the specified a,b,c,d; a-to-b descends first by a right edge and c-to-d does too. Conversely, use the endpoints of any right edge in L for a,b, and use the root of R and its right child for c,d. They lie on disjoint sides of r. The B criterion is exactly the reverse locality: the root of L has a right child and R contains a right edge somewhere. Therefore:

- A forbids root child-type pairs (1,2), (2,2).
- B forbids root child-type pairs (2,1), (2,2).

A tree avoids A (respectively B) if and only if both subtrees avoid A (respectively B) and the ordered root pair is not forbidden. Every occurrence has a highest vertex, so there are no other interactions to check.

Define F on A-avoiders recursively: fix the empty tree, apply F to both subtrees, and swap them precisely when their original types are (2,1). By induction the transformed subtrees avoid B and have unchanged types and emptiness. Swapping (2,1) produces (1,2); all other A-legal pairs are B-legal unchanged. Thus the resulting tree avoids B. If a swap occurs both children are nonempty, so the existence of a right child of the parent is unchanged. The total number of right edges is the sum from its two subtrees plus the indicator that the right subtree is nonempty. Consequently it, the whole-tree type, emptiness, and the number of vertices are preserved.

On B-avoiders define G the same way but swap precisely (1,2). This maps to the A-avoiders by the reverse table. Since subtree types survive both transformations, the inverse recognizes exactly those swaps made by the forward map. Induction on size gives GF=FG=id. This proves the claim for all sizes including zero.

As a counting cross-check, if F(z) denotes either counting series including the empty tree, the series for no right edges is 1/(1−z), and for no right child at the root (including empty) is 1+zF(z). The forbidden ordered pairs give the identical equation
```
F = 1 + z F² − z (F − 1/(1−z))(F − 1 − zF).
```
The bijection is independent of this equation.

## Source and prior-art screen (2026-11-30)

The DOI version-of-record indexed text retains the exact open bijection; its direct full-text response was blocked. The corresponding full author-hosted PDF and author v4 were accessible. Section 8.3/Table 3 gives an earlier proven bridge linking (31245,0-1-) with (12534,1-0-), and other bridges within the two groups; the cross-group entry is marked question mark. Matching finite tables and a candidate Motzkin-path sequence do not prove the equality or supply this cross-bijection. Checked exact pattern strings, the author/dissertation pages, and nearby permutation-pattern equivalence work. [Burstein–Han–Kitaev–Zhang](https://emis.de/ft/35417) addresses sets of classical permutation patterns, not the mixed parent–child condition here. The direct simultaneous child-type argument is not an invocation of the purely contiguous or purely noncontiguous generating-function results. No earlier resolution found in the sources checked; no claim of exhaustive priority.

Replay: python replay.py enumerates all ordered binary trees up to size 11, tests the unexpanded occurrence definitions on vertex addresses, and checks both inverse identities and the right-edge statistic.
