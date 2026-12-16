# Smith minors at every placement

**Proposed finite theorem.** This strengthens [One tensor](ONE_TENSOR.md)
and [All placements](ALL_PLACEMENTS.md). It uses only the stated
[functional axioms][A]. The argument is valid over the valuation ring
at any place above p. No global comparison law is needed.

Let V be a nonsingular integer matrix of size m and put
$$
 T=\sum_{i=1}^m e_i\otimes e_i\otimes V e_i .
$$
The sites are arbitrary, including coincident sites. Let w be the mean
width of their set. For the Smith orders $d_i$ at p write
$u_i=d_i\log p$, $\mu=m^{-1}\sum u_i$. The geometric value of T is
$w\log m$. For **any** local price $P_\lambda$ and $w>0$,
$$
  \boxed{P_\lambda(T)\ge w\log\sum_{i=1}^m \exp(-\lambda u_i/w).}       \tag{1}
$$
At $w=0$ the corresponding bound is $-\lambda\min u_i$, by extracting
an entry of minimum valuation. This also follows as the maximum
convention for the direct sum. In particular for every placement
$$
 H(T)-P_\lambda(T)\le \lambda\mu .
$$
The total loss divided by $\lambda$ is at most
$\log|\det V|/m$. It is bounded above by the log Frobenius norm of T
minus $\tfrac12\log m$, by the arithmetic-geometric mean of the squared
singular values. This applies after an arbitrary unimodular change of
third-leg basis.

## Proof by selecting columns after selecting rows

Up to integral equivalence on the third leg, $V=DU$ where D is
diagonal with entries $p^{d_i}$ and U is unimodular locally.
Take the l-th tensor power and group each of the three registers
separately. For a type $k=(k_i)$ with $\sum k_i=l$ retain the
$q=\binom{l}{k_1,\ldots,k_m}$ third-register rows with exactly
these counts. Every selected row of $D^{\otimes l}U^{\otimes l}$
has the same scalar factor $p^{\sum_i k_i d_i}$.

The selected rows of $U^{\otimes l}$ are independent modulo p.
There are q **original label columns** on which they have a unit
minor, since the reduction of U is invertible. Project the first
and second registers onto exactly those labels. The inverse of the
unit minor is integral on the third register. Applying it produces
the q-label diagonal times the common scalar. All maps are integral,
also when some registers share a site, by using the tensor product
of their maps there. Hence
$$
          l P_\lambda(T)\ge w\log q-\lambda\sum_i k_i u_i .
$$
No bound on the discarded part of the tensor is required.

Take types tending to any probability vector $\pi$ after division by l.
The multinomial entropy limit gives
$$
 P_\lambda(T)\ge w\left(-\sum_i\pi_i\log\pi_i\right)
                      -\lambda\sum_i\pi_i u_i.
$$
The uniform vector gives the determinant bound. The choice
$\pi_i\propto\exp(-\lambda u_i/w)$ gives (1). Equality in (1)
holds for diagonal V by the direct-sum rule.

## What this closes

The gap between the factor two from interpolation and the factor one
from collinear estimates disappears. No placement or integer basis
reduction of this one-leg construction can force a strict excess over
the available height. The proof applies to arbitrary Smith data and
does not require a claim about the distribution of states on an orbit.

[A]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L158-L240
