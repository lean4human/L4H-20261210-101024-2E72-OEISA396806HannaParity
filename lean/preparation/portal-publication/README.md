# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for OEIS A396806

## Original statement

    Let $a(n)$ be the coefficients of OEIS A396806 in the exponential generating function
    
    $$A(x)=\sum_{n\ge 1}a(n)\frac{x^n}{n!},\qquad A(x)=x\exp\!\left(A^{\circ 6}(x)\right).$$
    
    Prove that for every positive integer $n$, $a(n)$ is odd if and only if $n$ is odd.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A396806 (2026), first conjecture in COMMENTS and equation (1.b) in FORMULA.

## Definitions and assumptions

    Work in $\mathbb Q[[x]]$ with $A(0)=0$. Define $A^{\circ 0}(x)=x$ and $A^{\circ(k+1)}(x)=A(A^{\circ k}(x))$ for $k\ge 0$. The exponential is the formal series $\exp(t)=\sum_{j\ge 0}t^j/j!$. For $n\ge 1$, the natural number $a(n)$ satisfies $a(n)=n!\,[x^n]A(x)$, where $[x^n]A(x)$ is the ordinary coefficient of $x^n$.
