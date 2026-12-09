# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barry’s Conjecture 27 on Riordan Production Row Polynomials

## Original statement

    For each integer $N\ge 1$, let $B_N=(\binom{i}{j})_{0\le i,j<N}$ be the Pascal matrix (with $\binom{i}{j}=0$ for $j>i$). Let $S_N$ be the identity matrix with its first row replaced by all ones. Define the infinite lower-triangular array $A=(a_{r,k})_{r,k\ge0}$ by taking row $r$ to be the first row of $(B_{r+1}S_{r+1})^{-1}$, padded with zeros.
    
    Set $Q_{i,k}=a_{i+1,k}$, and generate an array $G=(g_{n,k})_{n,k\ge0}$ from the unit row by right multiplication with $Q$, that is,
    $$
    g_{0,k}=\begin{cases}1&k=0,\\0&k>0,\end{cases}
    \qquad
    g_{n+1,k}=\sum_{i=0}^{n}g_{n,i}Q_{i,k}.
    $$
    Write $P_n(X)=\sum_{k=0}^{n}g_{n,k}X^k$ for the polynomial of row $n$.
    
    Prove that for every integer $n\ge0$,
    $$
    P_n(X)=1+(1-X)\sum_{i=0}^{n-1}\prod_{j=0}^{i-1}(1-X+j).
    $$

## Source or original work

    Paul Barry, On the partial sums of Riordan arrays, arXiv:2108.13537v1 (30 August 2021). Section 8, Conjecture 27, printed p. 22. The generated array and its first row polynomials appear on p. 21.

## Definitions and assumptions

    All indices are zero-based. The matrices and polynomials have integer coefficients. Each principal product is invertible over the integers. The row shift in $Q$ follows the generated matrix displayed on p. 21, whose row $1$ is $(2,-1,0,\ldots)$. The production entry $Q_{i,k}$ vanishes for $k>i+1$, so row $n$ has support in columns $0$ through $n$. The notation $(1-X)_i$ in Conjecture 27 is the rising factorial, as in the displayed row polynomials, and is expanded as the finite product above. An empty product is $1$ and an empty sum is $0$.
