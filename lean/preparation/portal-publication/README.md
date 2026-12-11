# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barry’s Conjecture Twenty-Two on Rueppel Hankel Determinants

## Original statement

    Let $H_n=D_n(c)$ be the Hankel determinant of the complement and let $h_n=D_n(d)$ be the Hankel determinant of the first differences. Barry conjectured that for every $n\ge 0$,
    $$
    |h_n|=\sqrt{|H_{n+1}|-|H_n|}.
    $$
    The square root is the nonnegative real square root, so the claim includes nonnegativity of the radicand at every index.
    
    The printed claim has a counterexample at $n=2$. Direct calculation gives $h_2=1$, $H_2=-1$, and $H_3=0$, so the radicand is $-1$.

## Source or original work

    Paul Barry, Conjectures and results on some generalized Rueppel sequences, second arXiv version, July 2021. Section Five, Conjecture Twenty-Two, page fourteen.

## Definitions and assumptions

    Let $(r_m)_{m\ge 0}$ be the Rueppel sequence. Its term $r_m$ equals $1$ if $m=2^k-1$ for some integer $k\ge 0$, and equals $0$ otherwise. Set $c_m=1-r_m$ and $d_m=r_{m+1}-r_m$ for each $m\ge 0$. For an integer sequence $a=(a_m)_{m\ge 0}$, define its Hankel determinant at index $n\ge 0$ by
    $$
    D_n(a)=\det\bigl(a_{i+j}\bigr)_{0\le i,j\le n}.
    $$
    The determinant is taken over the integers and the matrix has size $(n+1)\times(n+1)$.
