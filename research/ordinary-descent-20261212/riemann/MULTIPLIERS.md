# An escaping trajectory would force many simultaneous exact returns

**Proposed written theorem.** This uses [RETURN_TRACE](RETURN_TRACE.md),
the reciprocal estimate of [RECORD_CONES §1](RECORD_CONES.md)
and the zero-length consequence of
[PR229, SHARP (1)](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md).
The term *simple* below requires all sites of the indicated
segment, including its two endpoints, to be distinct.

Use \(K=(4/3)^n\) and consider integers \(k\) in a compact
interval of ratios
\[
                       \delta K\le k\le (1-\delta)K              \tag{1}
\]
with \(0<\delta<1/2\). Let \(P_n(k)\) count **distinct odd**
\(v\ge3\) satisfying
\[
          T^{2n}(k v)=v,\qquad Q_{2n}(k v)=n,\quad
          \text{the segment from }k v\text{ to }v\text{ is simple}. \tag{2}
\]
Here T is the shortcut map and Q counts odd departures. One
may use the numerator equation of RETURN_TRACE (1), with
\(s=0\), the simplicity test, and no upper bound on v.
The number is finite since each balanced word determines
at most one v. We give a dichotomy for **unbounded** orbits,
allowing arbitrarily many nonstandard cycles in the bounded case.

* If all trajectories are bounded, then \(P_n(k)\ll_\delta 1\)
  for every n and k in (1).
* If some trajectory is unbounded, there are fixed
  \(\delta,c>0\) such that for all sufficiently large n,
  \[
        \frac dK\sum_{k\ \mathrm{in}\ (1),\ k\equiv u\ (d)}
                           P_n(k)\ge c,\qquad
        \frac dK\sum_{k\ \mathrm{in}\ (1),\ k\equiv u\ (d)}
                          P_n(k)^p\longrightarrow\infty
                     \qquad(p>1).                               \tag{3}
  \]
  This holds uniformly for every odd \(d\le K^\eta\), any
  u modulo d, with the absolute \(\eta\) of RETURN_TRACE.
  In both assertions of (3) one may count just
  \(v\le \exp(2\sqrt n)\), all drawn from **one simple
  forward orbit**.

Thus a fixed uniform multiplicity bound just on suitable windows
in the interior of (1) could rule out escape. The result does
not prove such a bound. Even two distinct returns with related
targets are possible: \(n=4,k=3\) gives the simple returns
\(15\mapsto 5\), \(33\mapsto11\), \(51\mapsto17\) through
eight shortcut steps with four odd departures. The targets
themselves are on one forward trajectory.

## 1. A common null set of ratios

On (2), the full correction product is
\(U_{2n}(kv)=k/K\). On a simple segment the sum of reciprocal
odd departures above a height H is \(O(H^{-\sigma})\) for
some absolute \(\sigma>0\), by the dyadic summation of the
packing estimate in RECORD_CONES. Hence (1) forces at least
one visit to a site a in a finite set depending only on
\(\delta\). When all trajectories are bounded the forward
orbits of these finitely many a have finite union, proving
the first assertion.

Moreover, qualifying k always satisfy a zero-measure
constraint, independently of whether escape occurs. For a
fixed a let \(C_a\) be the closure of products up to a first
visit to a, omitting starts with no visit. This is a compact
Lebesgue null set by SHARP applied to the singleton target
and reflection of the correction coordinate. For \(3\mid a\)
one can use \(C_a=\{1\}\), since each arriving path is pure
halving. The sequence \(U_j(a)\) is nonincreasing and
nonnegative. Thus
\[
       C_a\cdot\overline{\{U_j(a):j\ge0\}}
\]
is compact and is a countable union of null sets. By
multiplying products before and after visiting a, every
qualifying \(k/K\) is in the finite union of these compact
null sets. Uniformly for the progressions in (3),
\[
      \frac dK\#\{k\ \mathrm{in}\ (1):\ k\equiv u\ (d),
                             \ P_n(k)>0\}\longrightarrow 0.     \tag{4}
\]
Indeed the ratios are on a lattice of spacing \(d/K\to0\).
One can also use this argument for any smaller collection
of qualifying v.

## 2. A positive first moment from just one escaping orbit

Let a be a fixed escaping odd integer prime to three. Given
any escaping orbit such an a can be obtained by advancing
past an odd departure to the next odd site. Put
\(y_j=T^j a,\ h_j=Q_j(a),\ V_j=U_j(a)\), and take
\[
                     \sqrt n\le j\le2\sqrt n,\qquad y_j\text{ odd}.
\]
There are \(\gg\sqrt n\) choices. Indeed
\(h_j\ge (\log_3 2) j-O_a(1)\), by \(V_j\gg1\) and
\(3^{h_j}2^{-j}=V_j y_j/a\); use the elementary upper bound
\(h_j\le j\) at the left endpoint. All these \(y_j\) are
distinct, with \(3\le y_j\le\exp(2\sqrt n)\) for large n.

Set \(t=2n-j,\ q=n-h_j,\ R=2^t3^{-q}=K y_j V_j/a\).
By RETURN_TRACE (7), the number of positive x with
\(T^t x=a,\ Q_t(x)=q\) is \(\gg_a R/\sqrt n\).
All lie at most at aR. Apply the progression input in
RETURN_TRACE §3 on the interval up to aR with odd modulus
\(y_j d\) and residue \(y_j u\) to get at least
\[
              c_a\frac{R}{y_j d\sqrt n}
                      \gg_a\frac{K}{d\sqrt n}
\]
such x satisfying the residue. These x give \(k=x/y_j\)
and (2) at \(v=y_j\). The trajectory is simple since it
escapes. Its product \(k/K\) is bounded below by an absolute
constant and above by \(3a/(3a+1)<1\), since the marked
departure at a is present. This fixes a \(\delta>0\) working
for every j. Sum over these distinct targets to get the first
inequality in (3). Hölder and (4) then prove the second one.

For example, if this single orbit has
\(y_j\ge c_1\exp(c_2 j)\) for all sufficiently large j with
\(c_2>0\), the lower bound on the p-th moment in (3) can be
made \(\gg n^{(p-1)/4}\). For the restricted targets just
used, the relevant ratios belong to \(V_j C_a\), with
\(V_j\) within \(O_a(\exp(-c_2\sqrt n))\) of its limit.
The \(O(1/\sqrt{\log(1/r)})\) neighborhood bound in SHARP,
and lattice spacing much smaller than the neighborhood radius,
replace the right side of (4) by \(O_a(n^{-1/4})\).
