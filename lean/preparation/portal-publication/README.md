# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lee–Liu Conjecture 3.7 on the integer {2}-domination number of four-row grids

## Original statement

    Let $G_{4,n}=P_4\square P_n$, where $P_t$ is the path on $t$ vertices. The integer $\{2\}$-domination number $\gamma_{\{2\}}(G_{4,n})$ is the minimum total weight $\sum_{v\in V(G_{4,n})} f(v)$ of an integer $\{2\}$-dominating function. Prove that for every integer $n\ge 49$,
    $$\gamma_{\{2\}}(G_{4,n})=2n-\left\lfloor\frac{n-9}{10}\right\rfloor.$$

## Source or original work

    Jia-Ying Lee and Chia-An Liu posed Conjecture 3.7 in The integer {2}-domination number of grids (arXiv:2502.00134v1, January 31, 2025, p. 18). Theorem 3.6 of that version gives the exact values for widths from 1 to 100.

## Definitions and assumptions

    An integer $\{2\}$-dominating function assigns $f(v)\in\{0,1,2\}$ to each vertex and satisfies $\sum_{u\in N[v]}f(u)\ge 2$ for every vertex $v$. The closed neighbourhood $N[v]$ consists of $v$ and its neighbours. Section 1 also defines integer domination using nonnegative integer values. Replacing each value by $\min(f(v),2)$ preserves feasibility and can only decrease total weight, so both formulations have the same minimum.
