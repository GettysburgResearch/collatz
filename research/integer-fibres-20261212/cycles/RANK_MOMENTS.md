# Separation inside fibres of three-launch sums

**Proposed written theorems with finite checks.** Consider a primitive
cycle of positive odd states
\[
    2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad
    s=\min_i x_i,\qquad x_i<4s .
\]
The least odd period is p. Write \(r_i\in\{0,\ldots,p-1\}\) for the rank
of \(c_ix_i\) in increasing order, with \(c_i=2\) below \(2s\) and
1 otherwise. Write \(Y_{r_i}=c_ix_i\). Throughout suppose
\[
                    p^{2.53}\le s\le p^{3+o(1)} .                 \tag{1}
\]
As in [DEVIATION](DEVIATION.md), this range for large cycles uses
[AXES](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/returns/AXES.md)
and the reported bound on \(\mu(\log_2 3)\) of
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079).
We have not replayed the latter preprint's formalization. Both can
be avoided by supplying (1). The additional analytic input here is
the [Bourgain–Demeter decoupling theorem, Theorem 1.1](https://arxiv.org/pdf/1403.5335#page=2).

## 1. Two consequences

Use binary logarithms for information. Draw three ranks
\(r=(r_1,r_2,r_3)\) independently, each with maximum point probability
\(p^{-1+o(1)}\). Put \(Z=\sum_jY_{r_j}\). For **arbitrary nonzero
integer coefficients** \(b_j\) one has
\[
 \begin{split}
 H_2\left(\left\lfloor Z/p\right\rfloor,\ \sum_j b_j r_j\right)
                   &\ge\log s-o(\log p),\\
 H_2\left(\left\lfloor Z/p\right\rfloor\right)
                   &\ge\log(s/p)-o(\log p).                        \tag{2}
 \end{split}
\]
Here \(H_2(X)=-\log\sum_x\Pr(X=x)^2\) is collision entropy. The
second bound is sharp at this resolution, since \(6s\le Z<12s\).
For any fixed \(C^2\) real function f with nowhere vanishing
second derivative on \([2,4]\),
\[
 H_2\left(\left\lfloor p^2 Z/s\right\rfloor,\
        \left\lfloor p^2\sum_j b_j f(Y_{r_j}/s)\right\rfloor\right)
                          \ge 3\log p-o(\log p).                  \tag{3}
\]
The estimates are uniform even for growing \(b_j\).
For instance f can be any fixed power of degree at least two,
the reciprocal or the logarithm. Equation (3) nearly identifies
the ordered triple at the entropy scale from **two** measurements,
irrespective of (2).

The second consequence concerns individual large fibres. Fix a
positive integer J and any fixed finite list \(\mathcal F\) of
functions as in (3). Put
\[
 h=\lfloor s^{1/20000}\rfloor,\qquad N=\lceil\log_3(32s)\rceil.
\]
Use the narrow angle interval, fixed m and common dates
\(t_l\in\{lm,lm+1\}\) for \(0\le lm<JN,\ t_0=0\), of
[TRIPLE_CARRY](TRIPLE_CARRY.md). There is a set of
\(\gg_J p\) launch dates in such an interval, on which the following
holds. A positive fraction of **all ordered triples** there belong to
fibres of the list
\[
                   \left(\sum_{j=1}^3 Y_{r_{i_j+t_l}}\right)_l      \tag{4}
\]
which each contain a subfamily of at least \(s^{1/2000}\) triples
with these simultaneous properties. Given any two different triples
in this subfamily, concatenate their six dates to form
\(I=(i_1,\ldots,i_6)\). For **every** vector of integers with
\(1\le |b_j|\le h\) on all six coordinates,
\[
 \begin{split}
   \operatorname{dist}\left(\sum_{j=1}^6 b_j r_{i_j},p\mathbb Z\right)&>h,\\
   \operatorname{dist}\left(\sum_{j=1}^6 b_j i_j,p\mathbb Z\right)&>h,\\
   \left|\sum_{j=1}^6 b_j f(Y_{r_{i_j}}/s)\right|
                     &>\frac{h}{p^2}\left(1+\frac{p^3}s\right)
                                \qquad (f\in\mathcal F).          \tag{5}
 \end{split}
\]
In particular the ordinary sums of three ranks are mutually
separated modulo p, and so are the ordinary sums of the three dates.
The constants implicit in the size statement can depend on J, and
the threshold for s can also depend on \(\mathcal F\).
The six coefficients in (5) can have either sign, including when
the two triples have different coefficient patterns. They must
all be nonzero. The result does not claim disjointness of the two
triples as sets of dates.

## 2. A weighted sixth moment

Here is the precise form of the analytic input needed below. If
\(v_r\), \(0\le r<p\), lie on a fixed compact \(C^2\) plane arc
of nonzero curvature, separated by at least \(c/p\), put
\[
     F(\xi,\eta)=\sum_{r<p} a_r e((\xi,\eta)\cdot v_r),
           \qquad e(t)=\exp(2\pi\mathrm i t).
\]
For every translated square B of side \(2p^2\),
\[
   \frac1{p^4}\int_B |F|^6\ll_{\epsilon,c,\mathrm{arc}}
                             p^\epsilon\left(\sum_r|a_r|^2\right)^3 .
                                                                    \tag{6}
\]
Indeed use Theorem 1.1 cited above with dimension two, Lebesgue
exponent six and \(\delta=p^{-2}\). The exponent in that theorem
is then arbitrarily close to zero. One may translate B to the
origin, changing only phases of the coefficients. Multiply F by
a fixed Schwartz cutoff at spatial scale \(p^2\), bounded below
in magnitude on B and with Fourier support in a ball of radius
\(\delta/10\). Such a cutoff is obtained by dilating the inverse
Fourier transform of a smooth compactly supported bump of integral
one. Each Fourier cap of length \(O(\delta^{1/2})\) sees \(O_c(1)\)
of the resulting bumps, and each bump meets only a bounded number
of caps. Even with the cap restriction written as a sharp cutoff,
the contribution of a single bump with coefficient \(a_r\) has
\(L^6\) norm \(O(p^{4/6}|a_r|)\) by the \(L^{6/5}\) norm of its
Fourier transform and Hausdorff–Young. Summing the squared norms
of the cap contributions gives (6) after decoupling and taking
sixth powers. Orient the normal to give positive curvature.

For use with nonnegative coefficients, a rectangle of width
\(p^{-2}\) in either summed coordinate can be majorized up to an
absolute factor by a translate of
\[
     K(p^2 x),\qquad K(t)=(\sin(\pi t)/(\pi t))^2,\qquad K(0)=1.
\]
Indeed \(K\ge4/\pi^2\) for \(|t|\le1/2\), and its Fourier
transform is the tent supported on \([-1,1]\). Thus each real
coordinate so tested leads to integration on
\([-p^2,p^2]\) with density at most \(O(p^{-2})\), after
taking absolute values. A prescribed integer equality in another
coordinate instead uses ordinary Fourier inversion on \([0,1]\).

## 3. Imposing an additional linear rank test

Use six indices \(r_j\) in the fundamental interval. Put
\(\varepsilon=(1,1,1,-1,-1,-1)\).
For arbitrary nonzero integers \(b_1,\ldots,b_6\), a given integer t,
a real z and \(D\ge0\), the number of sextuples satisfying
\[
  \left|\sum_{j=1}^6\varepsilon_jY_{r_j}-z\right|\le D,\qquad
                     \sum_{j=1}^6 b_j r_j=t
\]
is at most
\[
                  p^{3+o(1)}\left(1+\frac{p^2(p+D)}s\right).       \tag{7}
\]
The \(o(1)\) here and below is uniform in the integer coefficients.
By [RANK_MASK §1](RANK_MASK.md), \(Y_r=2s\,2^{r/p}+O(p)\).
In the first test replace \(Y_r/s\) by \(2\cdot2^{r/p}\), then
cover the resulting interval by \(O(1+p^2(p+D)/s)\) intervals of
width \(p^{-2}\). Use
\[
           F(\xi,\eta)=\sum_{r<p}e(2\xi\,2^{r/p}+\eta r).
\]
For each small interval Section 2 bounds the count by an absolute
constant times
\[
      \frac1{p^2}\int_{-p^2}^{p^2}\int_0^1
                 \prod_{j=1}^6 |F(\varepsilon_j\xi,b_j\eta)|\,d\eta\,d\xi.
\]
Hölder with exponent six removes the different coefficients.
In each sixth moment the substitution \(b_j\eta\) has no cost,
by periodicity and integrality. Replace \(\eta r\) by
\((p\eta)(r/p)\) and average the new second variable over p
complete periods of length p instead of one. Now (6) applies
to \((2\cdot2^{r/p},r/p)\), proving (7).

Similarly, for f as in (3), prescribed real centers z,w and
\(D,E\ge0\), the number of sextuples satisfying
\[
 \left|\sum_{j=1}^6\varepsilon_j Y_{r_j}-z\right|\le D,\qquad
 \left|\sum_{j=1}^6 b_j f(Y_{r_j}/s)-w\right|\le E
\]
is at most
\[
                   p^{3+o(1)}(1+p^2D/s)(1+p^2E).                 \tag{8}
\]
Use the exact points \((Y_r/s,f(Y_r/s))\). Their separation
is \(\gg1/p\) by the rank approximation and \(s\ge p^{2.53}\).
Both coordinates now use the real test. In the second integration
variable substitute \(b_j\eta\) after Hölder in the j-th factor.
This produces \(|b_j|\) intervals of length \(2p^2\), canceled
by the Jacobian, so (6) applies uniformly again. The lower
bound on s could equally be replaced here by a direct separation
assumption.

For (2) use (7) with \(D=p\), \(z=t=0\) and the second triple's
coefficients opposite to the first. Each sextuple carries probability
at most \(p^{-6+o(1)}\). The resulting collision probability is
at most \(p^{-3+o(1)}(1+p^3/s)=s^{-1+o(1)}\) by (1). For the
second line use \(b_j=1\) on the first triple and sum the estimate
over \(O(p)\) possible t. Equation (3) follows identically from
(8) with \(D=s/p^2,\ E=p^{-2}\).

## 4. Selecting many separated triples on one list

Take any angle interval of length \(10^{-6}/J\) in \([0,1)\)
with \(\gg_J p\) of the angles \(\log_2(Y_r/(2s))\), using a
fixed finite partition to ensure existence. Draw the three dates
independently and uniformly there, using the cyclic lap. There
are \(M\asymp_J p^3\) ordered triples. Write L for their list
(4). By (2) of TRIPLE_CARRY,
\[
              H(L)\le0.9985\log s.
\]
Consequently a positive fraction of all triples lie in fibres
of size at least \(M s^{-0.999}\). Indeed the expected log fibre
size is \(\log M-H(L)\). Upper bound each log size by \(\log M\)
on the large fibres and \(\log M-0.999\log s\) otherwise.

Put \(U=1+p^3/s\). Count all ordered pairs in the same fibre that
fail any test of (5). Each such pair already has equal sums of
Y since \(t_0=0\). There are \(O(h^6)\) coefficient vectors and
\(O(h^2)\) choices of exact t when imposing the first test of
(5) as a failure in (7). Indeed a multiple of p within h of
the six-term combination has multiplier of magnitude at most
\(7h\), and the remainder has magnitude at most h. For the date
test, \(r_i=r_0+iA\bmod p\), where \(A=\sum_{i<p}a_i\) is
coprime to p by RANK_MASK §1. For each of \(O(h)\) possible
date combination residues we therefore have a prescribed rank
combination modulo p, with \(O(h)\) possible lifts. For the
last test of (5) use (8) with \(D=0,\ E=hU/p^2\). Hence the
total number of failing ordered pairs, including the diagonal,
is at most
\[
                    p^{3+o(1)} h^8 U.                             \tag{9}
\]
This count is symmetric in the two triples, by ranging over
all choices of the coefficients.

Delete all triples with more than \(h^9 U\) failing partners.
This costs \(o(M)\) triples by (9). Among the large fibres a
positive fraction of the original mass is still in fibres
retaining at least half their members. In each such fibre take a
retained triple, discard its failing partners including itself,
and continue. This gives at least
\[
      \frac{M s^{-0.999}}{2h^9 U}
                   \ge s^{0.001-9/20000-o(1)}
                   \ge s^{1/2000}
\]
pairwise separated triples by (1), proving (5).

## Scope and replay

The result forces many representations of a common list to be
arithmetically separated even though the vertical sums agree.
It does not preclude such families. In particular (2) recovers
entropy only at the indicated coarse resolution. The entropy of
the remaining digits of the sum is not bounded below by this
argument.

[RankMoments.lean](RankMoments.lean) checks the finite degree
count and the greedy selection inside a retained fibre, and the
bound on the multiple of p for any number of coefficients.
Lean 4.36.0 with Mathlib and warnings as errors prints only
\(\texttt{propext}\), \(\texttt{Classical.choice}\) and
\(\texttt{Quot.sound}\) among the axioms. The analytic estimates,
the use of TRIPLE_CARRY and the asymptotic arguments are written
proofs.
