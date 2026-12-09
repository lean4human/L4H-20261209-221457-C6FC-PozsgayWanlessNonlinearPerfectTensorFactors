# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Perfect factors in nonlinear classical six-leg tensor decompositions (Pozsgay–Wanless)

## Original statement

    Let $X$ be a finite alphabet of size $D\ge 2$ and let $A,B,C\colon X^2\to X^2$ be arbitrary functions. For each $(x,y,z)\in X^3$, define
    $$
    (u,v)=A(x,y),\qquad (p,w)=B(u,z),\qquad (q,r)=C(v,w).
    $$
    Form the six-column array with rows $(x,y,z,p,q,r)$ indexed by all input triples. If it is an index-one orthogonal array of strength $3$, must the four-column graph of each of $A,B,C$ be an index-one orthogonal array of strength $2$?

## Source or original work

    Balázs Pozsgay and Ian M. Wanless, Tensor network decompositions for absolutely maximally entangled states, Quantum 8 (2024), 1339. DOI 10.22331/q-2024-05-08-1339. arXiv:2308.07042v3, 30 April 2024. §5, p. 11, the paragraph ending “It is an open question whether this statement is true in the nonlinear case for k = 6.”

## Definitions and assumptions

    An index-one orthogonal array of strength $s$ is an array in which every choice of $s$ distinct columns contains each ordered $s$-tuple from $X^s$ in exactly one row. For a gate $F\colon X^2\to X^2$, its four-column graph has one row $(a,b,c,d)$ for each input $(a,b)$, where $(c,d)=F(a,b)$. These arrays have $D^3$ and $D^2$ rows for the circuit and a gate, respectively. The order of the gates is $C^{(23)}B^{(13)}A^{(12)}$ as in equation (4.2), with $A$ applied first.
