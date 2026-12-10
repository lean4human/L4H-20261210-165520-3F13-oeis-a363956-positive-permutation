# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A363956 Permutation Conjecture

## Original statement

    Let $p_k$ be the $k$th prime in increasing order, starting with $p_1=2$. For a positive integer $m$, let $\omega(m)$ be the number of distinct prime divisors of $m$. Set $a(1)=1$ and $a(2)=2$. For every $n\ge 3$, let $a(n)$ be the least positive multiple of $p_{\omega(a(n-1))}$ that does not belong to $\{a(1),\ldots,a(n-1)\}$.
    
    Is the resulting sequence a permutation of the positive integers? In other words, for each positive integer $m$, is there exactly one index $n\ge 1$ such that $a(n)=m$?

## Source or original work

    Scott R. Shannon, The On-Line Encyclopedia of Integer Sequences, A363956 (entry author date 29 June 2023), COMMENTS, first sentence. The recurrence is in the entry heading and is illustrated in EXAMPLE.

## Definitions and assumptions

    Indices start at $1$. The prime index in the recurrence is one-based, and repeated factors contribute only once to $\omega$.
