# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Stephan’s closed form for the harmonic-mean numerator sequence

## Original statement

    Prove that for every positive integer $m$,
    $$
    a(3m)=\frac{3}{2}\,8^m,\qquad a(3m+1)=3\cdot 8^m,\qquad a(3m+2)=2\cdot 8^m.
    $$

## Source or original work

    OEIS A107928, FORMULA. Zak Seidov contributed the sequence on June 10, 2005. Ralf Stephan proposed the three residue-class formulas in the conjecture line dated December 1, 2010.

## Definitions and assumptions

    Let $(a(n))_{n\ge 1}$ be the sequence of natural numbers with $a(1)=2$, $a(2)=3$, and, for each $n\ge 3$,
    $$
    a(n)=\operatorname{num}\!\left(\frac{2a(n-1)a(n-2)}{a(n-2)+a(n-1)}\right).
    $$
    Here $\operatorname{num}(q)$ is the numerator of the rational number $q$ written in lowest terms with positive denominator.
