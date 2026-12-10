# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Guo–Jin conjecture on maximum single-party entropy under LOCC

## Original statement

    Let $\psi$ be a normalized pure state of $n$ parties, each with local Hilbert space $\mathbb{C}^d$. For each party $i$, let $\rho_i(\psi)=\operatorname{Tr}_{\ne i}(|\psi\rangle\langle\psi|)$ be its reduced density matrix. Define
    
    $$
    M(\psi)=\max_{1\le i\le n} S\bigl(\rho_i(\psi)\bigr),
    \qquad S(\rho)=-\operatorname{Tr}(\rho\log_2\rho).
    $$
    
    Choose any party $j$ and a finite local measurement with Kraus operators $K_1,\ldots,K_m$ acting on that party. Write $\phi_r=(K_r)_j\psi$ for the unnormalized outcome vector and $p_r=\|\phi_r\|^2$ for its probability. When $p_r>0$, put $\psi_r=\phi_r/\sqrt{p_r}$. Is it always true that
    
    $$
    \sum_{r:p_r>0}p_r\,M(\psi_r)\ \le\ M(\psi).
    $$

## Source or original work

    Yu Guo and Zhi-Xiang Jin, “Measure of entanglement and the monogamy relation: a topical review,” arXiv:2512.21992v1 (26 December 2025). §9.4, p. 88, the conjecture paragraph beginning “We denote the corresponding” and the sentence “we conjecture that”; Eq. (189) and Table 16 are on p. 87.

## Definitions and assumptions

    The physical parameters $n,d,m\ge 1$ are arbitrary. The measurement satisfies $\sum_{r=1}^m K_r^\dagger K_r=I_d$. Here $(K_r)_j$ acts by $K_r$ on party $j$ and by the identity on every other party. Use the spectral convention $0\log_2 0=0$ and give zero-probability outcomes weight zero. This is the $h=S$ case of Eq. (189) tested on a single local measurement, which is an allowed operation under local operations and classical communication (LOCC).
