# The two ends of a path above a floor

**Proposed written lemma.** This gives the limiting input for
[PHASE](PHASE.md). The proof uses [BALLOT](../path/BALLOT.md)
and the clock and valuation results of Weaver and Wren in
[EXCHANGE](EXCHANGE.md).

Use the notation of [AVOIDANCE](AVOIDANCE.md). Here n is the
whole observation time \(k+s\), not a shortened time. Set
\(z_*=\alpha/(1-\alpha)\), \(S_i=Q_i-\alpha i\), so the gain is
\(3^{S_i}\). Fix \(0\le s\le c F(k)\), with c sufficiently small
and absolute. The law P is the independent Bernoulli law of
parameter \(\alpha\), with centered increments \(e-\alpha\).
The reverse walk has the opposite increments \(\alpha-e\) with
the **same** bit law. Write
\(\sigma^2=\alpha(1-\alpha)\), \(c_\sigma=(2\pi\sigma^2)^{-1/2}\).

## 1. Two independent infinite words

For either increment convention define a measure on infinite words
as follows. Sum over all finite words w that end at a new strict
minimum, including the empty word. Each term has mass \(P(w)\)
and starts with w. Continue independently by the walk staying
strictly positive, in the limiting sense of [BALLOT, (2)](../path/BALLOT.md)
for that convention. Thus a surviving continuation prefix of
positive height v has probability equal to its P probability
times the descending renewal function \(U(v)\). For the forward
convention U is \(U_-\) of BALLOT and for the reverse it is \(U_+\).
We use \(U(0+)=1\).

For clarity, the analogous probability for the reverse convention
also exists. Condition on strictly positive prefixes and the smallest
positive terminal value at a large time. The conditional probability
of a fixed prefix converges by (5)–(6) of BALLOT applied to the
reflected walk. The same reasoning works for the forward convention.
In particular each continuation law is a probability. Falling
prefixes have zero mass.

Denote the resulting sums by \(\mu_+\) for the forward convention
and \(\mu_-\) for the reverse convention. They are sigma finite.
Indeed the minimum is attained at the end of w, and the mass with
minimum greater than \(-u\), \(u>0\), is \(U(u)=O((1+u)^2)\)
by BALLOT (3) and summation over the endpoint lattice. For any
prefix v of height b with minimum greater than \(-u\), the mass
of that cylinder with total minimum greater than \(-u\) is
\[
                            P(v)U(u+b).                          \tag{1}
\]
Otherwise it is zero. To verify (1), let the excess of b above
the prefix minimum be a. The contribution when the global minimum
is inside v, including its endpoints, is \(P(v)U(a)\) for
\(a>0\), or \(P(v)\) for \(a=0\), by splitting at the unique
minimum. For later minima sum over negative records after v
whose depth relative to b is greater than a and less than \(u+b\).
There is no descending renewal atom at \(a>0\), since a is a
positive sum of walk increments and the opposite sum would
produce a zero-length displacement at positive elapsed time.
This proves (1), including the empty prefix.

The resulting measures are supported on paths of bounded lower
displacement with infinitely many ones. For the latter assertion
use (1) on a fixed bounded-minimum restriction and the polynomial
bound for U against the exponentially small probability of any
eventually constant specified tail. In the notation below the two
words are e read forward and f read from the endpoint backwards,
so their respective heights are \(S_i(e)\) and \(-S_i(f)\).

## 2. Source counting with extra trits

Fix a bounded real window of terminal heights and a fixed \(U>0\).
Take an integer r with \(d_n=r-\alpha n\) in this window. Write
\[
 {\cal W}_n=\{Q_n=r,\ \min_{0\le i\le n} S_i>-U\}.
\]
For either record of EXCHANGE (1), any event L determined by
that record on \({\cal W}_n\), any fixed residue class
\(x=b\bmod 3^a\), and any fixed bounded interval I of allowed
real ratios \(x/M>0\), we have
\[
 \begin{split}
 &\frac1{Q(n)}
 \#\{x:x/M\in I,\ x=b\bmod3^a,\ {\rm word}(x)\in{\cal W}_n\cap L\}\\
 &\hspace{7mm}
 =\frac{|I|}{3^a}z_*^{-d_n}(n+1)^{3/2}P({\cal W}_n\cap L)
                  + O(\exp(-c_1 F(n))).                         \tag{2}
 \end{split}
\]
The error constant may depend on the fixed data. The exponent and
the admissible window constant can be taken independent of them.
This is an unnormalized comparison, including events of small mass.

Here is the extension of the Fourier proof. One can increase a to a
larger fixed integer and sum over the finer classes, so assume
\(a>U+1\). For each word the compatible progression parameter
\(t=(x-b)/3^a\) has a unique residue modulo \(2^n\). Its normalized
residue is the fraction used for discrepancy. Swapping a pair
\(1101,1110\) at block j changes that residue by
\[
                \pm 2^{4j+2}3^{-(Q_{4j}+a+3)}\pmod{2^n}.
\]
Thus use the absolute count \(A_j=a+Q_{4j}\) throughout EXCHANGE
and start the killed height at \(\lambda a\). This is a change
of initial count, with **no** shift of binary time or conductor.
In the first interval begin the scan only at
\(J=\lfloor n^{1/120}\rfloor\), as in
[PRELUDE, §2](../riemann/PRELUDE.md), keeping all exchanges in
the record. Except with probability \(O_a(e^{-cJ})\), every
count in the scan is at most \(4j\) by a binomial upper tail.
Kill the weight at a violation. At a surviving entrance on
\({\cal W}_n\) the count and height are now also feasible for
an unshifted walk of length \(4j\), by placing the ones first.
Heights are positive on the required scan, and the same clock
estimate applies. In detail, the lift inequality used for WW (16)
holds because \(3^{A_j}\ge 2^{4j}\), \(0\le A_j\le a+4V<m\)
on the scan for large n, with m the conductor. The supermartingale
starts at \(1+\lambda a\), and the count outside complete episodes
increases by at most a. The pre-scan
term \((a+4J)\Phi'(B)=o(1)\) is absorbed in the potential
estimate. All arithmetic triangles and good tests thus use the
same integer count bounds as in EXCHANGE. The independent trial
argument is unchanged.

The exchanges preserve the entire lower barrier since the partial
gains of both exchange words are strictly positive in logarithmic
units, and preserve the terminal count. Work with masses under P
on \({\cal W}_n\) before normalization. The discarded mass of words
with too few good exchange blocks is at most \(O_a(e^{-c_2F(n)})\).
Thus the conditional Fourier argument gives interval discrepancy
in absolute P mass at most \(O_a(e^{-c_3 F(n)})\), jointly with L.
Every word carries P mass \(2^{-hn}z_*^{d_n}\). The allowable t's
form an interval of length \(M|I|/3^a\). Count complete periods
and the remaining circle interval. After converting to counts
and dividing by \(Q(n)\), the error grows by at most a constant
times \(2^s(n+1)^{3/2}\), absorbed by choosing the window constant
small. This proves (2) for half-open intervals. Endpoint
conventions cost \(O(1/Q(n))\).

The same reasoning applies to words of length \(n+j\) for
a fixed integer j, with the evident change of normalization.
In particular, for bounded terminal count deviation and a fixed
lower barrier, the total count on any fixed compact interval of
source ratios is \(O(Q(n+j))\) by (2) and BALLOT (3).
The main bound is uniform in each fixed finite list of shifts
as n tends to infinity.

## 3. Local product limit

Suppose \(d_n\to d\) and \(U+d>0\). Choose U so neither
\(-U\) nor \(-(U+d)\) is a possible height of the corresponding
walk including the time-zero height. This removes only countably
many choices. In the limit, the normalized count in (2) on fixed
cylinders of the two ends, the real coordinate \(t=x/M\) and any
fixed number of initial trits becomes
\[
 c_\sigma z_*^{-d}\,dt\,dm_3(z)\,
   1_{\inf S_i(e)>-U}\,d\mu_+(e)\,
   1_{\inf(-S_i(f))>-(U+d)}\,d\mu_-(f),                          \tag{3}
\]
where \(m_3\) denotes probability Haar measure on \(\mathbb Z_3\).
The trit coordinate z is that of x. The last word f starts with
the last departure bit. In particular **there is no free terminal
trit** in this product.

Indeed fixed prefixes of both words are outside the second exchange
interval for all large n. In (2) condition under P on those words.
If both end restrictions hold, the intervening centered kernel has
start \(u=U+S_i(e)\), endpoint \(v_n=U+d_n-S_j(f)\), at length
\(n-i-j\). The same calculation as [BALLOT, (6)](../path/BALLOT.md)
gives its normalized limit \(c_\sigma U_-(u)U_+(U+d-S_j(f))\).
To check this general version, the two short renewal contributions
in that proof would overlap at equality only if a sum of increments
of some bounded length equals the displacement at length \(n-i-j\).
This is impossible by irrationality for large n. The uniform
truncation argument there is unchanged for bounded heights.
The limiting heights are continuity points of the renewal sums by
the choice of U, since a coincidence would force a walk to hit one
of the excluded barrier levels after extending the prescribed word.
Now (1) gives (3). All finite-dimensional statements concern
bounded t intervals.

Finally, fixed terminal trits can be read from the suffix once it
contains sufficiently many ones. More explicitly put
\[
  z_{\rm end}(f)=\lim_{j\to\infty}
          F_{f_1}\circ\cdots\circ F_{f_j}(0),\quad
  F_e(z)=(3^e z+e)/2 \quad(z\in\mathbb Z_3).
\]
Each one supplies one trit of precision and other letters are
isometries. For a fixed precision a, cylinder convergence above
lets us discard the event that the last j letters have fewer
than a ones, at a cost tending to zero as j tends to infinity.
On the complement, \(T^n x\bmod 3^a\) agrees exactly with the
truncated expression. Thus (3) also permits tests using any fixed
number of trits of the actual terminal integer.
