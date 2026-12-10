# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s two-column array recurrence in OEIS A235291

## Original statement

    For each positive integer $n$, let $a(n)$ count the $(n+1)\times 2$ arrays with entries in $\{0,1,2,3\}$ in which every contiguous $2\times 2$ block satisfies the following condition. The absolute value of the difference between the sum on its main diagonal and the sum on its antidiagonal is $3$.
    
    Does the following recurrence hold for every integer $n\ge 5$?
    
    $$
    a(n)=14a(n-2)-48a(n-4).
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A235291. The AUTHOR line is dated 5 January 2014. See the first FORMULA line, NAME and OFFSET in revision 11 (18 June 2022).

## Definitions and assumptions

    Rows and columns are indexed, and each distinct filling is counted once. The sequence starts at $n=1$, so the first complete recurrence window is at $n=5$. Evaluate the recurrence in $\mathbb{Z}$.
