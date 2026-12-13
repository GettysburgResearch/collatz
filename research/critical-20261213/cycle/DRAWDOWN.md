# A repeated valuation block forces a later decline at high levels

**Proposed, ineffective.** Use natural logs and the odd iteration
$2^{a_t}x_{t+1}=3x_t+1$. Consider large primitive positive cycles of
odd period $p$, with minimum $s$. For $Y\ge s$ let $D(Y)$ be the
largest $\ln(x_u/x_v)$ for $u\le v$ such that **every** date from
$u$ through $v$ has $x_t>Y$, using cyclic indexing. Include zero
as a candidate.

If a block of $h$ consecutive valuations occurs at two distinct
cyclic starts, even with overlap, then
$$
                    h\ln 3\le D(Y)+2\ln Y+o(p).                 \tag{1}
$$
More precisely one may take just the larger of the two declines
from the **ends** of the copies to their lowest values strictly
before the next visit to $[1,Y]$, counting zero when the end is
already in that interval. Here the end of a copy is the state
after its last step.

Two consequences follow.

* A sequence with $D(Y)=o(p)$ for some $s\le Y=e^{o(p)}$ cannot
  have a repeated block of length $\Omega(p)$. Every cyclic valuation
  factor of any fixed positive fractional length must be unique
  in this height regime. The condition permits exponential
  rises and large jumps back to $[1,Y]$.
* More quantitatively, if $h\ge\epsilon p$, take $Y=3^{\theta h}$
  for any fixed $0<\theta<1/2$. At least one copy must be followed
  by a decline by a factor at least $3^{(1-2\theta)h-o(p)}$,
  with even its bottom strictly above $3^{\theta h}$.
  This uses $\ln s=o(p)$, for instance from [CLOCK](CLOCK.md)
  or [the elementary logarithm bound](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md) applied to the cycle product.

The proof uses the classical rational Subspace Theorem. It applies
to unrelated paths as well. It places no restrictions on the word
inside a copy and does not by itself exclude general cycles.

## 1. Sums from different segments

Let $L\to\infty$. Use a fixed number of paths of $n_i=O(L)$ odd
steps, starting at $x_i$ with $\ln x_i=O(L)$ and ending at $y_i$.
Require distinct departures within each path. Endpoints may repeat
and paths may intersect. Write $m_i$ for the smallest departure and
$D_i=\ln(x_i/m_i)$. Allow an empty path by setting $D_i=0$ and
$y_i=x_i$. Put $D=\max D_i$.

Fix a finite set $S$ of odd primes. For a nonzero integer $w$
let $[w]_S=\prod_{q\in S} q^{v_q(w)}$. For arbitrary integer
coefficients $b,c_i$ of size $e^{o(L)}$ and
$W=b+\sum_i c_i x_i\ne0$, we claim
$$
                   \ln[W]_S\le D+\sum_i\ln y_i+o(L).             \tag{2}
$$

Omit zero coefficients. Write $k_i$ for the total valuation on
path $i$, and put
$$
                 U_i=c_i 2^{k_i}3^{-n_i}y_i .
$$
These have rational heights $e^{O(L)}$. Indeed
$U_i=c_i x_i\prod_t(1+1/(3x_{i,t}))$ over the departures
$x_{i,t}$ on that path. The product is polynomially bounded using
distinctness and the harmonic sum. Its difference from 1 is at
most the product times $n_i/(3m_i)$ for nonempty paths. Hence
$$
                       |\textstyle\sum_i U_i-W|\le e^{D+o(L)}.  \tag{3}
$$

Suppose (2) fails by $\epsilon L$ on a sequence. Pass to a
subsequence deciding each fixed rational linear relation among
the $U_i,W$ as eventually true or eventually false, by diagonal
selection. Select a basis of the $U_i$ over $\mathbb Q$ modulo
eventual equality.

Use the places at infinity and $S'=S\cup\{2,3\}$. Initially use
coordinate forms. A coordinate $U_i$ contributes precisely the part
of $|c_i y_i|$ outside $S'$ to their product. Clear denominators
by a common power of three, which does not change the product.
After any of the following basis changes, an upper bound
$e^{-\Omega(L)}$ on the product contradicts independence by the
rational Subspace Theorem. Indeed the resulting integer vectors
have height $e^{O(L)}$. Bounded heights give a fixed relation by
repetition in dimension at least two, and in dimension one the
product formula suffices.

* If $W$ is independent of the chosen basis, append it. At infinity
  replace its row by $\sum_i U_i-W$ using the fixed expressions of
  the $U_i$ in the basis. By (3) the new product is at most
  $e^{D+o(L)}\prod_i y_i/[W]_S$.
* Otherwise express $W$ in the basis and choose a $U_j$ with
  nonzero coefficient. At every prime of $S$ replace its row
  by $W$. The factor introduced is at most
  $[c_j y_j]_S/[W]_S$, since $2\notin S$. Multiplying by the
  initial product gives at most $e^{o(L)}\prod_i y_i/[W]_S$.

Both bounds give the contradiction. All forms used here are fixed
rational forms even though the original coefficients can vary.

To obtain (1), let the two ends have values $x_1,x_2$. Use the
paths to the first visits at most $Y$, taking empty paths when
appropriate. The common valuations give $3^h\mid x_1-x_2$ by
subtraction, and the ends are distinct. Apply (2) with $L=p$,
$S=\{3\}$ and $W=x_1-x_2$. Heights have log $O(p)$ by starting
at the minimum and using $x_{t+1}\le2x_t$. Uniformity follows by
considering any sequence of proposed violations.

## 2. Both primes on the same path

If all $y_i=e^{o(L)}$, all $n_i$ are distinct and positive and
$3\nmid c_i$, then (2) holds for **any** finite set $S$ of primes,
including two. Moreover when
$$
                     M:=\max_i\ln x_i\ge D+\epsilon L
$$
for fixed $\epsilon>0$, one necessarily has $W\ne0$ and
$\ln|W|=M+o(L)$. In particular one may use distinct cuts on
one path with a common low endpoint, even adjacent cuts.

Indeed if $M\le D+o(L)$ the valuation bound for nonzero $W$
is immediate by size. Otherwise take limits of all log heights
and $D$ divided by $L$ on a subsequence. Keep only those $U_i$
for which the limit of $L^{-1}\ln x_i$ exceeds that of $D/L$.
The others may be omitted from (3). For the retained terms the
error $E=\sum U_i-W$ is nonzero because $v_3(U_i)=-n_i$ are
distinct and negative, and $W$ is integral. Here $3\nmid y_i$
by the last odd step.

In the chosen basis of retained $U_i$ the nonzero error cannot
have a fixed rational expression. Otherwise at infinity replace
one participating coordinate by $E$. Its size goes down by an
exponential factor, from above $e^{D+\Omega(L)}$ to
$e^{D+o(L)}$, and all initial costs are $e^{o(L)}$. Thus $W$
is independent as well, and the first case of §1 proves the
valuation bound. To see the ordinary size, take just the terms
with maximal limiting log height. Their sum is nonzero by the
same 3-order argument. In their own basis the same exchange at
infinity shows it has size $e^{M+o(L)}$. The lower terms and the
error are exponentially smaller.

For example, at two different odd states in such a single path, suppose
the preceding $r$ odd steps have identical valuations and the
following $f$ shortcut parities agree (halving even states and
taking $(3x+1)/2$ at odd ones). Then
$$
                  r\ln3+f\ln2 \le \max(D_1,D_2)+o(L).
$$
The differences are divisible by $3^r$ as before and by $2^f$
by subtracting the forward affine iterates. The latter divisibility
holds even if the parity comparison continues beyond the low
endpoint.
