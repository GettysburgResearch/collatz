# Short blocks at prime input, including one additive character

**PROPOSED written argument.** This is the arithmetic part of
[the prime-label theorem](PRIMES.md). We adapt the grid in
[CURVES §§1–2](CURVES.md) with \(P(u)=u\). Our parameter will be
a prime plus a short uniform shift. The prime may carry a weight
\(e(\alpha p)\) where \(e(z)=\exp(2\pi i z)\), with no restriction
on the frequency. We use the prime number theorem, the
Brun–Titchmarsh inequality, elementary estimates for divisors
and the Subspace Theorem cited in CURVES. We include the
exponential sum argument for the ranges used here. See
[arithmetic inputs](PRIME_INPUTS.md) for the outside prime
theorems and the elementary divisor and progression estimates.

There are two different issues with an additive character.

* At one possible macroscopic date it can cancel a Fourier frequency
  of the grid. We omit a neighborhood of that date in this note.
  [PRIMES §3](PRIMES.md#3-restoring-the-deleted-time) restores
  the missing time.
* Very small frequencies are hard to estimate on a cell almost as
  short as their wavelength. We approximate the weight on a sequence
  of scales chosen by an energy bound. This costs a vanishing error
  in the final mean, and makes the required estimates on each of
  those scales power-saving.

## 1. A local exponential sum bound

All logs are natural unless indicated. Fix a compact interval
\(I\subset(0,\infty)\) of positive length. Work inside \(NI\),
allowing a slightly larger fixed compact interval for margins.
Let \(0\le\kappa<1/100\), \(H=N^{1-\kappa+o(1)}\), \(c>0\) fixed,
and suppose
\[
       |\theta-a/q|\le q^{-2},\quad (a,q)=1,\qquad
       N^c\le q\le N^{1-3\kappa}.
\]
When \(\kappa=0\) assume in addition \(q\le N^{1-c}\).
For any interval J of length at most H in that range,
\[
             \sum_{p\in J,\ p\ {\rm prime}} e(\theta p)
                              \ll H N^{-b}                            \tag{1}
\]
for some \(b=b(c,\kappa)>0\). Constants and the onset may also
depend on the compact interval and the subpower factor in H.

To prove this, write \(\Lambda\) for von Mangoldt, \(\mu_M\) for
Möbius, and use subscripts \(\le,>\) to cut off at \(N^{1/4}\).
Vaughan's identity in the form
\[
 \Lambda=\Lambda_{\le}+\mu_{M,\le}*\log
     -\mu_{M,\le}*1*\Lambda_{\le}
     +\mu_{M,>}*1*\Lambda_{>}
\]
follows from \(1*\Lambda=\log\), \(\mu_M*1=\mathbf 1_{\{1\}}\),
where the star denotes Dirichlet convolution. The first term
vanishes here. Coefficients after grouping divisors cost
\(N^{o(1)}\), by the elementary divisor bound. A logarithm on an
inner unweighted sum can be removed by partial summation, with
the same allowance, since the estimates below hold on subintervals.

For the two middle terms sum over \(d\asymp D\le O(N^{1/2})\)
of the bounds
\[
          \min(H/D+1,1/\|\theta d\|_{\mathbb R/\mathbb Z})
\]
for the inner geometric sums, up to absolute factors. On a block
of length at most \(q/4\) the points are separated on the circle
by at least \(1/(2q)\). For \(2D\le q/4\) (using \(D\le d<2D\))
they are also that far from zero. In this case the sum is
\(O(q\log(2q))\). Otherwise the bound is
\[
   \ll(1+D/q)(H/D+q\log(2q))\ll H/q+D\log(2q).
\]
Both save a power compared to H.

For the last term take dyadic variables \(d\asymp D,\ l\asymp R\)
with \(DR\asymp N\) and both at least a constant times \(N^{1/4}\).
The coefficients are separate in d and l, by grouping \(1*\mu_{M,>}\)
on the d side and \(\Lambda_>\) on the l side. Apply Cauchy–Schwarz
in d and expand in \(l,l'\). For a nonempty inner interval in d we
need \(|l-l'|\ll H/D\), and its length is \(O(H/R+1)\).
The diagonal costs \(O(H)\) before the factor D. Grouping differences
in blocks of length at most \(q/4\) as above, the square of the sum
is bounded by
\[
   N^{o(1)} D\left[H+
     R(1+H/(Dq))(H/R+q\log(2q))\right].
\]
After division by \(H^2\) this is at most
\(N^{o(1)}(D/H+R/H+1/q+Nq/H^2)\), which saves a power.
Summation over the blocks, removal of prime powers of exponent
at least two at cost \(N^{1/2+o(1)}\), and partial summation give
(1). The case \(\kappa=0\) uses its additional upper bound for q.

## 2. At most one exceptional time

Take \(p\) uniform on the primes of \(NI\), write \(L=\log N\),
and take an arbitrary sequence \(\alpha=\alpha_N\) on the circle.
Passing to a subsequence, one of the following two cases holds.

1. For every fixed \(\epsilon>0\) some \(a_\epsilon>0\) excludes all
   rational approximations of denominator \(\le N^{a_\epsilon}\)
   within \(N^{-\epsilon}\) of \(\alpha\), for all large N.
2. There are rationals \(r_N\) of denominator \(N^{o(1)}\) with
   \(-\log\|\alpha-r_N\|_{\mathbb R/\mathbb Z}/L\to w\)
   for \(0<w\le+\infty\), allowing equality to the rational.

Indeed if case 1 fails, fix an offending \(\epsilon\) and take
the denominator exponent successively tending to zero along an
infinite subsequence. Extract the displayed limit by compactness.
Set \(\nu=\log 2-\tfrac12\log 3\). The only date to be excluded
is \(w/\nu\) in case 2 when w is finite.

Fix \(0<\kappa<1/100,\ t_*<(1-\kappa)/\nu\) positive. Choose
a closed subset \(K\subset(0,t_*]\) avoiding the exceptional date,
compact in \((0,\infty)\). Put
\(\rho=1-\kappa-\nu t_*>0\). Keep the D and column A from CURVES
(1)–(2), with r entries in A, and all its hypotheses on A.
For a finite list of strictly separated intervals \([s_j,t_j]\)
in K write
\[
 n_s=\lfloor sL\rfloor,\quad h_j=n_{t_j}-n_{s_j},\quad
 k_j=n_{s_j}/2+O(\sqrt L)\ \text{integral},\qquad
 Z_j(v)=3^{k_j}2^{-n_{s_j}}A v/D.
\]
For sufficiently small fixed \(\lambda>0\) impose
\(\sum_j(t_j-s_j)\le\lambda\). Test the torus coordinates
\(Z_j(v)/2^{h_j}\) at integer row frequencies \(u_j\) of sup
norm at most \(2^{h_j} N^\xi\), with \(\xi>0\) small as in
CURVES §1. The resulting character is \(e(\beta v)\) with
\[
              \beta=\sum_j 3^{k_j}2^{-n_{t_j}}u_j A/D .
\]
For a nonzero tuple write \(s'\) for the start of its earliest
active interval. For any fixed \(a>0\) we may ensure
\[
         N^{-\nu s'-a}\le|\beta|\le N^{-\nu s'+a}                  \tag{2}
\]
by taking \(\lambda\) small enough in terms of a and r and then
\(\xi\) small enough for the list of m intervals.

For the upper bound sum directly. For the lower bound use the proof
of CURVES (4) with one modification. On the minimal rational subspace
obtained there, pass to a subsequence with fixed nonzero support in
the dates. Among the free coordinates there is one on the earliest
active date, since the subspace splits as a product by date. Replace
that coordinate at infinity by the indicated form \(F\), now with
\(F=2^{n_{t_m}}D\beta\). Its coefficient is nonzero by rational
independence of the entries of A. A violation of the lower bound in
(2) makes the replacement factor
\(\ll N^{-a+\lambda\log2+o(1)}\). The full product is at most this
factor times \(N^{r(\lambda\log2+m\xi)+o(1)}\). Choosing the sum of
the two positive exponents less than \(a/2\) gives the same Subspace
Theorem contradiction as in CURVES. In dimension one the single
active date gives (2) directly. The condition on \(\xi\) concerning
the time gaps in CURVES still applies.

Choose \(a\) sufficiently small in terms of \(\rho,\nu\min K\) and
the positive distance from \(\nu K\) to w when finite and relevant.
In particular
\[
        N^{-1+\kappa+\rho/2}\le|\beta|
                 \le N^{-\nu\min K/2}.
\]
If additionally \(|\beta|\ge N^{-1+4\kappa}\), then for
\(l=0,1,-1\) we can apply (1) at \(\theta=l\alpha+\beta\)
with some **common** \(c>0\) depending on the fixed K, sequence
and \(\kappa\), independent of the number of intervals.

Indeed Dirichlet approximation gives a reduced rational of denominator
\(q\le Q=\lfloor N^{1-3\kappa}\rfloor\) with error at most
\(1/(qQ)\). For \(l=0\) a denominator \(<N^c\) with sufficiently
small c would force numerator zero, impossible by the lower bound
on \(|\beta|\). For \(l=\pm1\) it would give a rational approximation
to \(\alpha\) of discrepancy \((1+o(1))|\beta|\), up to sign in the
difference. In case 1 this is excluded by taking
\(c<a_{\nu\min K/3}\). In case 2 the rational must coincide on
the circle with \(r_N\) for small c, by separation of distinct
rationals by at least the reciprocal product of denominators.
Here choose c also smaller than \(\min(\nu\min K,w)/4\).
The discrepancy exponent in (2) is bounded away from w, giving
a contradiction in this case as well.

## 3. Using many possible scales only to pick one

Fix \(0<\eta<1/10\), let U be uniform on the integers from 0 to
\(\lfloor N^\eta\rfloor-1\), independent of p. For each of the three
functions \(\psi=1,\cos(2\pi\cdot),\sin(2\pi\cdot)\) use the real
weight on integers
\[
             W(v)=N\,\mathbb E[1_{p+U=v}\psi(\alpha p)].
\]
It is bounded by \(C_\eta\) by Brun–Titchmarsh on intervals of length
\(\lfloor N^\eta\rfloor\) and the prime number theorem on \(NI\).
The weight outside \(NI\) has total absolute mass \(o(N)\).
Extend W on the full integer line by the same formula.

Take \(\kappa=\kappa_j=8^{-j}/100,\ j\ge1\). For each j use
aligned dyadic partitions of the integers of lengths
\[
  H=2^{\lfloor((1-\kappa)L-\sqrt L)/\log 2\rfloor},\qquad
  F=2^{\lfloor(1-6\kappa)L/\log 2\rfloor}.
\]
Write \(E_H,E_F\) for the averages within their respective blocks,
and take norms with respect to counting measure divided by N.
For each fixed number of indices the partition pairs are nested
in disjoint scale ranges for all large N, since
\(6\kappa_{j+1}<\kappa_j\). Thus by orthogonality
\[
        \sum_{j=1}^J\|E_F W-E_H W\|_2^2
                                  \le\|W\|_2^2\ll_\eta 1.
\]
After passing to a further subsequence where each norm has a limit
for all three weights,
\[
                \lim_{j\to\infty}\limsup_N
                       \|E_F W-E_H W\|_2=0.                          \tag{3}
\]

Let S average the translates by the first
\(B=\lfloor N^{1-5\kappa}\rfloor\) nonnegative integers. Then
\(S(W-E_FW)=O_\eta(F/B)\) from the two incomplete blocks.
The norm \(\|S E_H W-E_H W\|_1\) is \(O_\eta(B/H)\) because
only boundary points matter. By (3), Cauchy–Schwarz on the
\(O(N)\) support and contraction of S, we have
\[
             \lim_{j\to\infty}\limsup_N
                     \|S W-E_H W\|_1=0.                            \tag{4}
\]
On the union of H-cells wholly in \(NI\) use the corrected weight
\[
              W^\circ= C_0+W-SW+E_H W,\qquad
                       C_0=4C_\eta+1.                              \tag{5}
\]
This lies between 1 and a fixed \(O_\eta(1)\). The uncovered endpoints
have \(o(N)\) sites. We can sample by the positive weight (5) for
each fixed j. The constant \(C_0\) will be subtracted by using the
ordinary theorem. The change other than this constant costs (4)
only at the **final** passage back to the desired mean.

## 4. The grid law for the corrected weights

Fix j and the compact K as in §2. Conditional on each retained
H-cell, sample v using (5). For any \(E_i'=o(L)\) nonnegative
integers indexed by the time intervals, the arrays
\[
        \left(\lfloor Z_i(v)\rfloor\bmod 2^{h_i},\,
                \lfloor3^{E_i'}\{Z_i(v)\}\rfloor\right)_i           \tag{6}
\]
are within \(o(1)\) in total variation of independent uniform
coordinates on their finite ranges, for any fixed list as in §2,
with \(\lambda\) sufficiently small. The convergence holds uniformly
over the H-cells for each such list. Floors and fractional parts
act coordinatewise.

To see this consider one tested nonzero tuple. The contribution
of the constant and the H-average in (5) to the cell Fourier sum
divided by H is \(O_\eta(1/(H|\beta|))=O_\eta(N^{-\rho/3})\).
By shifting the cell in the sum for SW and bounding the endpoints,
the contribution of \(W-SW\) is, up to \(O_\eta(B/H)\), the cell
sum for W divided by H multiplied by a factor of size
\(O(\min(1,B|\beta|))\). For \(|\beta|\le N^{-1+4\kappa}\)
this gives \(O_\eta(N^{-\kappa})\). For larger \(|\beta|\)
expand W, condition on U and write the sine or cosine as a
combination of additive characters. For each U the prime interval
is the intersection of \(NI\) with the given cell shifted by
\(-U\). Apply (1) at the frequencies of §2. The factor
\(N/\#\{p\in NI\}\ll\log N\) is harmless. Dividing by the
cell average of (5), at least one, gives a power saving
\(O(N^{-b'})\) on all the tested nonconstant conditional
Fourier coefficients. The exponent may be chosen independent
of the length of the list.

Further decrease \(\lambda\) and then \(\xi\) so that
\(r(\lambda\log2+m\xi)<b'/2\). This is compatible with (2),
since the exclusion there used a fixed a and K. The number of
tested tuples is at most \(N^{b'/2+o(1)}\). The Fejér smoothing
and boundary coupling in CURVES §2 therefore give (6).
No prime number theorem on these shrinking cells was used.
The correction (5) and the positive background are important for
interpreting the conditional statement. Passing from (6) to the
original prime sample still requires the orbit comparison in
[PRIMES](PRIMES.md).
