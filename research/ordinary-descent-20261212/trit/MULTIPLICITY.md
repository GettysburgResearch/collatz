# Many inverse paths from every prescribed source

**Proposed written theorem.** Put
\[
   a_*=\theta_*^{-1},\qquad
   f(a)=a\log a-(a-1)\log(a-1)-\log3,\quad a\ge1 ,
\]
with \(0\log 0=0\). Use natural logarithms. For any ternary
unit y let \(N_n(y,a)\) count the legal n-gap words of cost
at most \(an\), including the requirement that the final
result is a unit. Then for \(a>a_*\),
\[
   \boxed{\displaystyle
       \lim_{n\to\infty}\frac1n\log\min_y N_n(y,a)= f(a).}         \tag{1}
\]
Haar-almost every y has the same limit, simultaneously for
all these a. The lower bound is uniform over the starting unit,
even one chosen separately at each length. This counts words
in the actual inverse tree. Nothing in (1) is an assumption
of independence between competing branches.

In fact for every \(a>a_*,\ \epsilon>0\) and all sufficiently
large n, **every** unit admits at least
\(\exp(n(f(a)-\epsilon))\) distinct legal n-gap words of cost
exactly \(\lfloor an\rfloor\). The proof uses
[INVERSE](INVERSE.md) and
[UNIVERSAL](../kepler/UNIVERSAL.md) with arbitrary finite
lists of choices. See also [the upper bound for the largest
tree](MAXIMUM.md).

## 1. The Haar cost of a small list

Fix \(a>a_*\) and \(0<\epsilon<f(a)\).
We show \(N_n(y,a)\ge\exp(n(f(a)-\epsilon))\) eventually
for Haar-almost every unit. We first do this with a little
slack in both constants on a set of positive measure.

In INVERSE choose a rational \(p=r/\ell\) with
\(a_*<1/p<a\) sufficiently close to a in reciprocal, and
take r large in this ratio. The proof applies for all
\(0<p<\theta_*\): the needed strict inequality
\(H_2(p)>p\log_2 3\) follows from monotonicity of
\(H_2(p)/p\). Write \(L=\binom{\ell-7}{r-2}\) for the
number of raw words at each block. Choose the parameters so
\[
             \log L/r-\log3>f(a)-\epsilon/4.
\]
Here and below the letters chosen in INVERSE are counted
before the two corrections.

For the random unit Y constructed there, each specified
corrected gap prefix of length \(n=mr\) has probability at
most \(L^{-m}\). In fact its ones, read in order, determine
the m durations and the inner modifications: relative to the
block start the r-th one lies at one of the three positions
\(l,l-2,l-4\). These triples are disjoint across the two
actions. Thus the entire middle selection at each block is
recovered. The first position of the original block was
fixed. The probability of any particular sequence of m
actions and raw selections is at most \(L^{-m}\), by the
fresh uniform draws even under feedback. This reasoning
does not condition on the later choice of the modification of
the last word.

Choose \(1/p<b<a\). The realized prefix has cost at most
\(bn\) eventually almost surely. For each such n, consider
the roots with
\[
                      N_n(Y,b)< e^{n(f(a)-\epsilon/2)} .
\]
Legality, including the last unit test, depends only on the
root modulo \(3^{n+1}\). Across all roots in this test at
most \(3^{n+1}e^{n(f(a)-\epsilon/2)}\) words can occur
within budget. Hence the probability of this event **and**
a realized prefix within budget is at most
\(3e^{-\epsilon n/4}\). Summing and using Borel–Cantelli
gives the desired eventual lower bound at multiples of r,
almost surely in the construction. Append at most \(r-1\)
gaps of size at most six, keeping a unit at each date, for
the intervening lengths. We may increase b slightly while
keeping \(b<a\), and increase the exponent loss to
\(3\epsilon/4\).

Since Y has an absolutely continuous law, a positive Haar
measure set of units satisfies these eventual inequalities.
Their union under successive divisions by 2 has full unit
Haar measure by ergodicity. To transport a list through j
such divisions, increase the first gap of each word by j.
The targets and following gaps are unchanged. For each fixed
source in this union the added cost is fixed, so the desired
eventual inequality with budget \(an\) follows.

Conversely the mean of \(N_n(y,a)\) over Haar units is at
most \((3/2)3^{-n}\binom{\lfloor an\rfloor}{n}\), since each
word fixes the root modulo \(3^n\). Stirling, Markov and
Borel–Cantelli give the matching typical upper bound.
Intersect at a countable dense set of budgets and use
monotonicity and continuity of f.

## 2. A large list at every starting unit

We prove the stronger exact-clock assertion. We may take
\(\epsilon>0\) small. Choose \(a_*<b<b'<a\) so close to a
that \(f(b)> f(a)-\epsilon/4\). Take r large, with
\(Q=3^r,\ l=\lceil b'r\rceil\). Choose a fixed \(A>\max(6,a+1)\)
and \(l'=\lceil Ar\rceil\). These are the two durations
in the sparse-list theorem UNIVERSAL §3.

A unit is good if at depth \(r-2\) it has at least
\(\exp((r-2)(f(b)-\epsilon/4))\) paths of cost at most
\(b(r-2)\) and terminal unit. The test needs at most r trits,
and its Haar probability tends to one by §1. For every such
path complete the last two gaps of the base word to length l
by the procedure of UNIVERSAL §4, possible since
\(b(r-2)\le l-12\) for large r. This keeps the base words
distinct and the decision depends only on the first r trits.
For every unit, good or otherwise, there is also the slow
base word of length \(l'\) by the same section.

At any unrestricted auxiliary state Z take the two
\(e\in\{0,1,5\}\) with \(Z-e\) a unit. When both are
good, choose uniformly from the two e values and then
uniformly from the corresponding completed normal lists.
Otherwise use a uniform choice between the two slow
options. Thus at least two labels have positive probability
at each state. The bad proportion over all Z is \(o(1)\)
by translation invariance of ternary Haar probability.
With the averages \(\bar l,\bar h\) of UNIVERSAL (8)
we can fix r so large that
\[
               \bar l/r<a,\qquad
               \bar h/r> f(a)-3\epsilon/4.                      \tag{2}
\]

From any starting unit take the preliminary block of
UNIVERSAL and then m blocks of this fixed rule.
The uniform convergence in probability in UNIVERSAL §5
applied to both averages shows that, for some fixed
\(\delta>0\) and all sufficiently large m, a set of label
strings of total probability at least \(1/2\) has the
following properties with \(k=(m+1)r\).

* The k-th odd arrival has cost at most \((a-\delta)k\).
* Each label string has probability at most
  \(\exp(-k(f(a)-7\epsilon/8))\).

The first arrival block has fixed bounded cost.
The terminal modification can be fixed arbitrarily among
the allowed choices giving a unit, shortening the arrival
clock by at most four. By the parsing argument in UNIVERSAL,
these prefixes give distinct k-gap words. Hence there are
at least \(\tfrac12\exp(k(f(a)-7\epsilon/8))\) of them.

Given a large n take the largest such k at most \(n-2\).
There are between two and \(r+1\) gaps left. Use ordinary
unit-preserving choices of size at most six except at the
last two gaps. The remaining cost H needed for total
\(\lfloor an\rfloor\) tends uniformly to infinity.
For completeness we check that the last two gaps can also
end at a unit. At the current unit v choose
\(g\in\{1,\ldots,6\}\) giving an integral
\(v'=(2^g v-1)/3\) with \(v'\equiv(-1)^{H-g}\bmod3\)
as in UNIVERSAL. The last division with gap \(H-g\) is
then integral. Replacing g by \(g+6\) and the last gap by
\(H-g-6\) keeps both integral. The difference between the
two final results is
\[
              (2^{H-g}-2^{H-g-6})/9=7\cdot 2^{H-g-6},
\]
a unit, so at least one result is a unit. Both gap pairs
are positive for large H. Each prefix gives a distinct
extension. This proves the exact-budget claim, and the
mean upper bound proves (1).
