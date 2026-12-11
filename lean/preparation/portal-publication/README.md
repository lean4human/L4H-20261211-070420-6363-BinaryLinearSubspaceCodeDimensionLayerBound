# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dimension-layer bound for binary linear subspace codes containing the ambient space

## Original statement

    For every integer $n\ge 0$, let $\mathcal C$ be a binary linear subspace code in $\mathbb F_2^n$ that contains the whole space $\mathbb F_2^n$ as a codeword. Prove or disprove that for every integer $k$ with $0\le k\le n$,
    $$
    \left|\{X\in\mathcal C:\dim_{\mathbb F_2}X=k\}\right|\le \binom{n}{k}.
    $$

## Source or original work

    Michael Braun, Tuvi Etzion, and Alexander Vardy, Linearity and Complements in Projective Space. Section Five, Open Problem Two, printed page fifteen of the first arXiv version.

## Definitions and assumptions

    A binary linear subspace code $\mathcal C$ is a set of subspaces of $\mathbb F_2^n$ containing the zero subspace $\{0\}$. There is an operation $\boxplus\colon\mathcal C\times\mathcal C\to\mathcal C$ making $\mathcal C$ an abelian group with identity $\{0\}$ and $X\boxplus X=\{0\}$ for each $X\in\mathcal C$. Every translation by a codeword is an isometry. For all $X,Y,Z\in\mathcal C$,
    $$
    d_S(X\boxplus Y,X\boxplus Z)=d_S(Y,Z),\qquad
    d_S(U,V)=\dim_{\mathbb F_2}U+\dim_{\mathbb F_2}V-2\dim_{\mathbb F_2}(U\cap V),
    $$
    where the distance formula applies to all ambient subspaces $U,V$. The coefficient $\binom{n}{k}$ is the ordinary binomial coefficient.
