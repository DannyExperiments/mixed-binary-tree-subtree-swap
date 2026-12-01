# A subtree bijection for two mixed binary tree patterns

Two mixed patterns with preorder permutation 31245 have equinumerous avoidance classes. Swapping the children at selected vertices gives an explicit bijection preserving both tree size and the number of right edges.

[Complete typeset proof](../paper/main.pdf) · [Submitted argument](SUBMITTED.md) · [Proof source](../paper/main.tex)

An occurrence has a highest vertex. Its two arms are respectively detected by a right edge somewhere and a right child at the subtree root. The forward map swaps exactly the legal child-type pair (2,1), after recursively mapping. Both children in a swap are nonempty, preserving the parent's right-edge contribution and type. The reverse table is recognized after recursion, giving a two-sided inverse.
