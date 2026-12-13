# No concentration modulo any growing real scale

**PROPOSED written proof.** Fix \(d\ge1,\ C\ge1,\ a>0\). Use odd
positive integers
\[
  2^{a_{i,t}}x_{i,t+1}=3x_{i,t}+1,\qquad a_{i,t}\ge1,\qquad
  \frac1N\sum_{0\le t<N}1/x_{i,t}\le1/S,\qquad N\ge S^a
                    \quad(1\le i\le d).
\]
For each i take \(z_{i,t}\) to be the original state \(x_{i,t}\)
or the folded state \(S\,2^{\{\log_2(x_{i,t}/S)\}}\in[S,2S)\).
Fix that choice for all t. Put \(U_t=\sum_i c_i z_{i,t}\) with
real \(|c_i|\le C\). Write \(\|y\|\) for distance to integers.

As \(S\to\infty,\ M\to\infty,\ \epsilon\to0^+\), for arbitrary
real \(\theta\) and positive real M,
\[
 \boxed{\quad
 \frac1N\#\{t<N:\ \max_i z_{i,t}\le CS,\quad |U_t|\ge M/2,\quad
                      \|U_t/M-\theta\|\le\epsilon\}=o(1).\quad}   \tag{1}
\]
The limit is uniform, with no comparison required between the rates
of growth of M and S. When all coordinates are folded one can use
\(C\ge2\), so there is no upper bound on the original states anywhere.
The size requirement on U removes the obvious problem of a form
that is identically zero.

This is a qualitative extension of the quantitative estimate in
[SPARSE_COMPARISONS](SPARSE_COMPARISONS.md) to arbitrarily slowly
growing scales. It gives an alternative proof of
[ALL_PAIRS](ALL_PAIRS.md), stronger in allowing unrestricted
excursions between tested dates, **without the external Gaussian
lattice result**. For folded positions compare
[PR 242, INDIVIDUAL](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/visits/INDIVIDUAL.md),
which gives equidistribution when \(\log M/\log\log S\to\infty\)
and \(M\le S^{1-\delta}\) for fixed \(\delta>0\). Ruling out
concentration allows nonuniform limiting distributions.

[ARC_ENTROPY](ARC_ENTROPY.md) gives a stronger estimate for unions
of many shrinking arcs. It implies linear entropy on arbitrary
growing blocks of digits.

## Some applications

* **Every pair, including arbitrary lags.** For any \(\delta>0\)
  there is a fixed \(k=k(a,C,\delta)\) such that for sufficiently
  large S, two paths with the stated harmonic bounds have at most
  \(\delta N\) dates when both states are at most CS, they are
  unequal, and their low k bits agree. Indeed take their difference,
  \(M=2^k,\theta=0\) and use (1) on nonzero multiples if the assertion
  fails for arbitrarily large k and S. The same conclusion holds
  for agreement of the next k native valuations where available.
  The two affine equations then imply divisibility of the initial
  difference by \(2^{\sum a_{i,t}}\), in particular by \(2^k\).
  On a cycle the words can be read cyclically.
* Thus if distinct simultaneous visits below CS have frequency at
  least \(\rho>0\), the total number of different valuations among
  N departures is \(\gg_{a,C,\rho}N\). Use \(\delta=\rho/2\) and
  charge each remaining such start to one of its next k departures,
  losing at most k starts at the end. In particular this recovers
  positive distance for **every** nonzero shift in a primitive
  bounded-spread cycle. For \(S\) the harmonic mean of any cycle
  the polynomial period requirement follows from finite type as
  in [ALL_PAIRS](ALL_PAIRS.md).
* The sparse decoding theorem in Section 4 of
  [SPARSE_COMPARISONS](SPARSE_COMPARISONS.md) now works with
  **a fixed number of low digits** per probe, independent of S.
  Under its hypotheses of P pairwise nonmerging paths in \([S,CS]\)
  on twice the polynomial horizon, use the preceding low-bit
  conclusion on the second half with the fixed \(\delta\) required
  there. The table and list argument is unchanged. Thus one can
  still use \((1+\epsilon')\log_2 P+O_{a,C,\epsilon'}(1)\) answer
  bits for any fixed \(\epsilon'>0\), with the same error and
  adaptivity conventions.
* In a single folded trajectory the fractional parts modulo **any**
  real \(M\to\infty,\ M\le S\), after division by M, have only
  atomless subsequential limits. A positive atom would give a
  subsequence of shrinking arcs with a fixed positive mass.
  This applies in particular to \(M=2^k\) for any diverging bit
  position \(k\le\log_2 S\).

## 1. The scalar problem

Let \(\gamma=\log_2 3\), take \(\phi\in[0,1)\), and put
\[
     B_t=\lfloor\phi+t\gamma\rfloor,\qquad b_t=B_{t+1}-B_t.
\]
Consider an arbitrary real path \(F_t\), \(0\le t\le L\), with
\[
       2^{b_t}F_{t+1}=3F_t+e_t,\qquad
                  \sum_{t<L}|e_t|\le K L                         \tag{2}
\]
for fixed K. Neither integrality nor a sign condition is imposed.
For any \(s\le t\) write \(P_{s,t}=2^{B_t-B_s}\). Then
\[
  \tfrac12 3^{t-s}\le P_{s,t}\le2\cdot3^{t-s},\qquad
 \left|F_t-\frac{3^{t-s}}{P_{s,t}}F_s\right|
                        \le2\sum_{s\le j<t}|e_j|.                 \tag{3}
\]

We first prove the following statement for fixed \(D>0\).
Suppose \(L\to\infty\) and there are \(o(L)\) disjoint intervals of
departures on which all \(e_t=0\). Then the number of dates in
those intervals at which
\[
                     F_t\in\mathbb Z,\qquad 0<|F_t|\le L^D        \tag{4}
\]
is \(o(L)\). Endpoints may be included, since they cost \(o(L)\).

The proof uses a large sumset forced by scalar rotation, then counts
how many sums are possible. Across a gap between exact runs the
forcing may be completely arbitrary. Its cumulative effect **times
the calendar denominator** is an integer if the endpoints are
integers. This is the only information we use about a gap.

### 1.1. A block at the actual height

Call the specified dates in the zero intervals marks. If there are
at least \(\delta L\) marks for some fixed \(\delta>0\), discard
those failing
\[
               \sum_{t=s}^{s+h-1}|e_t|\le K' h
                          \quad(1\le h\le L-s)
\]
at their starting date s. At most \(KL/K'\) dates fail by greedily
removing a violating prefix at the first failing date and continuing
to its right. Fix \(K'>4K/\delta\).

For each fixed A, marks with \(|F_t|\le A\) are \(o(L)\). Indeed
two marks in one exact interval at distance h require \(2^h\) to
divide the first nonzero integer by the exact equation. Hence
there are at most \(1+\lfloor\log_2 A\rfloor\) such small marks
in each interval when \(A\ge1\). Discard small marks with a cutoff
tending to infinity slowly enough that at least \(\delta L/2\)
marks remain.

Fix
\[
                   0<\eta<\min(1/10,1/(2D),\delta/1000).
\]
Starting at the first remaining mark s, take an interval of length
\(H=\lfloor U^\eta\rfloor,\ U=|F_s|\), and continue greedily at
the next remaining mark beyond the interval. Each H tends uniformly
to infinity and is at most \(\sqrt L\), so a final incomplete
interval is negligible. The selected intervals are disjoint. Some
full interval has at least \(\delta H/4\) remaining marks and
meets \(o(H)\) boundaries of the exact intervals. Indeed the
intervals with this many marks have total length \(\gg_\delta L\),
and there are only \(o(L)\) boundaries. On the chosen interval I
all \(|F_t|\asymp U\) by (3), since the total forcing is at most
\(K'H=o(U)\).

### 1.2. Many sums in a short interval

For any set \(E\subseteq I\) with \(|E|\ge H U^{-o(1)}\), some
fixed m depending on the fixed parameters satisfies
\[
       \#\{F_{s_1}+\cdots+F_{s_m}:s_i\in E\}\ \ge\ U^{1-\eta}.     \tag{5}
\]
For clarity we spell out the analytic input and the use of moments.
We use only the **power range** (7) in Section 1 of
[SPARSE_COMPARISONS](SPARSE_COMPARISONS.md), whose Diophantine input
is the elementary finite type bound in
[LOG](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md).
Take its local length exponent \(\tau=\eta\), first size \(X=U\),
and error parameter 1. Its hypotheses (4) hold by (3) and the
total forcing on I. In the sum over shifts of length h each error
is counted at most h times. Use its lower-power exponent less than
\(\eta/16\) and final-range parameter less than \(\eta/32\), both
sufficiently small as required there. This gives some \(\sigma>0\)
with
\[
  \left|H^{-1}\sum_{t\in I}\exp(2\pi\mathrm i k F_t/U)\right|
             \ll U^{-\sigma}
                    \quad(U^{\eta/8}\le |k|\le U^{1-\eta/8}).
\]
Indeed \(U/|k|\) lies inside the indicated power range.

For two independent m-tuples uniform in I, majorize equality of the
sums by \(Q^{-2}|\sum_{j<Q}\exp(2\pi\mathrm i j z)|^2\), where
\(Q=\lfloor U^{1-\eta/8}\rfloor\), \(j\) starts at zero, and z
is the difference divided by U. The constant and low frequencies
contribute \(O(U^{-1+\eta/4})\) in expectation and the rest
\(O(U^{-2m\sigma})\). Choose \(2m\sigma>1\). Restriction to E
costs at most \((H/|E|)^{2m}=U^{o(1)}\) by positivity, so (5)
follows from Cauchy–Schwarz. Repetitions in the sums are allowed.

### 1.3. Integer endpoints and a count across the gaps

Put \(n=\lfloor(\log_3 U)/2\rfloor\). A positive fraction of
length-n windows in I have at least \(\delta n/8\) remaining
marks. This follows by counting the marks with multiplicity n
apart from the \(O(n)\) dates at the ends of I. We can further
require \(o(n)\) exact-interval boundaries and total absolute
forcing \(O_{\delta,K'}(n)\) on the window. For the former, the
average is \(o(n)\) and we use a slowly vanishing cutoff. For the
latter the average is \(O_{K'}(n)\), so choose a sufficiently
large fixed multiple.

In each of these windows, within every intersected exact interval
keep the stretch from its first to last remaining mark inside the
window, dropping singletons. The kept stretches have integer endpoints.
They cover at least \(\delta n/16\) **departures**, since each
intersection costs at most one mark in passing from the count of marks
to the length. Restart at the first kept endpoint and end at the last.
There are \(o(n)\) stretches and gaps between them. Write
\[
                 0=t_0<t_1<\cdots<t_r=T\le n
\]
for the relative endpoints, merging any touching exact stretches.
Set \(l_i=t_{i+1}-t_i,\ P_i=2^{B_{s+t_{i+1}}-B_{s+t_i}}\), where
s is the new start. For every gap record also the integer
\[
             q_i=1+\left\lceil\sum_{s+t_i\le j<s+t_{i+1}}
                                                |e_j|\right\rceil .
\]
The q's sum to \(O(n)\).

There are only \(U^{o(1)}\) possibilities for the endpoint pattern,
the choice of stretches and gaps, the list of q's and the calendar.
The pattern follows by choosing \(o(n)\) positions among \(n+1\),
the q's by compositions with \(o(n)\) parts and sum \(O(n)\),
and the length-n calendar has at most \(n+1\) versions by its
starting phase. A restart can identify at most n original windows.
Hence some common data have a set of restarted dates E as in (5).

For each m-tuple in E let \(Z_i=\sum_{j=1}^m F_{s_j+t_i}\).
All these numbers are integers. The integers
\[
                    D_i=P_i Z_{i+1}-3^{l_i} Z_i
\]
are zero across stretches. Across gaps \(|D_i|\le 2m P_i q_i\)
by (3). Thus the joint list has at most
\[
 \prod_{\text{gaps } i}(1+4mP_i q_i)
       \ \le\ 3^{\sum_{\text{gaps }i} l_i}\, U^{o(1)}
\]
possible values. Here \(\prod q_i=U^{o(1)}\) by the sum bound
and \(r=o(n)\), using the arithmetic-geometric mean inequality.

For any fixed list, \(Z_0\) is determined modulo
\(\prod_i P_i\ge 3^T/2\). Indeed subtract two solutions to get
homogeneous updates, telescope and use coprimality with three.
Also \(|Z_0|=O_m(U)\), and \(3^T\le3^n\le\sqrt U\). The number of
possible initial sums is therefore at most
\[
     O_m(U/3^T)\, 3^{\sum_{\text{gaps }i} l_i}\, U^{o(1)}
                    \le U^{1-\delta/32+o(1)}.
\]
This contradicts (5) and proves the assertion about (4).

## 2. Rounding on return dates

For any real sequence as in (2), and any fixed \(D>0\), we claim
\[
 \frac1L\#\{t<L:\ M/2\le |F_t|\le L^D,\quad
                \|F_t/M-\theta\|\le\epsilon\}=o(1)               \tag{6}
\]
as \(L,M\to\infty,\epsilon\to0^+\). Suppose instead a fixed
positive fraction are hits. Keep a positive fraction of hits
with the prefix bound of Section 1.1, choosing \(K'\) large.

Some two retained hits have a bounded positive separation h.
Pass to a subsequence with h and their calendar denominator P
fixed, and with \(\theta\) modulo one tending to a limit \(\theta_0\)
on the circle. By (3),
\[
                \|(P-3^h)\theta\|
                       \le (P+3^h)\epsilon+2P K'h/M .
\]
Hence \(\theta_0\) is rational modulo one, since \(P\ne3^h\).
Choose a fixed positive integer q with \(q\theta_0=0\bmod1\).
At every retained hit \(qF_t/M\) is within \(\epsilon'=o(1)\)
of an integer \(G_t\), by the same limiting choice of target.
The integer is nonzero for large L since \(|qF_t/M|\ge1/2\).
Extend \(G_t\) to every date by nearest-integer rounding of
\(qF_t/M\), choosing either side in a tie.

Take \(J\to\infty\) sufficiently slowly so that
\(3^J(\epsilon'+qK' J/M)=o(1)\). Any consecutive retained hits
s and \(s+h\) with \(h\le J\) satisfy
\[
                     P_{s,s+h}G_{s+h}=3^h G_s .                  \tag{7}
\]
The integer difference has absolute value at most
\((P_{s,s+h}+3^h)\epsilon'+2P_{s,s+h}qK'h/M=o(1)\) by (3).
For each such pair replace the intermediate values of G by the
exact homogeneous interpolation starting at \(G_s\). Equation
(7) gives the correct right endpoint. These intervals have
disjoint interiors. On the other departures the forcing of G
is unchanged and bounded by \(q|e_t|/M+4\) from rounding. Hence
the modified sequence still satisfies (2) with a fixed constant.

Join successive short gaps into maximal intervals, numbering
at most \(1+L/J=o(L)\), since breaks require longer gaps.
Apart from at most \(o(L)\) isolated hits and right endpoints,
these exact intervals contain all retained hits. Their retained
values are nonzero integers of size at most \(L^{D+1}\) for large L.
This contradicts Section 1 and proves (6).

## 3. From the harmonic bounds to a single real sequence

Suppose the set in (1) has size at least \(\rho N\) for fixed
\(\rho>0\) on a subsequence. For a sufficiently large fixed A
discard dates having any \(x_{i,t}<S/A\). This costs at most
\(dN/A\) by the harmonic bounds. Partition into blocks of length
\(L=\lfloor S^\pi\rfloor\) with \(0<\pi<\min(a,1)\), discarding
a negligible final remainder. There is a full block of positive
retained density with
\[
                  \sum_{t\ \mathrm{in\ block}}\sum_i1/x_{i,t}
                                                \ll_\rho d L/S.
\]
Indeed blocks violating this bound for a large fixed constant
cover at most \(\rho N/4\) dates. Restart at this block, indexing
from zero.

Put \(V_i=S\,2^{\{\log_2(x_{i,0}/S)\}}\) and use the lifted path
\[
     R_{i,t}=V_i 2^{\{t\gamma\}}
                   \prod_{j<t}(1+1/(3x_{i,j})).
\]
Then \(S\le R_{i,t}\le5S\) for large S. With the calendar of
Section 1 at \(\phi=0\),
\[
            2^{b_t}R_{i,t+1}=3R_{i,t}+R_{i,t}/x_{i,t}.
\]
Both \(x_{i,t}/R_{i,t}\) and the corresponding folded state divided
by \(R_{i,t}\) are integer powers of two, allowing negative powers.
At retained hits the vector \((z_{i,t}/R_{i,t})_i\) ranges over
a fixed finite set by the upper and lower bounds. Choose a common
vector \((r_i)_i\) on a positive fraction of the block.

On the entire block set \(F_t=\sum_i c_i r_i R_{i,t}\).
It meets (2) by the block reciprocal bound, and \(|F_t|\ll S\le
L^{O(1)}\). On the chosen hits \(F_t=U_t\). This contradicts
(6), proving (1).

**First gap.** There is no rate here uniform in M alone and no
proof of equidistribution at all growing scales. In the low-bit
application a bound on nonzero multiples leaves true mergers
unrestricted. Distinct states can have many different words
without returning to a fixed small height.

## Finite controls

Run `python3 -B check_no_atoms.py` and
`lean -DwarningAsError=true NoAtoms.lean` with Lean 4.36.0 and
Std. They check finite steps used in the counting and rounding
argument. The asymptotic proof is written.
