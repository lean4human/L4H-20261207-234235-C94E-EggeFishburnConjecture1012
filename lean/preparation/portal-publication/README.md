# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Egge’s Conjecture 10.12 on Fishburn permutations avoiding 1243 and 3124

## Original statement

    A permutation of length $n$ lists $1,\ldots,n$ exactly once each. It contains a classical pattern if it has a subsequence of the same length and relative order. It avoids the pattern if it contains no such subsequence. A permutation $\pi$ is Fishburn if there are no indices $1\le i<i+1<j\le n$ such that $\pi_i=\pi_j+1<\pi_{i+1}$.
    
    Let $F_n(1243,3124)$ be the set of Fishburn permutations of length $n$ avoiding both $1243$ and $3124$. Let $S_n(231,4123)$ be the set of all permutations of length $n$ avoiding both $231$ and $4123$.
    
    For every integer $n\ge0$, Egge conjectures that
    $$|F_n(1243,3124)|=|S_n(231,4123)|.$$

## Source or original work

    Eric S. Egge. Pattern-Avoiding Fishburn Permutations and Ascent Sequences. arXiv:2208.01484v1 (2022). DOI 10.48550/arXiv.2208.01484. §10, Conjecture 10.12 and the following paragraph, p. 37. Definitions in §1, pp. 1–3.

## Definitions and assumptions

    $n$ is a nonnegative integer. At $n=0$ each class contains the empty permutation. The classical avoidance conditions use subsequences, and the Fishburn condition applies to the first class.
