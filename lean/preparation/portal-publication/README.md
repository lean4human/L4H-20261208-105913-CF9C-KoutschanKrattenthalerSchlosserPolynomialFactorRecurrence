# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koutschan–Krattenthaler–Schlosser Conjecture 17 on the recurrence for a determinant’s polynomial factor

## Original statement

    Show that the polynomial factors defined by (8.10) have the following initial values.
    
    $$
    \begin{aligned}
    \operatorname{Pol}_1(x)&=1,\\
    \operatorname{Pol}_2(x)&=\frac{3x^2+31x+60}{3},\\
    \operatorname{Pol}_3(x)&=\frac{9x^4+234x^3+2061x^2+6956x+7680}{9}.
    \end{aligned}
    $$
    
    Prove the following polynomial identity for every integer $n\ge 1$.
    
    $$
    \begin{aligned}
    &3\operatorname{Pol}_{n+3}(x)
    -2\bigl(18n^2+9nx+72n-3x^2-3x+49\bigr)\operatorname{Pol}_{n+2}(x)\\
    &\quad+\bigl(135n^4+108n^3x+810n^3-54n^2x^2+108n^2x+1395n^2\\
    &\qquad\quad-52nx^3-510nx^2-1100nx+120n-9x^4-152x^3-855x^2-1780x-1020\bigr)
    \operatorname{Pol}_{n+1}(x)\\
    &\quad-6(n+1)(n-x-2)(n+x+2)(3n+x+3)(3n+x+5)(3n+x+7)\operatorname{Pol}_n(x)=0.
    \end{aligned}
    $$

## Source or original work

    Christoph Koutschan, Christian Krattenthaler, and Michael J. Schlosser, Determinant evaluations inspired by Di Francesco’s determinant for twenty-vertex configurations, arXiv:2401.08481v1 (16 January 2024). §8, p. 24, Conjecture 17 (recurrence and all three initial values), immediately after Theorem 16, equation (8.10).

## Definitions and assumptions

    Work in $\mathbb{Q}[x]$ with $x$ an indeterminate. For $a\in\mathbb Q[x]$ and nonnegative integer $k$, use the generalized binomial coefficient and rising factorial below. Empty products equal 1.
    
    $$
    \binom{a}{k}=\frac{1}{k!}\prod_{r=0}^{k-1}(a-r),\qquad
    (a)_k=\prod_{r=0}^{k-1}(a+r).
    $$
    
    For each integer $n\ge1$, define the matrix $D_n(x)$ and the normalization $N_n(x)$ by
    
    $$
    D_n(x)=
    \left(
    4^i\binom{x+i+2j+3}{2j+3}
    +\binom{x-i+2j+3}{2j+3}
    \right)_{0\le i,j<n},
    $$
    
    $$
    N_n(x)=
    \left(2\cdot 6^{\binom{n}{2}}\prod_{i=0}^{n-1}\frac{i!}{(2i+3)!}\right)
    (x+2)(x+3)\prod_{i=0}^{n-1}(x+3i+1)_{n-i}.
    $$
    
    Theorem 16, equation (8.10), gives the factorization
    
    $$
    \det D_n(x)=N_n(x)\operatorname{Pol}_n(x).
    $$
    
    The factor $\operatorname{Pol}_n(x)$ is monic of degree $2n-2$. Since $N_n(x)$ is nonzero, this identifies $\operatorname{Pol}_n(x)$ as the exact polynomial quotient.
