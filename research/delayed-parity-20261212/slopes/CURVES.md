# Joint orbit labels along one parameter

**PROPOSED written theorem with source-qualified inputs.**
The starting point is the joint path and landing argument of PR230.
The question here is what happens when the slopes move, have opposite
signs, or come from a curve. The proof uses [the moving-slope estimate](PAIR_KERNEL.md),
a simultaneous oscillatory estimate on shrinking intervals and the
prior results listed below. None of the asymptotic conclusions here
has been formalized.

Use \(T(2x)=x,\ T(2x+1)=3x+2\) on the positive integers and let \(Q_j\)
count odd inputs in the first j steps. Put
\[
    \nu=\log2-\tfrac12\log3,\qquad
    \gamma=\log_2 3,\qquad G=2^{\mathbb Z}3^{\mathbb Z}.
\]
All unmarked logs are natural. A mark is a fixed bounded function
\(f\) with natural mean \(p\) and \(f(Tx)=f(x)\) for x above a fixed
cutoff. Components and hitting indicators are examples under the
density inputs in [Applications](APPLICATIONS.md).

## The theorem

Let \(I\) be a compact real interval of positive length. Let
\(P_1,\ldots,P_b\) be fixed real analytic functions on a connected
open neighborhood of I, linearly independent modulo constants over
the reals. Take a fixed real algebraic matrix A with b columns and
r rows such that
\[
                 u^\top A\ne0\quad (0\ne u\in\mathbb Q^r).
\]
Write \(P=(P_1,\ldots,P_b)^\top\). Taking \(A\) to be the identity
already covers the signed rational and curved examples below.

For \(N\to\infty\), let v be uniform on the integers in \(NI\).
Take a fixed number d of inputs
\[
  x_i(v)=y_i(v)+O(1),\qquad
  y_i(v)=b_i+\frac{N}{D}\,c_i A P(v/N),                              \tag{1}
\]
where the \(x_i\) are positive integers, \(D\ge1\) is integral,
\(c_i\in\mathbb Z^{1\times r}\) are nonzero rows and \(b_i\) arbitrary
real translations. They can all vary with N. The errors may depend
arbitrarily on v. Assume
\[
\begin{split}
 &D+\max_i\|c_i\|_\infty=N^{o(1)},\qquad
         c_i\ne g c_j \quad(i\ne j,\ g\in G),\\
 &y_i(v)\asymp N,\qquad |y_i'(v)|\asymp1\qquad(v/N\in I),            \tag{2}
\end{split}
\]
where the last line concerns the smooth functions on the entire real
interval, with uniform constants. Then for any marks \(f_i\) with
respective means \(p_i\),
\[
         \boxed{\ \mathbb E_v\prod_i f_i(x_i(v))
                         \longrightarrow \prod_i p_i.\ }            \tag{3}
\]
Thus one may use slopes \(\lambda_i\) in a fixed compact subset of
\(\mathbb R\setminus\{0\}\), with numerators and denominators
\(N^{o(1)}\) and ratios outside G. By §6 below, exact ratios \(2^u3^v\) with \(|v|/\sqrt{\log N}\to\infty\)
are also allowed. The result also covers any fixed
real algebraic slopes of distinct classes, by choosing a rational
basis of their rational span in the single column of A. In particular
the parameter x can drive \(x,N-x,\lfloor x^2/N\rfloor\) and
\(x+\lfloor x^2/N\rfloor\) together away from the endpoints.

For fixed profiles it suffices that the positivity and derivative
conditions hold off a finite set, in the sense that (2) holds on
every closed subinterval avoiding it. One first restricts to a finite
union of those intervals and then sends the omitted length to zero.
All inputs still have to be defined whenever used.

### Inputs and relation to earlier work

* [PR230, FLOW §§1–4](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md)
  gives the order and carry comparisons for a single uniform integer,
  the construction of limiting grade maps and the low-degree
  independence argument. [JOINT §3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md)
  gives their vector implementation and the tightness argument.
* [PR230, INDEPENDENCE §§1–4](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md)
  proves (3) for fixed positive rational slopes and also treats
  large common odd smooth spacings. We use its landing method,
  the [mixed-family joining bound](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
  and [SPECTRUM, Consequences](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md).
  We make no large-spacing claim in (1).
* We use the [rational p-adic Subspace Theorem with algebraic linear forms, Evertse Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1).
  The forms at finite places below have rational coefficients. The
  algebraic coefficients, needed only for the optional matrix A, occur
  at the real place.

The following sections supply the new common-input estimates and
specify how they enter the prior arguments.

## 1. Separating frequencies at different dates

Write \(L=\log N,\ n_s=\lfloor sL\rfloor\).
Fix \(0<\kappa<1/4\). We will partition the sample into consecutive cells
of common integer length \(N^{1-\kappa+o(1)}\), with a negligible
incomplete piece dropped. Fix
\[
 0<t_*<(1-\kappa)/\nu,\qquad
 \rho=1-\kappa-\nu t_*>0.
\]
Take finitely many strictly separated intervals
\(0<s_1<t_1<s_2<\cdots<s_m<t_m\le t_*\).
Put \(h_j=n_{t_j}-n_{s_j}\), \(k_j=n_{s_j}/2+O(\sqrt L)\) integral.
The sum of durations will be bounded by a sufficiently small
\(\lambda>0\) depending on the fixed data and \(\kappa,\rho\).
The constants implicit in the next estimates can depend on the
chosen intervals. For a small fixed \(\xi>0\) let
\[
      M_j=\lfloor 2^{h_j}N^\xi\rfloor,\qquad
      a=\frac1D \sum_{j=1}^m 3^{k_j}2^{-n_{t_j}} u_j A ,
           \quad u_j\in\mathbb Z^{1\times r},\quad
                      \|u_j\|_\infty\le M_j.
\]
For every tuple not identically zero,
\[
              N^{-1+\kappa+\rho/2}\le\|a\|_\infty
                                  \le N^{-\nu s_1/2}                \tag{4}
\]
for all sufficiently large N. In choosing \(\xi\), take it smaller
than \(\nu s_1/4\), smaller than one fourth of every positive gap
times \(\log 2\), and small enough in terms of m that
\(r(\lambda\log 2+m\xi)<\rho/10\). The upper bound follows immediately.

For the lower bound choose an algebraic column z for which the
entries of \(Az\) are rationally independent. For example take
\(z=(1,\zeta,\ldots,\zeta^{b-1})^\top\), where the degree of the real
algebraic number \(\zeta\) over the field of A is greater than b.
Such degrees exist by taking real roots of 2 of sufficiently high
prime degree. Suppose the lower bound fails infinitely often.
Each array of the integer Fourier coordinates gives a rational vector
\[
        Y_{j,l}= 2^{n_{t_m}-n_{t_j}}3^{k_j}u_{j,l},\qquad 1\le l\le r .
\]
On a subsequence choose a smallest rational linear subspace containing
all these vectors, minimizing the dimension among infinite
subsequences. Every fixed rational relation on it separates by date.
Indeed after clearing its denominators, any nonzero combination from
one date has valuation at 2 in
\[
 [n_{t_m}-n_{t_j},\
         n_{t_m}-n_{s_j}+\xi L/\log2+O(1)] .
\]
These intervals are separated by growing gaps. A sum of terms at
distinct valuations cannot vanish. Applying this to a basis of the
relations shows that the subspace is a product of rational subspaces
indexed by date.

Choose free coordinate entries on each such subspace and express
the others as fixed rational combinations of those entries.
The linear form \(F(Y)=\sum_{j,l}(Az)_lY_{j,l}=2^{n_{t_m}}Daz\)
has nonzero coefficient on each free entry by rational independence.
Zeros of individual free entries can occur only finitely often by
minimality. In dimension one the surviving frequency before dividing
by D has magnitude at least a fixed multiple of
\(N^{-\nu t_*+o(1)}\), which suffices. In higher dimension take F
in place of one coordinate at infinity, keeping all other coordinates,
and use the coordinate forms at 2 and 3. For each free entry the
product of its three absolute values is at most \(M_j\). Replacing
the chosen coordinate multiplies the product by at most
\[
   \frac{|F(Y)|}{|Y_{j,l}|}
      \ll N^{-1+\kappa+\rho/2+\nu t_*+o(1)}
       = N^{-\rho/2+o(1)} ,
\]
since \(3^{k_j}2^{-n_{t_j}}\ge N^{-\nu t_*+o(1)}\).
Thus the resulting product is bounded by a negative power of N,
while all heights are at most polynomial in N. Passing to a primitive
vector can only decrease this product by the product formula.
The Subspace Theorem puts the vectors on finitely many proper
rational subspaces, also allowing finitely many lines for bounded
primitive heights. This contradicts minimality and proves (4).

## 2. A common grid conditional on a short cell

Define the vector
\[
     Z_j(v)=\frac{N}{D}3^{k_j}2^{-n_{s_j}} A P(v/N).
\]
For any nonnegative integers \(E_j=o(L)\) the joint array
\[
    \left(\lfloor Z_j\rfloor\bmod2^{h_j},\
               \lfloor3^{E_j}\{Z_j\}\rfloor\right)_{1\le j\le m}      \tag{5}
\]
is asymptotically uniform in total variation conditional on the
cell containing v, **in mean over the cells**. All coordinates of
the limiting comparison are independent. We justify this with
rates only for fixed time configurations.

The Wronskian of the analytic derivatives \(P'_1,\ldots,P'_b\)
is not identically zero. Indeed a basis of their span with distinct
Taylor orders at an interior point is obtained by elimination, and
the leading Wronskian coefficient of that basis is a nonzero
Vandermonde factor. Discard arbitrarily small neighborhoods of
its finitely many zeros in I, working on the remaining intervals.
On each such compact interval the functions
\(\phi(u)=aP(u)/\|a\|_\infty\) satisfy
\[
 \max_{1\le j\le b}|\phi^{(j)}(u)|\gg1,\qquad
                 |\{u:|\phi'(u)|\le\delta\}|\ll\delta^{1/b}.       \tag{6}
\]
For the second bound cover the product of the interval and the unit
sphere of rows by finitely many rectangles, each with one indicated
derivative bounded away from zero. If that derivative is of order
\(j\ge2\), a sublevel set for \(\phi'\) of length measure m contains
j points separated by \(\gg_j m\). Divided differences and the mean
value theorem give \(1\ll_j\delta m^{1-j}\). For \(j=1\) the set is
empty for sufficiently small \(\delta\).

Choose a fixed \(\eta<\min(\kappa/4,\rho/12)\) positive and take
\(\delta=N^{-\eta}\). For the frequency tuple in (4) the exponential
test on \(Z_j/2^{h_j}\) is
\[
                       e(NaP(v/N)),\qquad e(x)=\exp(2\pi i x).
\]
By (6), cells whose closures meet \(|\phi'|<\delta\) have total relative
length \(O(\delta^{1/b})\), since the cells are \(o(\delta)\) in the
u variable and the second derivatives are uniformly bounded.
On each other cell the continuous normalized integral is
\(O(N^{-1+\kappa+o(1)}\|a\|_\infty^{-1}\delta^{-2})\) by integration
by parts. By (4) this is \(O(N^{-\rho/4})\) for large N.

To replace the continuous integral by the discrete sample, a bound
involving \(N^{-\nu s_1/2}\) alone might be too weak for the sum over
frequencies. Instead use the elementary first derivative estimate
for exponential sums on this good cell. Here are details avoiding
a monotonicity assumption. For \(g(v)=NaP(v/N)\) the differences
\(\Delta_v=g(v+1)-g(v)\) have fixed sign and
\(\|a\|_\infty\delta\le|\Delta_v|\le1/2\) within the cell.
Their total variation is \(O(\|a\|_\infty)\). Summing
\((e(g(v+1))-e(g(v)))/(e(\Delta_v)-1)\) by parts gives the same bound
as the continuous one, including an endpoint allowance of one summand.
Thus each nonconstant conditional Fourier coefficient has mean
absolute size \(O(N^{-\eta/b}+N^{-\rho/4})\) over retained cells.

Choose \(\lambda\) and then \(\xi\) above sufficiently small that
\[
       r(\lambda\log2+m\xi)<\min(\eta/(2b),\rho/10).
\]
There are at most \(N^{r(\lambda\log 2+m\xi)+o(1)}\) tested tuples.
Convolving each torus coordinate with a normalized Fejér kernel of
order \(M_j\) gives a density whose sup distance from one tends to
zero in mean. For each coordinate the Fejér displacement exceeds
\(2^{-h_j}N^{-\xi/2}\) with probability \(O(N^{-\xi/2})\) by the
kernel bound \(O(1/(M_j\|u\|^2))\). The smoothed variable lies that
close to a boundary of the partition into \(2^{h_j}3^{E_j}\) cells
with probability \(O(3^{E_j}N^{-\xi/2})+o(1)\) in mean. This tends to
zero. Coupling on the same partition gives (5). Cells crossing the
finitely many discarded interval boundaries cost \(o(1)\), and one
may finally shrink the discarded neighborhoods to zero.

## 3. One date with several slopes

Take a finite family of deterministic prospective grades
\(g=n_s/2+O(\sqrt L)\) at a single positive starting date s, with
end date t, \(h=n_t-n_s\). Set k to the least listed grade and
\(e=g-k\). Write the corresponding \(Z\) of §2 as \(w+\theta\),
where w is integral. For now take \(x_i=\lfloor y_i\rfloor\).
Ignoring the initial rounding, the prospective input is
\[
  \left\lfloor3^g2^{-n_s}y_i\right\rfloor
      =3^e c_i w+
            \left\lfloor3^e(c_i\theta+3^k2^{-n_s}b_i)\right\rfloor. \tag{7}
\]
The difference in the unrounded argument for \(x_i\) is
\(O(N^{-\nu s+o(1)})\). We may read all these inputs modulo \(2^h\)
from (5) up to \(o(1)\) conditional error in mean. Indeed choose a
common \(E=o(L)\) with \(3^E\) larger than
\(3^{\max e}\max_i\|c_i\|_1\) by a factor tending to infinity.
Under the ideal independent grid choose a continuous uniform phase
in each small cell. Then \(3^e c_i\theta\) modulo one is uniform
unconditionally since \(3^e c_i\) is a nonzero integer row. The
probability of any floor ambiguity, allowing the stated rounding
error, tends to zero. This also justifies using exact uniform
continuous phases under the comparison law.

Consider now one prospective grade per arm. Under that law w is a
vector of independent binary inputs through h bits. One can extend
them by independent higher bits. For each row let \(u_i\) be the
minimum valuation of its nonzero entries. It is \(o(L)\). Conditional
on the phase, the first \(u_i\) bits of each arm in (7) are fixed.
Unconditionally each arm is uniform modulo \(2^h\), because \(w+\theta\)
is uniform on a continuous cube of side \(2^h\) and the linear row
is integral and nonzero. Its centered count through \(u_i\) steps
is therefore \(o_{\Pr}(\sqrt L)\). Peel those steps from that arm.
Its new integer row is
\[
                   3^{e+Q_{u_i}}2^{-u_i} c_i .
\]
It has an odd entry, log size \(o(L)\), and no two new rows are in
the same \(3^{\mathbb Z}\) class, by (2). Its offset is fixed given
the phase. Apply [PAIR_KERNEL §3](PAIR_KERNEL.md#3-from-the-pair-to-a-vector)
conditionally for \(h-\max_i u_i\) more steps. The conclusion is
uniform in the offsets and peeled rows by the sequential formulation
there. The remaining individual terminal pieces of length at most
\(\max_i u_i\) have \(o_{\Pr}(\sqrt L)\) centered count by the
unconditional fair marginal. We obtain independent normal increments
of variance \((t-s)/4\) on the \(\sqrt L\) scale. For several
evaluations per arm, the full **vectors of evaluations across arms**
are independent in the limit across separated intervals of small
total duration by (5). There is no assertion of independence of
evaluations within a given arm on the same interval.

## 4. Conditional grade law through the contraction horizon

Write
\[
                 Z_i(t)=\frac{Q_{\lfloor tL\rfloor}(x_i)-
                               \lfloor tL\rfloor/2}{\sqrt L},
                    \qquad t_0=(1-\kappa)/\nu .
\]
Linear interpolation is understood between grid times. For the cells
of §1 we claim that the conditional law of \((Z_i(t_0))_{i=1}^d\)
tends in mean bounded-Lipschitz distance to \(N(0,t_0 I_d/4)\).
We detail the passage from §3 because mere independence of some
short time intervals would be insufficient.

**Marginal domination.** Each \(x_i\) puts probability \(O(1/N)\)
on every integer in an interval of size \(O(N)\), by the derivative
condition (2), including arbitrary bounded errors. Uniform integer
estimates with failure probability \(o(1)\) therefore transfer to all
arms simultaneously. In particular we can use the following inputs.

1. The interpolated paths are tight unconditionally through any
   fixed \(t<1/\nu\), with value zero initially, by the one-arm
   case of JOINT. Also, except for a probability tending to zero,
   the actual states throughout that time differ from the linear
   parts \(3^{Q_j}2^{-j}x_i\) by at most \(L^C\) for some fixed C.
2. On every fixed short interval \([s,t]\) with \(s>0\) we have
   the order and carry comparisons FLOW (6)–(7) with probability
   tending to one. These are simultaneous over all grades within
   \(K\sqrt L\) of \(n_s/2\) and integer offsets of magnitude at most
   \(L^{C'}\) from \(\lfloor3^g2^{-n_s}x_i\rfloor\), for any fixed
   \(K,C'\). The ending carry is bounded by a new fixed polynomial,
   and an initial separation \(\epsilon\sqrt L\) in grades allows an
   inversion by at most \(L^{1/3}+1\) at the end. We take \(\lambda\)
   no larger than the short duration allowed there. A uniform interval
   containing these inputs has length comparable with N. The estimates
   apply with the same normalization by taking a finite cover by
   intervals of N consecutive positive integers.

For §3 with general bounded errors in (1), the only change in the
rounding argument is the constant in \(O(N^{-\nu s+o(1)})\), so
no rounding selection can affect that conclusion.

**Maps strictly after time zero.** Fix \(0<s<t_*<t_0\). At a short
interval \([p,q]\subset[s,t_*]\) and rational input z take the map
\[
 \mathcal F_{i;p,q}(z)=
 \frac{g+Q_{n_q-n_p}(\lfloor3^g2^{-n_p}x_i\rfloor)-n_q/2}{\sqrt L},
         \qquad g=\lfloor n_p/2+z\sqrt L\rfloor .
\]
Use a countable dense set of dates containing s, \(t_*\), all
partition cuts needed below and their rational subdivisions.
In any sequence of N one can pass to a subsequence along which
all the mean errors for (5), and all the conditional failure
probabilities in item 2 above, tend to zero almost surely over
the sampled cells. Indeed there are only countably many fixed
tests needed, using rational bounds and rational inputs, and each
error tends to zero in mean. Couple the random cell choices along
this subsequence, for example independently, and diagonalize with
summable errors. This use of conditional estimates does not require
a bound on every exceptional cell.

Fix one such sequence of good cells. Further subsequential limits
of the conditional arrays exist by the normal marginals of §3.
The order comparison and the mean identity give nondecreasing
right-limit versions of the maps, continuous almost surely at every
**deterministic** input, by the rational-bracket argument of FLOW §4.
Use the same argument for their inward deletions and composition.
For precision, for a fixed evaluation the marginal binary tape of
that short piece tends in total variation to a fair tape by (5)–(7).
Hence cutting off a small fraction at each end gives small centered
increment in probability on the deleted pieces. At the new start the
true arm differs by a polynomial offset from its projected location.
The order comparison traps its output between those at nearby
deterministic grades, up to vanishing normalized error. The limiting
expected bracket width equals the initial width, by the marginal
means. This proves continuity under inward deletion as in FLOW (9),
so the independence of §3 also holds for touching intervals of
total duration at most \(\lambda\). At a subdivision cut the actual
grade from one piece is similarly trapped by rational brackets on
the next. Independence of the next map from this incoming grade
within a short interval ensures continuity there almost surely.
This gives the composition identity for any fixed subdivision.

For disjoint short pieces without the total duration restriction use
FLOW §1 with the vector implementation in JOINT §3. Explicitly,
subdivide each of a fixed number of pieces into m equal parts.
Replacing one vector of submaps by an independent copy costs
\(O(m^{-1/2})\) in mean absolute change for any fixed evaluation
of the whole piece. This uses the normal marginal immediately
after the replaced map and preservation of mean absolute distances
by all later independent monotone maps of that piece. A bounded
Lipschitz test of finitely many evaluations therefore has squared
resampling cost \(O(m^{-1/2})\) per part. Its product-space expansion
on that piece has total degree-weighted squared norm \(O(\sqrt m)\).
Keeping degrees up to \(m^{3/4}\) gives vanishing \(L^2\) error.
Products of retained tests on different pieces, and the squares
of such products, use in each expanded term submaps of total duration
\(O(m^{-1/4})\). Their expectations are thus the same as under full
independence. Cauchy–Schwarz and telescoping remove the truncation.
Consequently the limiting vectors on different pieces are independent.

Compose from fixed grades z at s to \(t_*\) along a fixed short
partition. By (7) and §3, the vector of terminal grades has law
\(N(z,(t_*-s)I_d/4)\) in the limit. At every cut the coordinate
means preserve order intervals, and adding fixed polynomial offsets
to the incoming states is harmless between any separated rational
brackets by item 2. This is precisely the comparison needed to
follow actual trajectories. The limiting laws just used do not
depend on the extracted good cells, so convergence of these tests
holds in mean over cells by the subsequence criterion.

**Putting back time zero.** We do not need any simultaneous
equidistribution of the grids at zero. Let \(\epsilon>0\) be fixed
and small. Take the initial grades of the two bracketing compositions
at s to be \(-\epsilon,+\epsilon\) in every coordinate. By item 1
the actual normalized grades at s lie between
\(-\epsilon/2,+\epsilon/2\) except for an unconditional probability
tending to zero as \(s\downarrow0\) after N grows. With high
probability their states have polynomial offset there.

For clarity, propagation of the brackets across more than one cut
can use the following device. At each cut restart the lower and
upper bounding evaluations at the corresponding output grades rounded
**outwards** on a mesh of width \(\Delta\), and then shift them one
more mesh step outwards. Use a fixed finite box first, with exits
discarded. The rounding ensures the macroscopic separation required
by item 2 even if both bounds had just met. The entering grades of the
bounding processes now belong to finite lists, and their previous
outputs have continuous limiting marginals conditional on the past,
so no bin boundary affects the limit. Under independent limiting
maps the expected width increases by at most \(4\Delta\) per cut per
coordinate. The exit probability tends to zero with the box enlarged,
by finite Gaussian increments and the bounded shifts. The terminal
law of the lower process differs in bounded-Lipschitz distance from the
one without outward shifts by \(O(d\,m'\Delta)\) for \(m'\) pieces,
using the same normal increments in distribution. Send the box size
to infinity and then \(\Delta\) to zero. This proves the bracketing
bound for arbitrary fixed \(m'\), with the cost from the initial width
at most \(2d\epsilon\) in mean. A failure probability paid in this
argument is averaged over cells, exactly as needed for the conditional
distance. Taking s to zero then \(\epsilon\) to zero proves the
conditional normal law at \(t_*\).

Finally let \(t_*\uparrow t_0\). The expected conditional cost of
moving a bounded Lipschitz test to \(t_0\) is bounded by the
unconditional mean of the truncated path oscillation there, which
vanishes in this limit by item 1. This proves the claim at \(t_0\).
In particular the same assertion holds for a fixed finite grid of
continuity bins, by approximation under the limiting normal law.

## 5. Landing and reading the actual marks

Here we specify how (3) follows using PR230's landing argument. Put
\[
  n=\lfloor\kappa L/\log2\rfloor,\quad
  q_*=\frac{L-n\log2}{2\nu},\quad
  \tau_i=\inf\{j:3^{Q_j(x_i)}2^{-j}y_i(v)<2^n\},\qquad q_i=Q_{\tau_i}(x_i).
\]
Marginal tightness gives \(\tau_i/L\to t_0\) in probability and
makes nonarrival negligible by any fixed slightly later precritical
time. The last linear step is a halving. Thus
\[
 \begin{split}
 t_i(q,v)&=\lfloor\log_2 y_i(v)+\gamma q-n\rfloor+1,\\
 Y_i(q,v)&=2^{n-1+\{\log_2 y_i(v)+\gamma q\}},\\
 \tau_i&=t_i(q_i,v),\qquad
 (q_i-q_*)/\sqrt L=(\log2/\nu) Z_i(t_0)+o_{\Pr}(1).
 \end{split}
\]
The last identity follows by substitution and path tightness.
All states before and at this crossing are above the fixed mark
cutoff with probability tending to one, by positivity of the affine
carry and the bounded initial rounding. At the landing the actual
integer is within \(L^C\) of \(Y_i(q_i,v)\) with high probability
after enlarging C, by §4. The conditional normal limit therefore
applies to the selected grades with variance
\(\sigma_\kappa^2=(\log2/\nu)^2t_0/4\) on the normalized scale.

Use cells of length \(\lfloor N2^{-n}\exp(-\sqrt L)\rfloor\)
and grade bins of fixed width at most \(\eta\) in a bounded
window of normalized grades. Within a bin of consecutive q let
\(q_0\) be its least grade, \(t_{\max}\) the greatest \(t_i\)
over the bin and cell, and \(G_0=\lceil\eta\sqrt L\rceil+2\).
Following INDEPENDENCE §2, at the sampled v put
\(z=\lfloor3^{q_0}2^{-t_{\max}}y_i(v)\rfloor\).
Every integer within \(2L^C\) of any \(Y_i\) for this bin and cell
is of the form
\[
             2^a3^b z+c,\quad 0\le a\le2G_0+2,\quad
             0\le b\le G_0,\quad |c|\le\exp(O(G_0+\log L)).
\]
Indeed the variation after rescaling across the cell before multiplication
by \(2^a3^b\) is \(O(2^n\exp(-\sqrt L)2^{-n})=o(1)\)
by the upper derivative bound. There are only boundedly many possible
values of \(t_{\max}\) on the whole population, since the maximum q
is fixed per bin and \(y_i\asymp N\). For each candidate time the
distribution of z is dominated by a constant times a uniform interval
law on scale \(J=3^{q_0}2^{-t_{\max}}N=2^{n-O(G_0+1)}\) by the lower
derivative bound. This works for decreasing functions as well.

Taking a genuine a steps from each candidate gives a common input z
with slopes \(3^{b+Q_a(c)}\) and offsets \(T^a c\).
The mixed-family joining bound quoted above applies through
\(\lfloor n/3\rfloor\) more steps, since the grade range and log
total residual weight at center zero are \(O(G_0+\log L)\).
The unfinished binary period costs \(O(2^{n/3}/J)\), and halving
alone keeps every state above the mark cutoff. Therefore the
probability the mark varies on this cell and bin is
\(O(\eta/\sqrt\kappa)+o(1)\), uniformly on that fixed grid.

Assign a mark per bin and cell using one representative. By the
conditional normal limit the cost for bad cells in each bin is
multiplied by that bin's Gaussian probability, up to \(o(1)\).
Summing first on a fixed finite grid therefore costs
\(O(\eta/\sqrt\kappa)+o(1)\) per arm, plus the Gaussian tails.
Replace the grades by independent discretized Gaussians using that
same conditional limit, and then remove the binning as in
INDEPENDENCE §3. Taking N to infinity, \(\eta\) to zero and the
window to infinity gives, for each fixed \(\kappa\),
\[
 \mathbb E_v\prod_i f_i(x_i(v))
  =\mathbb E_v\prod_i\left[\sum_q p_L(q)
             F_{i,n-1}(\{\log_2 y_i(v)+\gamma q\})\right]+o(1),
\]
where \(F_{i,m}(u)=f_i(\lfloor2^{m+u}\rfloor)\) on \([0,1)\)
and \(p_L\) is the law of \(\lfloor q_*+\sigma_\kappa\sqrt L Z\rfloor\)
for standard normal Z.

The circle \(L^2\) distance of each bracketed profile from its mean
\(p_i\) tends to zero in the iterated limit N to infinity, then
\(\kappa\downarrow0\), by the Gaussian consequence of SPECTRUM.
Indeed the grade width divided by \(\sqrt{n-1}\) grows like
\(\kappa^{-1/2}\). The phase \(\{\log_2 y_i(v)\}\) on the continuous
interval has bounded density uniformly by (2). For discrete v its
discrepancy from this continuous law on intervals is \(O(1/N)\) by
monotonicity and a bounded number of wraps. The squared profile
error has variation \(O(2^n)\), by the same bound for every rotated
step function. Hence passing to the discrete phase costs \(o(1)\).
Telescoping the product proves (3).

The conclusion concerns population averages. Neither the common-grid
estimate nor the conditional limit controls a specified exceptional
integer.

## 6. An extension for widely separated smooth slopes

In (2) we can also allow some ratios between rows to belong to G,
if whenever \(c_i=2^u3^v c_j\) along a subsequence,
\[
                  |v|/\sqrt L\longrightarrow\infty .
\]
Indeed the derivative condition implies \(2^u3^v\asymp1\), whence
\(u+\gamma v=O(1)\). At a prospective date in §3 the numbers of
peeled bits have difference \(u_i-u_j=u\). The new power of three
relating the rows has exponent
\[
       v+e_i-e_j+Q_{u_i}-Q_{u_j}
             =(1-\gamma/2)v+O(\sqrt L)+o_{\Pr}(\sqrt L).
\]
Here each peeled count refers to its own arm. Its magnitude after
centering is \(o_{\Pr}(\sqrt L)\) by the ideal fair marginals.
Thus the absolute exponent divided by \(\sqrt L\) tends to infinity
in probability. In applying the conditional version of (1) use
[PAIR_KERNEL §4](PAIR_KERNEL.md#4-genuine-equality-far-away),
discarding phase choices where the absolute exponent divided by
\(\sqrt L\) lies below a sufficiently slowly growing bound. All other
parts of the argument stay unchanged.
