# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Closed form for the centered double binomial sum with a cubic product weight

## Original statement

    For every nonnegative integer $n$, the following identity holds.
    
    $$
    \sum_{i=-n}^{n}\sum_{j=-n}^{n}
      \binom{2n}{n+i}\binom{2n}{n+j}\lvert i^3j^3(i^2-j^2)\rvert
    =
    \frac{2n^4(n-1)(3n^2-6n+2)}{(2n-1)(2n-3)}
      \binom{2n}{n}^{2}.
    $$

## Source or original work

    Richard P. Brent, Hideyuki Ohtsuka, Judy-anne H. Osborn, and Helmut Prodinger posed the conjecture in “Some Binomial Sums Involving Absolute Values,” arXiv:1411.1477v1 (2014), Section 5, p. 10, equation (5.14). Their 2016 Journal of Integer Sequences article states the full closed form in Section 5.1, equation (32), and reports in Section 5 that Alin Bostan, Pierre Lairez, and Bruno Salvy proved it. Their computational proof is reported in “Multiple binomial sums,” arXiv:1510.07487v1, Section 7.3.2, p. 31, display [12, Eq. 5.14].

## Definitions and assumptions

    The indices $i$ and $j$ independently range over the integers in $[-n,n]$, including both endpoints. For integer $m$ and $k$, $\binom{m}{k}$ is the ordinary binomial coefficient when $0\le k\le m$ and zero otherwise. The equality is in $\mathbb{Q}$ and includes $n=0$ and $n=1$.
