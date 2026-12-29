# A signed two-prime scale theorem

**PROPOSED.** Use [Elimination](Elimination.md) to unify and extend
[Positive](Positive.md) and [Signed](Signed.md). This estimates
exceptional **scales**, not the number of solutions or subspaces at
any one scale. Logs are binary. The proof depends on
[Gap](Gap.md), [Polynomial](Polynomial.md), [Scales](Scales.md) and
their inputs. The stronger exponent also uses [Variance](Variance.md).

## 1. Statement

Fix $0<\delta<1$. For sufficiently large $d$, all but
$O_\delta(d^9)$ powers of two $M$ have the following property,
uniformly in every displayed parameter. With only the baseline
auxiliary polynomial, replace $d^9$ by $d^{12}$ throughout.

Let $2\le l\le d$ and
$$
   x_i=U_i z_i,\quad U_i=2^{t_i}3^{b_i},\quad
   t_i,b_i\ge0,\quad z_i\in\mathbb Z\setminus\{0\},\quad
   H=\max_i|x_i|\le 2^M .
$$
Assume $\sum_i x_i=0$ with no nonempty **proper** vanishing
subsum. Then for any distinct $h,a$,
$$
                \frac{|x_a|}{\gcd(U_a,U_h)}
                       <2^{\delta M}\prod_i |z_i| .                \tag{1}
$$

An immediate symmetric consequence with $G=\gcd_i U_i$ is
$$
                 H/G<2^{2\delta M}\Big(\prod_i|z_i|\Big)^2 .
$$
Indeed use an index $a$ with $|x_a|=H$ and take $h$ attaining the
minimum $t_i$ or the minimum $b_i$. After dividing all $U_i$ by
$G$, at least one such gcd is at most $\sqrt{U_a/G}$.
If one minimum occurs only at $a$, take the other such index,
or any other index when both minima are at $a$.
The symmetric inequality uses a square, whereas (1) does not.

## 2. Preventing low height

Suppose (1) fails and $M\ge2^{d^2}$. Take a shortest counterexample
with the following slack at length $l$, relabeling $a,h$ as needed.
Put $\tau=\delta/(4d)$ and require
$$
      H\le 2^{(1+(d-l)\tau)M},\qquad
       \log\frac{|x_a|}{\gcd(U_a,U_h)}
              -\sum_i\log|z_i|\ge(\delta-(d-l)\tau)M.             \tag{2}
$$
We may and do divide every $U_i$ by their common gcd, changing all
$x_i$ by the same scale. This preserves the left side of the second
inequality and gives $G=1$. We must have $l\ge3$, since for two
terms, $|x_a|=|x_h|$ and $U_a/\gcd(U_a,U_h)$ divides $|z_h|$.

Consider the vector $x'=(x_i)_{i\ne a}$ of dimension $l-1$.
Any proper rational subspace containing it has Euclidean projective
height greater than $2^{\eta M}$, where $\eta=\delta/(16d^2)$.
Otherwise cofactor expansion as in [Signed](Signed.md) gives an
integral relation of sup norm at most $2^{\eta M}$. Apply Elimination
to $x'$ with mark $h$. Its full sum $-x_a$ and every nonempty
subsum are nonzero. We obtain a shorter relation, multiplying $x_a$
and the terms retained in $x'$ by nonzero integers of log magnitude
at most
$$
                \eta M+2d+3+\log d \ \le\ \tau M/d .
$$
It still contains the terms with indices $a,h$ and is nondegenerate,
since a proper vanishing subsum containing $a$ would leave a vanishing
complement. Keep the corresponding $U_i$ unchanged. The size
condition in (2) loses at most $\tau M/d$ in logs. The deficiency
condition loses at most $\tau M$ because $|x_a|$ does not decrease
and there are at most $d$ new factors. This gives (2) at the
shorter length, a contradiction.

## 3. Two finite flags and one real box

Put $n=l-1$ and take the lattice in dimension $n$
$$
 \Lambda=\{y\in\mathbb Z^n: y_i\in U_i\mathbb Z\ (i\ne a),
                             \quad \sum_{i\ne a}y_i\in U_a\mathbb Z\}.
$$
Its determinant is $\prod_i U_i$. Indeed on the product lattice
the sum maps onto $\mathbb Z/U_a\mathbb Z$ since $G=1$.
In norm $\max_{i\ne a}|y_i|/|x_i|$ the witness $x'$ has norm one.
The logarithmic determinant after normalization is
$$
           \sum_i\log U_i-\sum_{i\ne a}\log|x_i|
            =\log|x_a|-\sum_i\log|z_i|\ge3\delta M/4.
$$
The log successive minima are between $-2M$ and $2M$, using
the lattice vectors $U_a U_i e_i$ for the upper bound. Their sum
is between the last determinant expression minus $\log(n!)$ and
that expression. Clipping to $[0,\delta M/(4d)]$ as in Positive
gives a consecutive gap $gM$, $g=\delta/(4d^2)$, with right
endpoint strictly positive. The span of the successive-minimum
vectors on the lower side contains $x'$, so §2 gives the
exterior hyperplane height.

At two, if $t_a=0$ use the original coordinates and weights
$-t_i$ on $i\ne a$. Otherwise replace a row with $t_i=0$ by
the sum, with weight $-t_a$, leaving other weights $-t_j$ unchanged.
Such a row exists since $G=1$. Repeat at three with the $b_i$ and
factor $\log 3$. The replaced rows may differ. These changes and
their inverses have all minors bounded by one. All finite estimates
follow by construction and their weight total is
$-\sum_i\log U_i$.

At infinity use [Gap §3](Gap.md) with row scaling
$u_i=\log |x_i|$, $i\ne a$. Thus the weights at the three places
sum to at most zero, and each is of magnitude at most $4M$.
The special exterior coordinate gets discount $gM$. This is
the input of [Positive §3](Positive.md), uniformly in $n\le d$.
It gives $O_\delta(d^{12})$ exceptional scales with the baseline
variance and $O_\delta(d^9)$ with [Rates](Rates.md), proving (1).

## 4. Useful special cases

* **Signed congruence.** Use the ranges of Positive (1), but allow
  arbitrary nonzero signed coefficients. Suppose that no subsum
  containing the designated zeroth term vanishes. Then outside
  $O_\delta(d^9)$ dyadic scales
  $$
   2^M\mid \sum_i U_i z_i
                  \quad\Longrightarrow\quad
                   \sum_i\log |z_i|>(1-\delta)M .
  $$
  Indeed, discard zero subsums and adjoin
  $x_a=-\sum_i U_i z_i=2^M z_a$.
  These terms form a nondegenerate relation. We have
  $\gcd(U_a,U_0)=1$ by $t_0=0$. Under failure of the conclusion
  all magnitudes are at most $2^{8M}$ for $M\ge2^{d^2}$.
  Use (1) at scale $8M$, dimension bound $d+1$ and margin
  $\delta/8$. The new $|z_a|$ cancels. Fixed rescaling preserves
  the count of powers of two.
* **Small sum.** In Signed (1), replace valuation separation
  by absence of a vanishing subsum containing any one chosen term
  of absolute value $H$. Delete all vanishing subsums, then adjoin
  $-s$ as a new term with $U=1$. Apply (1) with $x_a$ the
  retained term of size $H$, $h$ the new term. This gives the
  same count, since $|s|\le H$ in Signed.
* **Pure units.** For nondegenerate vanishing sums of signed
  $\{2,3\}$-units normalized to primitive integers, the number
  of dyadic **log-height** bands $2^{M/2}<H\le 2^M$ attained
  by any length up to $d$ is $O(d^9)$. Apply the symmetric
  consequence with $\delta=1/4$. This says nothing about the last
  band attained or the number of solutions in it.

[Pieces](Pieces.md) applies the first of these to periodic blocks of
an ordinary trajectory.
