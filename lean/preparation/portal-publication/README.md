# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chruściński–Denisov–Tarnowski–Życzkowski Conjecture 3 for purely dissipative GKLS generators

## Original statement

    Let $N,m$ be natural numbers. For $1\le k\le m$, let $\gamma_k\ge 0$ be real and let $L_k\in M_N(\mathbb C)$ satisfy $\operatorname{tr}(L_k)=0$. Define the purely dissipative GKLS generator by
    $$
    \begin{aligned}
    \mathcal D_L(\rho)
      &= L\rho L^\dagger-\tfrac12\bigl(L^\dagger L\rho+\rho L^\dagger L\bigr),\\
    \mathcal L(\rho) &= \sum_{k=1}^{m}\gamma_k\mathcal D_{L_k}(\rho).
    \end{aligned}
    $$
    Define the pure-state scale by
    $$
    \nu=\sup_{\|\psi\|_2=1}
         \bigl|\psi^\dagger\mathcal L(\psi\psi^\dagger)\psi\bigr|.
    $$
    If $\nu>0$, does every $\lambda\in\mathbb C$ and every nonzero $X\in M_N(\mathbb C)$ satisfying $\mathcal L(X)=\lambda X$ obey
    $$
    \left|1+\frac{\lambda}{\nu}\right|\le 1.
    $$
    This asks whether the spectrum of $\mathcal L/\nu$ lies in the closed disk of radius $1$ centered at $-1$.

## Source or original work

    Dariusz Chruściński, Sergey Denisov, Wojciech Tarnowski and Karol Życzkowski, Spectral Delineation of Markov Generators: Classical vs Quantum, arXiv:2504.07903v1 (2025). §5 “Beyond complete positivity”, p. 19, Conjecture 3 and Eq. (88). The GKLS formula is Eq. (6), p. 3. The purely dissipative scope is stated on pp. 4 and 12.

## Definitions and assumptions

    Here $L^\dagger$ denotes conjugate transpose, and $\|\psi\|_2=1$ means $\sum_{i=1}^{N}|\psi_i|^2=1$. The generator has Hamiltonian part $H=0$. For $N\ge 1$, the supremum equals the maximum in Eq. (88) by continuity on the compact unit sphere. The eigenmatrix condition uses the full complex matrix space. Zero rates can be omitted, and the dimension-zero case in Lean has no nonzero eigenmatrix.
