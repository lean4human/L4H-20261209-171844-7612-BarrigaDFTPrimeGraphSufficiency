# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barriga et al.’s prime-dimension graph sufficiency conjecture for the discrete Fourier transform

## Original statement

    Let $N$ be prime and let $G$ be a connected simple undirected graph on $N$ vertices. Suppose its number of edges satisfies
    $$
    \binom{N-1}{2}\le |E(G)|\le \binom{N}{2}.
    $$
    
    Can every such $G$ realize the normalized $N$-dimensional discrete Fourier transform in a single interaction stage? Equivalently, does every such $G$ admit a coupling matrix $C$, input and output permutations $\tau,\sigma$, and unit-modulus factors $b_k,a_j$ satisfying
    $$
    a_j\bigl(e^{-iC}\bigr)_{\sigma(j),\tau(k)}b_k
    =\frac{1}{\sqrt{N}}\exp\!\left(-\frac{2\pi i\,jk}{N}\right)
    \qquad (0\le j,k<N).
    $$

## Source or original work

    Edgar Barriga, Camila Muñoz, Alejandro Muñoz, Santiago Rojas-Rojas, Pablo Solano, Carla Hermann-Avigliano, and Aldo Delgado, N-dimensional discrete Fourier transform via bosonic Hamiltonian, arXiv:2609.05644 (v1, 4 September 2026). §III.D, printed and PDF p. 11, first conjecture, Eq. (40) and Table I.

## Definitions and assumptions

    Index the vertices by $0,\ldots,N-1$. The real symmetric matrix $C$ has arbitrary real diagonal entries $C_{jj}$ (propagation constants). For $j\ne k$, $C_{jk}\ne 0$ if and only if $\{j,k\}\in E(G)$. The interaction length is absorbed into $C$. Both $\sigma$ and $\tau$ permute $\{0,\ldots,N-1\}$, and $|a_j|=|b_k|=1$ for all indices.
