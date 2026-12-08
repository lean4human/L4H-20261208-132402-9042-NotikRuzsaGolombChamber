# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Notik’s question on unique chamber optimality of Ruzsa Golomb rulers

## Original statement

    For every prime $p$, every primitive root $h$ modulo $p$, every multiplier $u$ coprime to $N=p(p-1)$, and every largest-gap cut of the multiplied Ruzsa residue set described below, let $0=x_0<\cdots<x_{p-2}$ be the resulting integer ruler. Is it the unique shortest real ruler in its own difference-order chamber?
    
    Precisely, the ruler itself must belong to that chamber. For every real ruler $0=y_0<\cdots<y_{p-2}$ in the chamber, if $y_{p-2}\le x_{p-2}$, must $y_i=x_i$ hold for every $i$?

## Source or original work

    Esther Notik, arXiv:2611.22656v1 (preprint dated 17 November 2026), §10, last bullet, p. 8, asking the Ruzsa-family analogue of §7. See Definition 1 (§1), §2 for chambers, and §7 for largest-gap cuts and uniqueness.

## Definitions and assumptions

    For each $i\in\{0,\ldots,p-2\}$, take the unique residue $s_i$ modulo $N$ specified by the Chinese remainder theorem:
    $s_i\equiv i\pmod{p-1}$ and $s_i\equiv h^i\pmod p$. Form the cyclic set of residues $D_u=\{u s_i\bmod N:0\le i\le p-2\}$. Cut at any largest gap between consecutive residues in the circular order, including the wraparound gap. Read the remaining marks in cyclic order, translating the first retained mark to $0$. If largest gaps tie, every such cut is allowed. For a one-mark cyclic set the gap is the full circumference.
    
    For the reference ruler write $d_x(i,j)=x_j-x_i$ for each labelled pair $0\le i<j\le p-2$. These distances must be pairwise distinct. A real ruler lies in this chamber exactly when all its labelled distances satisfy $d_y(i,j)\ge 1$, and for every two labelled pairs,
    $d_x(i,j)<d_x(k,l)$ implies $d_y(k,l)-d_y(i,j)\ge 1$.
    Thus the real marks are 1-separated in the sense of Notik’s Definition 1 and preserve the order of the reference differences. Length is the last mark, since the first mark is fixed at zero.
