# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Boudabsa–Simon conjecture on two-sided hyperbolic bounds for the Kilbas–Saigo function

## Original statement

    Prove the two inequalities for every choice of real parameters in the stated range.
    
    $$
    \frac{1}{1+\dfrac{\Gamma(1+\alpha(l-m))}{\Gamma(1+\alpha(l-m+1))}x}
    \le E_{\alpha,m,l}(-x)
    \le
    \frac{1}{1+\dfrac{\Gamma(1+\alpha l)}{\Gamma(1+\alpha(1+l))}x}.
    $$

## Source or original work

    Lotfi Boudabsa and Thomas Simon, Some properties of the Kilbas–Saigo function, arXiv:2012.05666v1 (2020). Journal version: Mathematics 9(3), 217 (2021), DOI 10.3390/math9030217.

## Definitions and assumptions

    Let $\alpha,m,l,x\in\mathbb{R}$ satisfy $0<\alpha\le 1$, $m>0$, $l>m-1/\alpha$, and $x\ge 0$. The Kilbas–Saigo function is given by the convergent series
    
    $$
    E_{\alpha,m,l}(z)=\sum_{n=0}^{\infty}c_n z^n,\qquad
    c_n=\prod_{k=0}^{n-1}
    \frac{\Gamma(1+\alpha(km+l))}{\Gamma(1+\alpha(km+l+1))}.
    $$
    
    Here $\Gamma$ is the Euler gamma function, $z\in\mathbb{C}$, and the empty product gives $c_0=1$.
