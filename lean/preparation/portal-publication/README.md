# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin–Barker OEIS A185858 conjectures on binary array counts

## Original statement

    For each integer $n\ge 1$, let $C_n$ count the binary arrays with $n+2$ rows and three columns in which any two horizontally or vertically adjacent contiguous $3\times3$ subblocks have unequal ordinary traces. Each trace is the sum of the three main diagonal entries, taken in the integers. Put $a(n)=C_n/128$ and $A(x)=\sum_{n\ge1} a(n)x^n$ in $\mathbb{Q}[[x]]$.
    
    Prove Barker's two conjectured formulas
    $$
    A(x)=\frac{2x(2+3x)}{1-4x-9x^2},
    $$
    and, for every $n\ge 1$,
    $$
    a(n)=\frac{(2-\sqrt{13})^n(-4+\sqrt{13})+(2+\sqrt{13})^n(4+\sqrt{13})}{3\sqrt{13}}.
    $$

## Source or original work

    R. H. Hardin, OEIS A185858 (5 February 2011). Colin Barker, two conjectures dated 17 April 2018 in FORMULA. OEIS A185858, revision 9, FORMULA, both lines of the block “Conjectures from Colin Barker, Apr 17 2018”. NAME and OFFSET define the count and the positive indices.

## Definitions and assumptions

    The entries are in $\{0,1\}$. Count each array by its entries at fixed positions within ordinary nonperiodic boundaries. Two blocks are neighbors when their upper-left corners differ by one row in the same column or by one column in the same row. Three columns leave one column of $3\times3$ block origins, so the condition compares consecutive row origins. Divide $C_n$ by $128$ in $\mathbb{Q}$ and take the constant coefficient of $A(x)$ to be zero. Interpret the closed form over the reals using the nonnegative square root.
