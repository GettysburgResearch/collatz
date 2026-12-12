# A ternary measure retaining every ordinary clock

**Proposed written theorem with finite Lean checks.** The input in
§1 uses a biased ternary address and its finite real prefix.
For power two it gives rational finite tables. We propose the
following dichotomy for these tables, viewed as a sequence of
measures \(P_d\) on the ternary integers.

* If **every** positive integer reaches 1, \(P_d\) converges in
  total variation.
* If there is even **one** positive odd exception x, the weak
  limit points include a continuum of measures at pairwise total
  variation distance at least \(1/x^2\). Every one of those
  limits is singular to Haar measure. The same conclusion holds
  for a second cycle as for an unbounded trajectory.
* In the second case, the tables at **some fixed finite trit
  precision** change by a fixed positive amount between
  consecutive dates on a set of positive lower density.

The stronger assertion is an exact recovery statement. The
complete vector of clock phases of the odd integers is a
continuous function of the measure on the resulting compact
family. This includes **all** possible choices of 3-adic units
as phases. In particular the assertion does not suppose the
limiting rotations are rational.

For context [Weaver, paper 176 §5.1](https://rstation.ai/problems/collatz/papers/176/v1)
uses the tilted reciprocal moment to detect escaping trajectories.
Here the real denominator includes the prefix correction and
we retain the next ternary digits after rotation. The proof
uses the classification of irrational affine changes in
[Ternary rigidity](TERNARY_RIGIDITY.md). See also the distinct
fair-law sections of [Symbolic singularity](../symbolic/Symbolic63Singular.md)
and [Fixed gaps](../weights/PHYSICAL.md).

## 1. Construction with no prescribed forward word

Take independent positive gaps with
\(\Pr(g_i=a)=3/4^a\) and put
\[
  m_j=g_1+\cdots+g_j,\quad
  Z=\sum_{i\ge1}3^{i-1}2^{-m_i}\in\mathbb Z_3,\quad
  \beta_d=\sum_{i=1}^d 3^{i-1}2^{-m_i}\in\mathbb Q .
\]
Write \(\sigma\) for the law of Z. Always use **the same**
first d gaps on the real and trit sides. Define
\[
 \boxed{\quad
 P_d=3^d\,\mathbb E
    \sum_{\substack{y>0\ {\rm odd}\\ y\equiv Z\bmod 3^d}}
                (y-\beta_d)^{-2}\,
                \delta_{(4/3)^d(Z-y)} .
 \quad}                                                           \tag{1}
\]
The denominator uses the real value. The subscript of the
point mass is a ternary integer. In particular (1) is a
positive measure. All terms have \(y>\beta_d\), as shown
below. For \(d\ge1\) we can instead retain only terms with
\[
    m_d\le3d,\qquad y\le 2^{3d},\qquad
                0<2^{m_d}(y-\beta_d)\le 3^d 2^d.                 \tag{2}
\]
The total error in mass is at most \(2^{-d}\). One may also
project the truncated measure modulo \(3^d\) and use the least
residues as locations for weak limits. For total variation
convergence the unprojected measures are intended.

To compute any projection modulo \(3^k\), take a prefix of d gaps
in (2). The residue of Z through trit \(d+k\) depends on k further
gaps, for which it suffices to know each value modulo
\(2\cdot3^{k-1}\) when \(k\ge1\). Indeed remove the common factor
\(3^d2^{-m_d}\) on the tail. The gap probabilities on each class
are geometric sums with rational values. This specifies the finite
rational tables directly.

## 2. The identity on ordinary integers

Let \(\mathcal O\) denote the positive odd integers and
\(U x=(3x+1)/2^{g(x)}\), with \(g(x)=v_2(3x+1)\).
Put \(A_d(x)=\sum_{i<d}g(U^i x)\) and write
\[
        b_d(x)=2d-A_d(x),\qquad a_d(x)=2^{b_d(x)}
                                  \in\mathbb Z_3^\times .
\]
The exponent can be negative. For \(x\in\mathcal O\) and
\(a\in\mathbb Z_3^\times\), let \(\nu_{x,a}\) be the law
of \(a(Z-x)\). Then exactly
\[
                    P_d=\sum_{x\in\mathcal O} x^{-2}\nu_{x,a_d(x)}.
                                                                    \tag{3}
\]
Indeed at a compatible odd y the inverse along the prefix lands
at a positive odd x, with
\[
             y=\beta_d+M x,\qquad M=3^d 2^{-m_d}.
\]
One can peel each gap by the inverse \(z\mapsto(2^g z-1)/3\),
which is positive and odd on legal positive odd inputs. Conversely
each x occurs once, following the ordinary orbit through d odd
departures, with \(m_d=A_d(x)\) and \(y=U^d x\). The prefix
probability \(3^d4^{-m_d}\) times \(3^d\) gives \(M^2\).
This cancels the multiplier in the real weight. The trit residual
is \(M(Z'-x)\) with a fresh copy \(Z'\) of Z, and the rotation
gives (3). This proves the constant mass
\(\sum_{\mathcal O}x^{-2}=\pi^2/8\).
For \(x\le2^d\), the elementary expansion
\(2^{m_d}y\le4^d x\) gives both cutoffs in (2). The remaining
tail is at most \(\sum_{n>2^d}n^{-2}\le2^{-d}\).

## 3. Recovering phases from the sum

For any **distinct pairs** \((x,a),(y,b)\) as in (3), one has
\[
                            \nu_{x,a}\perp\nu_{y,b}.               \tag{4}
\]
Otherwise \(\sigma\) has positive overlap under the change
\(z\mapsto y+(a/b)(z-x)\). By Ternary rigidity this is a
rational word replacement. Its slope is a ternary unit, hence
a power of two by comparing the two word slopes. Orient so
\(a/b=2^{-l}\) with \(l\ge0\). The translation has denominator
dividing \(2^l\). The reduced-word conclusion of
[Affine cuts](AFFINE_CUTS.md) gives an empty input word and
output length l with no odd departures. Thus \(y=x/2^l\).
Both integers are odd, forcing \(l=0,x=y,a=b\).

Use total variation distance
\(d_{\rm TV}(\mu,\nu)=\sup_E|\mu(E)-\nu(E)|\) for equal masses.
On the compact product of one trit unit group for every odd x,
write
\[
          \mathcal F(a)=\sum_{x\in\mathcal O} x^{-2}\nu_{x,a_x}.
\]
By (4) and summability,
\[
              d_{\rm TV}(\mathcal F(a),\mathcal F(b))
                    =\sum_{x:a_x\ne b_x} x^{-2}.                  \tag{5}
\]
Only countably many pairs occur in this calculation. There is no
claim of being able to recover a continuous parameter from one
individual random sample.

The map \(\mathcal F\) is continuous into the weak topology by
dominated convergence, and injective by (5). Compactness gives
a continuous inverse on its image. In particular, for any fixed
x and any k, there is a finite precision l and \(\epsilon>0\)
such that
\[
  a_x\not\equiv b_x\pmod {3^k}
   \quad\Longrightarrow\quad
    d_{\rm TV}(\mathcal F(a)\bmod 3^l,\mathcal F(b)\bmod 3^l)
                         \ge\epsilon .                             \tag{6}
\]
Indeed otherwise take convergent subsequences of pairs with
agreement up to vanishing error at growing depths. Their limits
would still disagree on that clopen coordinate but all their
finite projections would coincide. This would contradict (5).

## 4. When can the tables stabilize?

If x reaches 1, all its subsequent gaps equal two, so \(b_d(x)\)
is eventually constant. If x misses 1, every odd departure is
at least three. Then
\[
             2^{A_d(x)} U^d x\le (10/3)^d x,\qquad
             b_d(x)\ge d\log_2(6/5)-\log_2 x .
\]
Since \(b_0=0\) and upward increments are at most one, this
sequence visits **every** nonnegative integer. Moreover for
every N there are at least \(N\log_2(6/5)-\log_2 x\) dates
\(0\le d<N\) with \(b_{d+1}-b_d=1\). At each of them the x
coordinate of the phase changes already modulo three. Apply
(6) with \(k=1\), also valid with half the separation for the
truncation (2) at sufficiently late dates.

The powers of two, even after any initial segment is removed,
are dense in \(\mathbb Z_3^\times\). This follows from
[the unit calculation](../pointwise/Pointwise63Slide.lean).
Thus the weak limit points of the full measures cover all unit
values in the x coordinate. More precisely one can take dates
realizing phases converging to the specified unit and then a
subsequence converging on every odd coordinate. Distinct unit
values at x give (5) at least \(x^{-2}\). Each limiting measure
is singular to Haar since \(\sigma\) is singular and the sum
is countable. If there is no exception, coordinatewise eventual
constancy gives total variation convergence by (5). This proves
the assertions at the start.

A useful consequence is that, to prove universal arrival, it
would suffice to show for **each** fixed l that
\[
  \liminf_{N\to\infty}\frac1N\sum_{d=1}^N
       d_{\rm TV}\big(P_{d+1}\bmod3^l,P_d\bmod3^l\big)=0 .         \tag{7}
\]
One can use (2) here. The subsequences need not be the same
for different l. The expression involves only the finite trit
tables, with no reference to the exceptional set.

## 5. Additional conclusions and checks

For example, let \(\mathcal A\) be the set of all weak limit
points. It is compact and its image under the recovered x
coordinate is either a single unit or the whole unit group,
according as x reaches 1 or misses 1. The exceptional set, if
any, is therefore specified by \(\mathcal A\). The closure
retains a dynamical rule. Under the inverse of \(\mathcal F\),
a single advance sends
\[
                        a_x\longmapsto 2^{2-g(x)} a_{U x}
\]
in every coordinate. This is a continuous map of the product
space, including on the recovered limit set.

One can replace the power 2 in the real weight by any
\(s\ge-\log_2(1-\log_3 2)\), take gap probabilities
\((2^s-1)2^{-sg}\) and replace the factor \(3^d\) outside the
expectation by \((3^s/(2^s-1))^d\). The same cancellation yields
weights \(x^{-s}\), with truncation error \(O_s(2^{-(s-1)d})\).
The affine classification covers this range. The stated rational
version uses \(s=2\).

[RotatedClocks.lean](RotatedClocks.lean) proves the two directions
and uniqueness of the positive-integer correspondence, the cutoff,
and the cleared square identity. For the growth step the Lean proof
uses the weaker coefficient \(1/4\). Its `cover` and `turns`
give explicit raw and odd time bounds for prescribed phases. Its
`stabilizes` proves for each positive x that arrival is equivalent
to eventual constancy modulo two of the raw dates of odd endpoints.
The measure and compactness arguments are written mathematics.

**Open.** Neither (7) nor an equivalent upper bound has been
proved here. The trit distributions can have a persistent
exceptional contribution only from actual missed starts. The
finite descent theorem [Gate](GATE.md) is another route to the
same complete problem.
