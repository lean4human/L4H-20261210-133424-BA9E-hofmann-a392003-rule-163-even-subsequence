# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hofmann’s Rule 163 even-subsequence conjecture (OEIS A392003)

## Original statement

    For every positive integer $m$, let
    $$B(m)=\frac{7\cdot 2^m-9+5(-1)^m}{6}.$$
    Start Wolfram’s elementary cellular automaton Rule 163 on $\mathbb{Z}$ with only the cell at $0$ ON. Let $A(n)$ be the integer encoded by the cells at positions $-n,-n+1,\ldots,n$ at time $n$, read from left to right in binary.
    
    Is it true that $B(2n)=A(n)$ for every integer $n\ge 1$?

## Source or original work

    Karl-Heinz Hofmann, The On-Line Encyclopedia of Integer Sequences, A392003 (entry dated December 26, 2025), FORMULA, first line. OEIS A266753 defines the cellular automaton sequence.

## Definitions and assumptions

    ON and OFF are encoded by $1$ and $0$. Every cell of the integer lattice updates synchronously. For left, center and right bits $l,c,r$, the new bit is bit $4l+2c+r$ of $163$, counting from bit $0$ at the least significant end. In the finite encoding for $A(n)$, position $n$ has weight $1$. The formula for $B$ uses exact rational division.
