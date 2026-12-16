# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Asymptotic linear upper bound for the cumulative pair-sum count of Rosen’s sequence

## Original statement

    For every real $\delta>0$, is it true that $R(x)\le (1+\delta)x$ for all sufficiently large nonnegative integers $x$? The construction gives $R(x)\ge x$, so this is equivalent to $R(x)=x+o(x)$.

## Source or original work

    Paul Erdős, Problems and results on combinatorial number theory III (1977), printed p. 71 (PDF p. 29), paragraph on Kenneth Rosen’s construction.

## Definitions and assumptions

    Take $a_0=0$ and $a_1=1$. For every integer $k\ge 1$, let $a_{k+1}$ be the least nonnegative integer $n$ for which
    \[
    \#\{(i,j):0\le i\le j\le k,\ j\ge 1,\ a_i+a_j\le n\}<n.
    \]
    This recurrence gives a strictly increasing sequence, beginning $0,1,3,5,9,13,17,24,31,38,45,\ldots$. For $x\in\mathbb{N}$, let
    \[
    R(x)=\#\{(i,j):0\le i\le j,\ j\ge 1,\ a_i+a_j\le x\}.
    \]
    Each index pair counts once. The diagonal pairs with $i=j\ge 1$ and the pairs with $i=0<j$ are included.
