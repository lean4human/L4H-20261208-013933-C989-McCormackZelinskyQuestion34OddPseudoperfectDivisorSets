# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    McCormack and Zelinsky’s Question 34 on odd primitive non-deficient numbers and pseudoperfect divisor sets

## Original statement

    Does there exist an odd primitive non-deficient positive integer $n$ and a pseudoperfect divisor set $S_1$ for $n$ such that $1\in S_1$ and $A(S_1,n)>C(S_1,n)$?

## Source or original work

    Tim McCormack and Joshua Zelinsky, Weighted Versions of the Arithmetic-Mean-Geometric Mean Inequality and Zaremba’s Function, arXiv:2312.11661v4 (14 September 2026), §4, Question 34, printed p. 15. The same question appeared as Question 35 in v1 (18 December 2023).

## Definitions and assumptions

    Write $\sigma(m)$ for the sum of the positive divisors of $m$. Primitive non-deficiency means $\sigma(n)\ge 2n$ and $\sigma(d)<2d$ for every positive proper divisor $d$ of $n$. The paper’s $S_1$ is a subset of the positive divisors of $n$ of sum $2n$, with $n$ allowed as a member. No closure under $d\mapsto n/d$ is required. With Euler’s totient $\varphi$ and the natural logarithm,
    $$
    A(S_1,n)=\sum_{d\in S_1}\frac{d}{2n}\log\varphi(d),\qquad
    C(S_1,n)=\log\!\left(\sum_{d\in S_1}\frac{\varphi(n/d)}{2d}\right).
    $$
