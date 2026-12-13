# A moving-target inequality and the spectrum of collisions at large times

**PROPOSED elementary theorem, with a Lean counting proof.** Use
\(T(2v)=v,\ T(2v+1)=3v+2\), \(Q_n(x)\) the number of odd departures
in n steps and \(S_n(x)=5Q_n(x)-3n\). This note uses the raw
shortcut clock. In particular it makes no assumption about the lengths
of edges of [the graph](GRAPH.md). Let
\[
 h=H_2(3/5)=\tfrac15\log_2(3125/108),\qquad r=32^{h-1}=3125/3456.
\]

## 1. One count over all arrival times

Prescribe **any** sequence \(y_0,y_1,\ldots\) of natural numbers.
For all integers \(j\ge0\),
\[
 \#\{0<x<32^{j+1}:\exists n\ge0,\ T^n x=y_n,\
           S_i(x)\ge0\ (0\le i\le n)\}
                  \le 34(3125/108)^j.                            \tag{1}
\]
The times can be arbitrary functions of x. Only the target at a
given time must be common. The left side counts sources once, even
when several matches occur. No floor or upper deadline is imposed.
Consequently the sum of reciprocals over all these sources at
least \(32^J\), with no upper cutoff, is bounded by
\(34r^J/(1-r)\), independently of the target sequence.

Here is the proof in [Tails.lean](Tails.lean). Give a length-n tape
with q ones price \(3^q2^{n-q}\). If no tape occurs more than M
times, the total price is at most \(M5^n\), by splitting recursively
with weights two and three. Equal tapes from \(x<z\) give
\[
          2^n(T^nz-T^nx)=3^q(z-x).
\]
In particular \(z-x\) is divisible by \(2^n\) and the endpoints
are different.

Write \(N=5j\). For \(n\le N\), if the score is nonnegative,
then \(n-q\le 2j\), so the price times \(3^{N-n}\) is at least
\(3^{3j}2^{2j}=108^j\). All sources matching at a time \(n<N\)
have total count times \(108^j\) at most
\[
                \sum_{n<N}5^n3^{N-n}\le 2\cdot5^N .
\]
For each n the endpoint condition gives multiplicity one.
All later matches have nonnegative score at N, and the multiplicity
of an N-tape is at most 32 on the specified interval. This adds
\(32\cdot 5^N\) and proves (1).

## 2. The mass at a date, with arbitrary stopping

Retain x up to and including date n if it passes
\[
   \mathcal E_n:\quad S_i(x)\ge0,\quad T^i x\ge320
                            \qquad(0\le i\le n).
\]
Let \(E=\bigcap_n\mathcal E_n\). By [GRAPH](GRAPH.md), E is nonempty
exactly when some positive integer misses 1. These are the roots for
the threshold \(3/5\).

Fix \(s>h\), and use real weights \(0\le w_x\le x^{-s}\). Set
\[
           v_n=\sum_{x\in\mathcal E_n} w_x\,\delta_{T^n x}.
\]
Uniformly in n, all contributions from \(x\ge32^J\) have combined
\(\ell^2\) norm \(O_s(32^{-(s-h)J})\). Even the following stronger
version holds. Give each x its **own** date \(n(x)\), omit any
sources one wishes, and test \(\mathcal E_{n(x)}\) separately. The
same bound holds for the resulting vector on target integers.
This estimate does not assume any analytic preprint or density theorem.

To prove it, work on \(32^j\le x<32^{j+1}\), put \(N=5j\).
Sources used at dates at least N have combined \(\ell^1\) mass
\(O(32^{(h-s)j})\) by the long part of (1). For \(n<N\) there are
at most \(2^{hn}\) allowed n-tapes and each has at most \(32^{j+1}/2^n\)
lifts in the upper range starting at zero. Thus for each individual
n the \(\ell^1\) and \(\ell^\infty\) bounds are respectively
\[
     32^{j+1-js} 2^{-(1-h)n},\qquad 32^{-js}2^{hn}.
\]
For the second bound use injectivity per tape into a prescribed
endpoint. The geometric mean bounds the \(\ell^2\) norm by
\[
      \sqrt{32}\,32^{(h-s)j} 2^{-(h-1/2)(N-n)}.                  \tag{2}
\]
Summing in n and j proves the claim. More generally the same argument
works in \(\ell^p\) in place of \(\ell^2\) whenever \(1/p<h\).
For \(1/p\ge h\) one may use
\(O_{s,p}((1+J)32^{(1/p-s)J})\) if \(s>1/p\).

## 3. Bounded total variation along every diagonal

For nonnegative integers a,b put
\[
              C_{a,b}=\langle v_a,v_b\rangle .
\]
The diagonal differences are absolutely summable, **uniformly in
the lag**. More precisely, include the initial term in the
variation norm \(\|z\|_{\rm BV}=|z_0|+\sum_{i\ge0}|z_{i+1}-z_i|\).
If \(C^{<J}\) denotes the same expression using only \(x<32^J\)
in each input, then
\[
 \sup_{a,b\ge0}
   \big\|\big(C_{a+i,b+i}-C^{<J}_{a+i,b+i}\big)_{i\ge0}\big\|_{\rm BV}
                      \ll_s 32^{-(s-h)J}.                        \tag{3}
\]
This estimate permits arbitrarily late collisions of small inputs.

Indeed, for a given pair \(x,z\), the indicator of matching
\(T^{a+i}x=T^{b+i}z\) can only turn on, while each survival
indicator can only turn off. Their product is an interval indicator
and has BV norm at most two. To sum the weights of all matching
pairs with at least one input above the cutoff, orient a pair so
the larger input x belongs to shell j, \(j\ge J\), and take
\(z<32^{j+1}\). The roles of a and b may be exchanged. For fixed
z the relevant x must hit the moving target \(y_n=T^{n-a+b}z\)
for some \(n\ge a\), with earlier target values arbitrary. This
already gives a uniform bound on their mass by (1). The following
refinement avoids a loss from summing over z.

If the x match occurs before its date \(5j\), sum (2) over all
these dates, pairing with the bounded \(\ell^2\) norm on the other
side by Cauchy–Schwarz. This costs \(O_s(32^{(h-s)j})\). If the
z match occurs before its own date \(5l\) on its shell l, sum
(2) with l in place of j over those dates and over \(l\le j\),
using the uniform \(\ell^2\) estimate for shell j on the x side.
The cost is again \(O_s(32^{(h-s)j})\). For all remaining pairs,
both sources have reached their respective shell deadlines.
Their total weight even ignoring matching is at most
\(O(32^{(h-s)j})\sum_{l\le j}O(32^{(h-s)l})\).
Each early observation date on one side fixes at most one date on
the other. These three bounds and the interval property give (3).

## 4. Separating the two types of failure

Take \(w_x=x^{-s}\). For some finite positive measure \(\sigma\)
on the circle \(\mathbb R/\mathbb Z\) we have
\[
 \lim_{k\to\infty}\ \sup_{a,b\ge k}
      \left|C_{a,b}-\int e^{2\pi i(a-b)t}\,d\sigma(t)\right|=0.     \tag{4}
\]
The measure has only two parts.

* The discrete part is supported on rational angles. Its mass
  at zero is positive exactly when there is an additional cycle.
* The continuous part has a nonnegative density with absolutely
  summable Fourier coefficients. It is positive on a neighborhood
  of zero exactly when there is an escape.

In particular there is no singular continuous part and the two
contributions cannot cancel. Every \(C_{a,b}\) can be approximated
by a finite computation with the uniform source error above. The
limit in (4) has **no established effective rate** here.

For the proof, \(\sum_{x\in E}w_x<\infty\) by the long count in
§1. Partition E by ordinary components, where two paths in the same
component meet at possibly different dates. For an escaping component
choose an origin on one path and give each root x an integer phase
\(p_x\) increasing by one per raw step along the path. Explicitly if
\(T^i x=T^j x_*\) put \(p_x=j-i\). This is well defined since there
is no repetition. For a periodic component use the same formula
modulo its least period d with origin on the cycle. Put
\[
                F_C(t)=\sum_{x\in E\cap C} w_x e^{2\pi i p_x t}.
\]
Use integer lifts for periodic phases, which will be evaluated
only at multiples of \(1/d\). Set
\[
 d\sigma(t)=\sum_{C\ {\rm escaping}}|F_C(t)|^2\,dt+
 \sum_{C\ {\rm periodic}}\frac1{d_C}
              \sum_{l=0}^{d_C-1}|F_C(l/d_C)|^2\,\delta_{l/d_C}.
                                                                    \tag{5}
\]
The total mass and the sum of absolute Fourier coefficients of
the displayed density are bounded by \((\sum_{x\in E} w_x)^2\).
Every extra cycle and every escaping component supplies a root
by GRAPH. There is no root in the component of 1.

For a fixed pair of roots in the same component and both dates
sufficiently large, matching means equality of \(a+p_x\) and
\(b+p_z\), with congruence modulo the period for periodic components.
Pairs in different components never match, and each nonroot dies
at a finite date. On any finite set of inputs these descriptions
hold simultaneously for all sufficiently large a,b. Fourier
orthogonality gives (5) there. Remove the finite cutoff using (3)
and absolute convergence of the root weights. This proves (4).

A direct test is therefore
\[
                      \lim_{n\to\infty} C_{n,n}=0.
\]
It is equivalent to Collatz. Establishing this vanishing remains
open. The value at \(s=1\) already gives a rational finite array
after truncation. Unlike a mere near-diagonal estimate, (3) also
allows arbitrary integer lags in the array. For related trit-weighted
spectral questions see
[PR 232, DYNAMICS_OPERATORS](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_OPERATORS.md)
and [PR 232, RETURN_SERIES](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/periods/RETURN_SERIES.md).

Only the finite counting proof of (1) is formalized in this note.
Run the packet replay to compile Ladder before Tails. The main
statement is `ThreeFifths.Tails.all_times`.
