# Local counts in a survival spectrum and a sparse binary cutting model

## Ordinary finite-grade sites away from survival value one

**Written theorem conditional on escape.** Use $S_j$, $X_j$, $J$, $\xi$ and $f$ from the [ordinary survival spectrum](ORDINARY_SURVIVAL_SPECTRUM.md). Fix $j$ and $\epsilon>0$. There is $D=D(j,\epsilon,C)$ such that
\[
 \#\{x\le X:\gcd(x,6)=1,\ x\in C,\ J(x)\ge j,\ f(x)\le1-\epsilon\}
       \ll_{j,\epsilon,C}(1+\log(2X))^D ,
\]
and the portion $X_j\cap(-\infty,1-\epsilon]$ needs at most $O_{j,\epsilon,C}((1+\log(1/\delta))^D)$ intervals of length $O_{j,\epsilon,C}(\delta)$ to cover it, for $0<\delta<1/2$. In particular its upper box dimension is zero.

The uniform simple-orbit reciprocal tail forces each source in question to visit some odd site $z$ in a fixed finite positive set. The elapsed odd count is $d=J(z)-J(x)\le J(z)-j\le D$. Starting at $x$, let $e_1,\ldots,e_d$ denote these Syracuse exponents. Their sum is at most $\log_2 X+O_D(1)$ because $2^{\sum e_i}z\le4^d x$. The finitely many $z$ and the choices of at most $D$ partial exponent sums give the site count.

For the covering assertion order the same exponents backwards from $z$ and put $s_r=e_d+\cdots+e_{d-r+1}$. The inverse affine identity and homogeneous height give
\[
       f(x)=f(z)\left(1-\frac1z\sum_{r=1}^d3^{r-1}2^{-s_r}\right).
\]
Discard all terms with $s_r>\log_2(1/\delta)$. With $d\le D$ this produces an error $O_D(\delta)$. The truncated expressions have at most $O_{j,\epsilon,C}((1+\log(1/\delta))^D)$ choices. The spectrum decomposition identifies every point of $X_j$ below one as a genuine unit site with date at least $j$.

## A countable surviving tree at the reciprocal-square-root deletion scale

A combinatorial control helps interpret the [all-component lower bound](DYADIC_PREFIX_FUSION_RAYS.md) for permanently failed counted edges. Write $s_2(n)$ for the number of ones in the binary expansion of an ordinary integer. Delete $n\to2n+1$ exactly when $s_2(n)$ is a perfect square. Always retain $n\to2n$. From any fixed root, every surviving infinite path appends only finitely many ones, since the digit sum cannot cross the next square. Consequently its infinite boundary is countable.

Nevertheless every interval of $H\ge2$ consecutive integers contains at most $O(H/\sqrt{\log(2H)})$ deletion parents, uniformly in its location, matching the scale of the general native upper bound. In an aligned length-$2^L$ binary block the digit sum has law $b+K$, where $b\ge0$ is the initial prefix sum and $K$ is binomial with parameters $L,1/2$. Discard the tails $K\notin[L/4,3L/4]$ at cost $O(\exp(-cL))$. In the remaining window successive squares $b+K$ are separated by at least $c\sqrt L$ uniformly in $b$. A subinterval of $K$ of length $\sqrt L$ contains at most an absolute number of eligible squares. Stirling's formula and the elementary binary entropy bound give
\[
     \Pr(K=k)\le C L^{-1/2}\exp[-c(k-L/2)^2/L]
                    \qquad(L/4\le k\le3L/4).
\]
Partition into successive $\sqrt L$-bins away from the center and sum the Gaussian bounds. The resulting deletion probability is $O(L^{-1/2})$. Cover any unaligned interval by at most two aligned blocks of the first dyadic length at least $H$. This proves uniformity over all prefixes and all interval positions.

This model establishes that the worst-window native upper on its own can coexist with a countable boundary of surviving rays. Its deletion predicate is constructed from digit sums. The identification of genuine eventual counted rays in the cited theorem uses the ordinary Collatz dynamics.
