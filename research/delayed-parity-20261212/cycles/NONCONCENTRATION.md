# Exact ratios, shared divisors and algebraic curves on shifted cycles

**PROPOSED, source-qualified written proof.** Take a primitive cycle
of positive odd integers
\[
 2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad i\in\mathbb Z/p.
\]
Let \(s=\min_i x_i\), \(P=\sum_i a_i\), \(M=\#\{i:x_i\ge4s\}\).
Logarithms are binary and \(\gamma=\log_2 3\). We use
\[
          \sigma=1/3-10^{-4},\qquad H(q)=\max(|a|,|b|)
          \quad(q=a/b\text{ in lowest terms}).
\]

Here are the main consequences.

1. **All shifts at once.** For some absolute \(\xi>0\) one can
   remove \(O(M+s^\sigma)\) dates so every pair of distinct
   remaining odd states has gcd \(<s^{1-\xi}\).
2. **Each shift uniformly.** For all nonzero shifts h and every
   positive rational q, even allowed to vary with the cycle,
   \[
   \#\{i:x_{i+h}=q x_i\}\ll M+s^\sigma+\frac{p}{\log s}.            \tag{1}
   \]
   These first two statements use [WEDGE](WEDGE.md) and its
   classical Subspace Theorem input. Neither needs a specific
   irrationality exponent or the December 11 OpenAI preprints.
3. **Plane curves.** Assume \(M=o(p)\) and
   \(\mu(\log_2 3)\le3\) as stated by
   [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
   Put \(g=\gcd(P,p)\). If the distance of h from
   \((p/g)\mathbb Z\) tends to infinity, then every nonzero
   polynomial of fixed bounded degree, **even with coefficients
   varying with the cycle and the shift**, vanishes at just \(o(p)\)
   of the points \((x_i,x_{i+h})\). Below eightfold spread
   \(g=1\), so under the same sparse-mark hypothesis this includes
   all shifts whose forward and backward lengths tend to infinity.
   See (4) below for the rate.
4. **Smaller shared divisors.** With \(M=o(p)\), the period lower
   bound \(p\ge s^{1/3-o(1)}\) from the same irrationality exponent,
   and the additional effective Vojta assumption of
   [RAYS](RAYS.md), for each fixed \(\delta>0\),
   \[
      \sup_{0<h<p}\frac1p\#\{i:\operatorname{rad}(x_i x_{i+h})
                                      \le s^{2-\delta}\}=o(1).
                                                                    \tag{2}
   \]
   The same holds with the condition \(\gcd(x_i,x_{i+h})\ge s^\delta\).
   For these tests and for (1) there is no restriction on the
   distance of h from the subgroup in part 3.

The stated irrationality exponent and the Vojta preprint are
separate unverified external inputs. The results conditional on them
concern sequences with \(s\to\infty\). In the presence of the period
lower bound \(s^\sigma=o(p)\). Equation (1) thus removes the residual
\(1/6\) in [the short-return ratio estimate](RATIO_WORDS.md)
when \(M=o(p)\).

## 1. Removing dates for all pairs simultaneously

We spell out the [WEDGE](WEDGE.md) input used here. With
\(N=\lfloor\log_3 s\rfloor\), write L and \(\kappa>0\) for
its fixed constants at \(\eta=0.00005\), decreasing \(\kappa\)
to less than \(1/4\) if necessary. Among distinct launches on
this cycle, the number of first members x admitting a partner y
and a positive rational q with
\[
       q\notin\langle 2,3\rangle,\qquad
       H(q)\le s^\kappa,\qquad |y-qx|\le s^\kappa                 \tag{3}
\]
is at most \(s^\sigma\) when both trajectories meet the following
window conditions. Both start in \([s,4s)\), remain at least s,
and have at most \(\kappa N\) marked dates in total on the next
\(LN\) departures. We may also require both endpoints unmarked.
All first-column states at every fixed date are distinct by
primitivity. The numerical comparison is
\(0.528/\gamma+0.00005<\sigma\).
Here \(\langle 2,3\rangle=\{2^a3^b:a,b\in\mathbb Z\}\).

Remove the dates marked at either end of the window, and those
with more than \(\kappa N/2\) marks during its departures.
This costs \(O(M)\) by summing window counts cyclically, including
when a window wraps. Remove all first members in the preceding test.
No remaining ordered pair satisfies (3).

Two distinct odd cycle states are prime to three by the recurrence.
Their ratio cannot belong to \(\langle 2,3\rangle\). If their gcd
were at least \(s^{1-\kappa/2}\), their reduced ratio would have
height at most \(4s^{\kappa/2}\le s^\kappa\), violating (3).
This proves part 1 with \(\xi=\kappa/2\). The removal of common
dates for **all** pairs is important here. A separate estimate for
each h need not give such a removal.

## 2. Exact ratios and radicals

Fix h and q. At most \(O(M+s^\sigma)\) dates have either member
of their pair in the removed set. On the rest, an exact ratio
requires \(H(q)>s^\kappa\). We show the surviving hits must be
far apart.

We record size bounds useful also for curves. If a length-t segment
starts unmarked, ends at an odd state, and \(1\le t\le\log s\),
write
\[
 2^a X'=3^t X+C,\qquad
 C=\sum_{j=0}^{t-1}3^{t-1-j}2^{A_j}
\]
where \(A_j\) is the prefix clock. Then \(a\le 2t+3\),
\(0<C\le2^{6t}\). Indeed
\(a=t\gamma+\log(X/X')+\sum_{j<t}\log(1+1/(3x_{i+j}))\),
where the last sum is \(O(t/s)\). The same formula at each prefix
gives \(2^{A_j}\le 8\cdot3^j\), proving the carry bound.
If the endpoint is unmarked too, \(|a-t\gamma|\le3\).
The intermediate heights can be arbitrarily large.

Two surviving hits separated by \(1\le t\le c\log s\) give
\[
             2^a X'=3^t X+C,\qquad
             2^b qX'=3^t qX+D .
\]
Here \(1/4<q<4\). For sufficiently small fixed \(c>0\), the ratio
\(2^{b-a}=(3^t X+D/q)/(3^t X+C)\) is within \(o(1)\) of one,
hence is one. Then \(q=D/C\) has height at most \(2^{6t}\le s^\kappa\).
This contradiction proves the spacing assertion. If there is just
one hit and \(p\le c\log s\), use the same hit after a full lap.
Counting the surviving dates gives (1).

For (2), [RAYS §§1–3 and its sparse extension](RAYS.md)
imply that if a shift has a fixed positive proportion of bad
dates in the radical test, some exact ratio occurs on a fixed
positive proportion of all dates. This contradicts (1) since
\(M=o(p)\) and \(s^\sigma=o(p)\). For the gcd test discard dates
with either endpoint marked. On the rest
\(\operatorname{rad}(x_i x_{i+h})\le x_i x_{i+h}/\gcd(x_i,x_{i+h})\),
so a gcd hit implies the radical test with \(\delta/2\) for large s.

## 3. A quantitative bound for curves

Assume \(M=o(p)\). Use any \(\nu>3\) under the irrationality
exponent in part 3. In fact only \(\|d\gamma\|\gg_\nu d^{1-\nu}\)
for positive integers d is needed for the estimate below. One
can use any admissible larger \(\nu\) from a classical two-logarithm
estimate if the resulting weaker rate suffices.

There is an absolute constant \(c>0\) such that for every integer
\(1\le T\le c\log s\) and
\(\operatorname{dist}(h,(p/g)\mathbb Z)>20T\),
and every nonzero polynomial F over \(\mathbb C\) of degree at most D,
\[
 \boxed{\displaystyle
 \#\{i:F(x_i,x_{i+h})=0\}
             \ll_{D,\nu} M+s^\sigma+\frac{p}{T^{1/\nu}} .}          \tag{4}
\]
The need to exclude short offsets is real. At \(h=1\), for example,
one of the lines \(2^aY=3X+1\), \(a=1,2,3\), captures at least
\((p-M)/3\) points. More generally, a bounded-length branch can
itself provide a line.

By factorization we may take F irreducible of positive degree.
Remove the same exceptional dates as in §1 from both columns.
For every ordered pair of remaining hits separated by
\(1\le t\le T\), record the two native words of length t.
Since each is a composition with total at most \(2T+3\), there
are at most \(2^{4T+6}\) word pairs in total. For each pattern
occurring at most \(D^2\) times discard the first members of its
occurrences. This costs \(O_D(s^\sigma)\) by choosing c small.
Every pair still present at distance at most T now has a pattern
occurring more than \(D^2\) times in the earlier list.

Each such pattern defines an invertible affine map
\[
        (X,Y)\mapsto(2^{-a}(3^tX+C),\ 2^{-b}(3^tY+D'))
\]
taking more than \(D^2\) distinct points of the curve back to the
curve. By Bézout it preserves the curve. If no such pair remains
we have the desired spacing bound. Otherwise the invariant curve
is a line by the diagonal argument in [RAYS §2](RAYS.md#2-repeated-visits-to-a-fixed-curve-force-lines).
For clarity, translate the unique fixed point to zero. A defining
irreducible polynomial is then an eigenvector under diagonal
scaling. If \(a\ne b\), the two multipliers are multiplicatively
independent by orders at 2 and 3. Only one monomial can occur.
If \(a=b\), the polynomial is homogeneous because the common
multiplier is positive and different from one. Irreducibility over
\(\mathbb C\) gives a line in either case. Vertical and horizontal
lines contain at most one hit each.

Write the line as \(Y=qX+u\) with nonzero slope. For **every**
remaining short pair we have \(a=b\) by slope invariance, and
the line contains the fixed point
\[
                    (C/\Delta,D'/\Delta),\qquad
                        \Delta=2^a-3^t\ne0 .
\]
This follows either by translation or by inserting the line in
the affine map. There are two cases.

### Two different fixed points

The line through them has rational coefficients with
\(H(q),|u|\le2^{20T}\). Indeed all three integers in each fixed
point formula have magnitude at most \(2^{6T}\), and the slope
and intercept are quotients of two-by-two determinants with
nonzero integral denominator. Take \(c<\kappa/20\). The presence
of an actual hit with both coordinates at least s forces \(q>0\).
Test (3) excludes this line unless \(q=2^m3^j\) with
\(|j|\le20T\).

For such a hit the phase estimate gives
\[
    \Big\| (h-j)P/p\Big\|_{\mathbb R/\mathbb Z}
               \ll s^{\kappa-1}+(p+|j|)/s .
\]
Indeed \(\log(x_{i+h}/x_i)=\log q+O(s^{\kappa-1})\) since the
intercept is small and both endpoints are unmarked. Multiplication
of the step equations along \(0\le h<p\) gives that same log
modulo one to within \(O(p/s)\) of \(hP/p\), and
\(P/p=\gamma+O(1/s)\). The [grouped estimate](GROUPED.md)
gives \(p\le s^{0.39}\) eventually under the sparse-mark hypothesis.
Thus the error is \(o(1/p)\). It follows that \(p/g\mid h-j\),
contrary to the distance hypothesis.

### One common fixed point

Let U be its first coordinate. Every remaining short pair uses
a first-track word which fixes U. All these words are repetitions
of one primitive word on a rational orbit. To see this directly,
\(U=C/\Delta\) has odd numerator and denominator. Starting from
the terminal value U, invert the affine steps of any such word.
The formula \((2^{a_i}z-1)/3\) preserves odd numerator and odd
denominator. Consequently at each forward step the exponent is
forced by the 2-adic order of \(3z+1\). The words are loops from
the same point of a deterministic map. No positivity of U is
needed.

Let d be the least return length and A its binary clock. Then
every represented distance t is a multiple of d and its clock
is \(tA/d\). Since the actual endpoints are unmarked, §2 gives
\[
             3\ge (t/d)|A-d\gamma|\gg_\nu t/d^\nu .
\]
In any T consecutive dates, take the first remaining hit.
All the other hits are spaced from it by multiples of d
at most \(\min(T,O_\nu(d^\nu))\). Hence the number of hits is
\[
                  O_\nu(1+\min(T/d,d^{\nu-1}))
                         = O_\nu(T^{1-1/\nu}).
\]
The distance hypothesis ensures \(T<p\). Covering the lap by
such intervals completes (4).

Finally, the rank rotation in
[PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md#rank-rotation)
gives \(g=1\) below eightfold spread. For part 3 take T tending
to infinity slowly enough that the distance hypothesis holds.
The curve conclusion still permits the indicated resonant shifts.
It does not force many large marks or exclude an unstructured cycle.
