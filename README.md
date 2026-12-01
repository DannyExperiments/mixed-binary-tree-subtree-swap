# A subtree bijection for two mixed binary tree patterns

[![Repository verification](https://github.com/DannyExperiments/mixed-binary-tree-subtree-swap/actions/workflows/verify.yml/badge.svg)](https://github.com/DannyExperiments/mixed-binary-tree-subtree-swap/actions/workflows/verify.yml) [![Exact diagnostic](https://github.com/DannyExperiments/mixed-binary-tree-subtree-swap/actions/workflows/diagnostics.yml/badge.svg)](https://github.com/DannyExperiments/mixed-binary-tree-subtree-swap/actions/workflows/diagnostics.yml) [![Partial Lean verification](https://github.com/DannyExperiments/mixed-binary-tree-subtree-swap/actions/workflows/lean.yml/badge.svg)](https://github.com/DannyExperiments/mixed-binary-tree-subtree-swap/actions/workflows/lean.yml) [![PDF build](https://github.com/DannyExperiments/mixed-binary-tree-subtree-swap/actions/workflows/pdf.yml/badge.svg)](https://github.com/DannyExperiments/mixed-binary-tree-subtree-swap/actions/workflows/pdf.yml) [![DOI](https://img.shields.io/badge/DOI-10.5281%2Fzenodo.24719327-blue)](https://doi.org/10.5281/zenodo.24719327)

Two mixed patterns with preorder permutation 31245 have equinumerous avoidance classes. Swapping the children at selected vertices gives an explicit bijection preserving both tree size and the number of right edges.

[Paper (PDF)](paper/main.pdf) · [Proof](proof/PROOF.md) · [Original question](https://doi.org/10.1016/j.ejc.2024.104020) · [Literature audit](audits/LITERATURE.md)

## Explore the proof in 3D

![Illustrated mathematical example](figures/guide.gif)

[Download the interactive guide](figures/guide.html) and open it locally to rotate the example.

Compare the two roots. Each has two children. One child has a right child; the other has a right edge deeper down. Swapping these two subtrees preserves all three right edges.

## Verification

The partial Lean check covers the recursive tree involution and preservation of size and right-edge count for the encoded avoidance predicates. [Replay instructions](REPRODUCIBILITY.md) · [Mathematical review](audits/REFEREE.md) · [AI disclosure](AI_DISCLOSURE.md)
