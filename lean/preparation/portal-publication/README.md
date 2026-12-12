# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A cycle-refining bijection for odd-order and parity-admissible permutations

## Original statement

    Give a uniform explicit bijection $\Phi_n\colon O_n\to P_n$ for every nonnegative integer $n$, and describe a natural integer-valued statistic $s_n$ on the odd-order permutations. Give the forward and inverse rules and prove that they are inverse on the indicated classes and that
    $$
    s_n(\pi)=\operatorname{cyc}(\Phi_n(\pi)) \qquad(\pi\in O_n).
    $$
    Describe the statistic directly in terms of the source permutations and explain its combinatorial meaning. Here $\operatorname{cyc}$ counts all cycles, including fixed points.

## Source or original work

    Vencislav Popov, preprint on generalized Bell and Stirling numbers (2026). Section Nine, second subsection, printed page twenty-nine. The same question is stated after Proposition Six dot Eight on printed page twenty.

## Definitions and assumptions

    Let $n\ge 0$ and write $[n]=\{1,\ldots,n\}$, with $[0]=\varnothing$. Let $O_n$ be the permutations of $[n]$ of odd order, equivalently the permutations whose cycle lengths are all odd. Let $P_n$ be the parity-admissible permutations of $[n]$. For each even integer $e$ with $2\le e\le n$, delete all entries larger than $e$ from the cycles of $\rho$, dropping empty cycles, and denote the resulting permutation of $[e]$ by $\rho|_{[e]}$. The condition for $\rho$ to belong to $P_n$ is that $\rho|_{[e]}(e-1)\ne e$ for every such $e$.
