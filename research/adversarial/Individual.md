# Multiplicities on the word of one positive integer

**Proposed, source-qualified.** This links the affine-map questions
in [Composite](Composite.md) back to the **individual** ordinary
Collatz problem. We use [Calendar (2)](Calendar.md) including its
inputs for a lower bound. The exclusion in the other direction
requires just the elementary affine identity. No assumption about
the distribution of the digits of one trajectory is made.

Take $a=3$, additive constant 1 and $x\ge1$. For $k$ with $2^k>x$
let $m_k(x)$ be the number of input remainders inducing exactly
the same length-$k$ map as $x$. Write $\tau=\tau(x)$ for first
visit to 1, possibly infinite, and $b=2/\sqrt3$.
Fix any $10/9<\lambda<b$. Define

$$
 R_\lambda(x)=\min\{k:2^k>x,\ m_k(x)>x\lambda^k\},
$$

with empty minimum infinity. Then

$$
 \boxed{\qquad \tau(x)\le R_\lambda(x)\le C_\lambda(1+\tau(x)).\qquad} \tag{1}
$$

In fact for finite $\tau$ one has
$\lim_k m_k(x)^{1/k}=b$. For an escaping start $m_k(x)$
eventually stops changing. Every start missing 1 has
$m_k(x)\le x(10/9)^k$ for all the tested lengths. The bound
for misses deliberately uses no lower bound on a hypothetical
nontrivial cycle's minimum.

## 1. Upper bounds

Write $j=Q_k(x)$, $z=T^k x$. Each matching input remainder $y$
is positive and satisfies $T^k y=z$ at grade $j$. Hence

$$
 m_k(x)\le 2^k3^{-j}z
   = x\prod_{0\le i<k:\ T^i x\text{ odd}}
       (1+1/(3T^i x)). \tag{2}
$$

Indeed the same bound holds for each $y$ itself. Before first
arrival, each factor is at most $10/9$. As long as departures are
distinct the entire product is bounded by an absolute constant by
the octave count in [Transfer §1](Transfer.md).
The counts are nondecreasing since a common continuation preserves
equal maps, and the extra input bits for the old remainders are all
zero. Thus on an escape the count stabilizes at a finite value
bounded by $C x$. This is the number of positive integers that
eventually meet $x$ at the same shortcut date **and** odd count.
After a visit to 1 every pair of steps contributes exactly $4/3$
to (2). For finite $\tau$ and $k\ge\tau$ we obtain

$$
 m_k(x)\le C x b^{k-\tau}.
$$

## 2. Lower bound after arrival

Let $k\ge C_0(\tau+1)$ with a sufficiently large absolute $C_0$.
Append one or two even steps to an incoming path at 4 to reach
$z=2$ or $z=1$ respectively. Write $t=k-1$ or $k-2$ accordingly.
We have $j=Q_\tau(x)+\lceil(k-\tau)/2\rceil$ and hence
$|j-t/2|\le\tau/2+2$. By [Calendar (2)](Calendar.md) at the
fixed endpoint 4 there are at least

$$
 c\,2^t3^{-j}t^{-1/2}
       \exp(-C(j-t/2)^2/t)
$$

such starts. Each of them is $<2^k$ since it is at most
$z\,2^k3^{-j}$ and $j\ge1$. The matching grade and terminal
state therefore give exactly the required affine map.
At first arrival $2^\tau3^{-Q_\tau(x)}\ge x$ by (2). Thus

$$
 m_k(x)\ge c' x\,b^{k-\tau} k^{-1/2}
             \exp(-C'(\tau+1)^2/k). \tag{3}
$$

This proves the limit for fixed $x$. For a sufficiently large
constant $A_\lambda$, take $k=\lceil A_\lambda(\tau+1)\rceil$.
Then $2^k>x$ since $2^\tau\ge x$, and the lower bound exceeds
$x\lambda^k$ by $\log(b/\lambda)>0$. This proves (1).

**Boundary of the argument.** In particular an upper bound on the
first crossing, of any given order as a function of bit length,
is equivalent up to constants and an additive one to the same
bound on total stopping time. There is no estimate here forcing
a crossing at all on an arbitrary launch. The pressure and tail
estimates in [Multiplicity](Multiplicity.md) concern all words.
They do not assign an expanding fiber to the residue $x$ as the
additional high bits are fixed to zero, and (1) explains the cost
of assuming that assignment even at a much weaker exponential
rate. In particular (1) does not give a more efficient decision
algorithm.

## 3. The crossing time on ordinary octaves

There is a sharper consequence using the arrival result in
[Order §§1–3][order] with its dependencies, as in [Fold §2](Fold.md).
Put $\gamma=\log_2 3$, $\rho=\log_2 b$, $d=\rho-\log_2\lambda$.
Take $X$ uniform on integers in $[2^r,2^{r+1})$. Conditional on
success (eventual visit to 1),

$$
 d R_\lambda(X)=\rho\tau(X)+\tfrac12\log_2 r+O_{\Pr}(1).
 \tag{4}
$$

Consequently the unconditional law of $(d R_\lambda-r)/\sqrt r$
converges on the extended line to the mixture of a centered normal
of variance $\gamma^2/(4\rho)$ with weight $p$, the natural
success density, and mass $1-p$ at positive infinity. By the
positivity assertion in Order, a purely Gaussian limit is equivalent
to Collatz.

Here is the upper estimate needed for the logarithmic correction.
At $z=1,2$ and $|j-k/2|\le B\sqrt k$ we have

$$
 m_{k,j}(z)\asymp_B 2^k3^{-j}/\sqrt k . \tag{5}
$$

The lower bound is §2 directly. For the upper bound, as in
[Variation §3][var], cut at the first maximum of $11t-20Q_t$.
The prefix ends at a strict record or is empty. Every prefix of
the remaining word $v$ has at least $.55$ of its digits odd.
Let $\ell=|v|$, $i$ be its count of ones and
$a_v=3^i2^{-\ell}$. Sum over all such suffix paths from a positive
integer $y$ to $z$. Their total weight $\sum_v a_v$ is finite.
Indeed each contributes at most $z/y$, and for a given $y$ the
possible weights fall off geometrically with ratio at most $3/4$
because all further arrivals add complete laps. In the octave
$[2^s,2^{s+1})$ we have $\ell\ge s-1$ by halving alone, so for
$s\ge2$ the first $s-1$ digits and the parity bijection bound
the number of such $y$ by $O(2^{H_2(.55)s})$, with binary entropy
in bits.


For a fixed $v$ the weighted contribution to $3^j2^{-k}m_{k,j}(z)$
is at most $a_v$ times the strict row in Calendar (2) at $y$
of length $k-\ell$ and grade $j-i$, taking the empty row to be
one at grade zero. The strict row bound there was stated for
$y>2$. For $y=1,2$ lift to any larger positive integer congruent
modulo $3^{j-i}$. The same inverse words are integral by the
affine formula and backward divisibility, all intermediate
predecessors are positive since a legal inverse is either
$2u$ or $(2u-1)/3$ at a positive integer $u$, and the record test
is unchanged. Thus the bound applies here as well.
For $\ell\le k/2$ this gives $O(a_v/\sqrt k)$. For longer suffixes
the prefix grade lies below half its length by at least
$.05\ell-B\sqrt k$, giving exponential saving by Calendar (2)
or an impossible grade. This proves (5).

By Order §§2–3 conditional on success,
$(\rho\tau-r)/\sqrt r$ converges to a centered Gaussian of
variance $\gamma^2/(4\rho)$, and $Q_\tau-\tau/2=O_{\Pr}(\sqrt r)$.
Indeed take the one-arm arrival at a finite list including 1.
On the successful part of the list the remaining time is bounded
for that list. The list error can be made arbitrarily small,
and the limiting normal variable in Order is independent of
the label. The starting octave and probability normalization are
as in [Fold §2](Fold.md).

On an event of arbitrarily high conditional probability we now
have $\tau\asymp r$ and $|Q_\tau-\tau/2|\le B\sqrt r$. Uniformly
for $\tau\le k\le C_\lambda(1+\tau)+2$ with $2^k>X$, (5) and the
two-sided estimate on the product at $\tau$ yield

$$
 \log_2(m_k(X)/(X\lambda^k))
      =d k-\rho\tau-\tfrac12\log_2 r+O_{B,\lambda}(1).
$$

Apply this at the first crossing and the preceding date, both
in range for large $r$ since $\tau/r$ can be restricted near
$1/\rho$ and (2) forbids crossing through $\tau$. This proves (4).

[order]: https://github.com/GettysburgResearch/collatz/blob/d9626f4940b1f039e2216886c75605fd52ccb198/research/survival-mixing-20261220/ORDER.md
[var]: https://github.com/GettysburgResearch/collatz/blob/4b89cabfe36f72f89adcb228255ad74f4bf3a1e7/research/delayed-parity-20261212/harmonic/VARIATION.md
