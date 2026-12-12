# Sampling the infinite ternary density at ordinary integers

**Proposed written theorem, source-qualified.** The normalized trit
densities at all sufficiently deep precisions simultaneously track
the limiting arithmetic trace on a set of ordinary density one.
The infinite trace on the positive odd integers samples its Haar
distribution, including a positive range of moments. A separate
estimate on long inverse words is elementary and gives a power
saving. The proof allows spikes of order y at exceptional labels y.
It leaves the pointwise problem open.

## 1. Results

For independent fair bits use the outer-first affine series with
maps
\[
                F_0(x)=x/2,\qquad F_1(x)=(3x+1)/2.
\]
Write Z for its value in \(\mathbb Z_3\), m for Haar probability,
and
\[
      \rho_j(a)=3^j\Pr(Z\in a+3^j\mathbb Z_3),\qquad
      H(a)=\lim_{j\to\infty}\rho_j(a).
\]
The existence theorem, finiteness on positive integers and the
other trace inputs are specified in §5. For \(Y\ge2\) let
\(\mathcal O_Y\) be the positive odd integers in \([Y,2Y)\) and
\(\mathcal V_Y\) those members prime to three.

For some \(\eta>0\), every \(B>0\) and all integers \(L\ge1\),
\[
 \boxed{\displaystyle
   \frac1Y\sum_{y\in\mathcal V_Y}
     \frac{1}{H(y)}\sum_{j\ge L}|\rho_{j+1}(y)-\rho_j(y)|
     \ll_B (1+L)^{-B}+Y^{-\eta}.}                                  \tag{1}
\]
Thus even an arbitrary integer-valued precision \(j(y)\to\infty\)
gives \(\rho_{j(y)}(y)/H(y)\to1\) in natural density on the odd
units. There is no upper restriction on the precision.

If y is uniform on \(\mathcal O_Y\), then \(H(y)\) converges in
distribution to \(H(a)\) for \(a\sim m\). There is \(p_0>0\) such
that for every \(0<p<p_0\),
\[
 \boxed{\displaystyle
     \frac1{|\mathcal O_Y|}\sum_{y\in\mathcal O_Y}H(y)^p
                  \longrightarrow\int_{\mathbb Z_3}H(a)^p\,dm(a).}  \tag{2}
\]
The distributional convergence and (2) hold also for uniform odd
inputs up to Y, by summing octaves. The same assertions hold for
\(\rho_{j(y)}(y)\) in place of \(H(y)\).

The central estimate, given next, uses no trit density theorem.
It treats every possible positive integer label in the octave.

## 2. An elementary long-word estimate

For a finite binary word w put
\[
 F_w=F_{w_1}\circ\cdots\circ F_{w_t},\qquad
 F_w(v)=\beta_w+A_wv,\quad A_w=3^j2^{-t},\quad
 D(w)=22t-35j,\quad t=|w|,\quad j=\#1(w).
\]
Include the empty word. A word is legal at an ordinary positive
integer y if \(y\in\beta_w+3^j\mathbb Z_3\).
Applying the inverse branches in order gives positive integers
ending at \(y_w=(y-\beta_w)/A_w\). Indeed one branch doubles
and the other takes \((2y-1)/3\) when integral, leaving an odd
positive result. Thus the reversed letters give the true forward
parities for the shortcut
\[
               T(2x)=x,\qquad T(2x+1)=3x+2 .
\]
A word is strict if every nonempty prefix has positive D. Use
\(\mathcal N\) for words whose final D is a weak minimum over all
prefixes, including the empty one. Equivalently, when read in
forward time, every prefix has nonpositive D. Every nonempty
\(v\in\mathcal N\) ends with a one. For \(L\ge0\) put
\[
 G_{>L}(y)=\sum_{\substack{v\in\mathcal N,\ {\rm legal\ at}\ y\\
                             \#1(v)>L}} A_v,\qquad
 G(y)=1+G_{>0}(y).
\]
We claim that for some absolute \(c,\eta>0\),
\[
 \boxed{\displaystyle
      \frac1Y\sum_{y\in\mathcal O_Y}\min(1,G_{>L}(y))
                          \ll e^{-cL}+Y^{-\eta}.}                  \tag{3}
\]
We also have \(G(y)\ll y^2\) at every positive odd y.

The score and the strict-word idea are from
[RECORD_CONES §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
and [TERNARY_TRACE §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).
We give the elementary estimates to isolate the new counting step.

**Strict words.** Put \(\gamma=\log2-(22/35)\log3>0\).
For a strict word the multiplier of each length-k prefix is at most
\(e^{-\gamma k}\), so its intercept is bounded by
\(\tfrac12\sum_{k\ge0}e^{-\gamma k}\).
At each fixed t and j, the sources at target z are distinct and
lie in an interval of length \(O(1/A_w)\). Thus the sum of the
\(A_w\)'s is bounded on the cell, and is \(O(t+1)\) summed over j.
Uniformly in the target, the smaller sum at length t with
\(0<D(w)\le22\) is \(O(e^{-ct})\). In fact the first r forward
bits from each source, for \(1\le r<t\), have score strictly below
\(D(w)\) because the inverse prefix of length \(t-r\) is strict.
Take \(r=\lfloor\epsilon t\rfloor\) with
\(0<\epsilon\log2<\gamma/2\). For large t these bits have more
than \(0.6r\) ones. On every interval of \(2^r\) consecutive
integers the forward r-bit parity words are a permutation of the
binary words. This follows by lifting each parity class from r to
\(r+1\), since adding \(2^r\) changes the terminal state by an odd
number. The binomial upper tail and the two boundary pieces now
bound the count by \(O(e^{-cr}/A_w+2^r)\). Multiplication by \(A_w\)
and summation over j give the exponential estimate, with a possible
decrease in c.

**Simple paths.** For some \(\delta>0\), the number of sites of
any simple shortcut path in \([X,2X)\) is \(O(X^{1-\delta})\).
The same estimate holds for all periodic sites taken together.
Use \(r=\lfloor\tfrac12\log_2 X\rfloor\) and separate sources
with at least \(0.6r\) ones, which have a power saving by parity
counting. The remaining endpoints lie below
\(2X(3^{0.6}/2)^r+(3/2)^r\) by the affine formula. They are
distinct after dropping the last r dates of a finite simple
segment. On the union of periodic sites no deletion is needed.
Consequently the reciprocal sum on any simple path is uniformly
bounded. An arbitrary single forward orbit, counted without
multiplicities, also satisfies the stated octave bound by splitting
at the first repetition.

**Sparse sources.** Fix a sufficiently small \(\kappa>0\).
The positive integers x having a forward prefix of length at least
\(\kappa\log_2 x\) with D nonpositive at every initial date have
octave count \(O(X^{1-\delta})\), decreasing \(\delta\) if needed.
Indeed test the first \(\lfloor\kappa\log_2 X\rfloor\) parities
at \(x\in[X,2X)\), which require at least the fraction \(22/35\)
of ones. The reciprocal sum above R in this set is \(O(R^{-\delta})\).

We can now prove \(G(y)\ll y^2\). For words reaching y from x
in fewer than \(\kappa\log_2 x\) steps, \(x\le2^t y\) implies
\(t\le\kappa\log_2 y/(1-\kappa)\). Summing the crude bound \(2^t\)
on the number of words and \((3/2)^t\) on each weight gives
\(O(1+y)\) for small enough \(\kappa\).
For longer words in \(\mathcal N\) the sources lie in the sparse
set. The first visit from x to y has multiplier at most \(y/x\),
as follows by multiplying the shortcut ratios. Repeated visits
require a cycle at y. Since y is odd, each full circuit has
multiplier at most \(3y/(3y+1)\). The geometric sum costs at most
\(3y+1\). Summing over the sparse x proves the bound.

## 3. Cutting each label at a future maximum

For the proof of (3) we first take
\(L=\lfloor\tfrac12\log_3 Y\rfloor\), and may suppose Y large.
Fix an integer \(M\) so large that
\(\log_2(3+1/M)<35/22\), for instance \(M=1000\).
Stop a positive odd path at its first odd site at most M, or
continue indefinitely if it has none. For a starting y define
\(z=z(y)\) at the **first maximum** of the forward score D
through that horizon, including date zero. This exists. In the
infinite case the elapsed shortcut time \(t_i\) to the next
odd state after i odd departures satisfies
\[
                   2^{t_i}\le y(3+1/M)^i .
\]
Hence the score tends to minus infinity at odd sites. Between two
consecutive odd sites its maximum occurs at an endpoint, since the
first step subtracts 13 and subsequent steps add 22. The first
maximum is therefore at an odd site. The segment to z is simple.
If there is a repetition before stopping, the subsequent cycle has
negative total score by the same bound on \(3+1/M\) applied around
the cycle, so its later circuits cannot supply a first maximum.

Call x terminal if \(z(x)=x\) at date zero, and write
\(\mathcal T\) for this set. It is sparse in the sense of §2,
since the horizon from \(x>M\), when finite, has length at least
\(\log_2(x/M)\). Thus
\[
      \sum_{\substack{x\in\mathcal T\\x>R}}\frac1x
                    \ll R^{-\delta}                               \tag{4}
\]
for \(R\ge1\). Always \(z(y)\in\mathcal T\). The inverse word w
from z to y is strict by the first maximum property. Furthermore
\[
                 c_0\,z/y \le A_w\le z/y                           \tag{5}
\]
for an absolute \(c_0>0\). The quotient \(A_w y/z\) is the product
of \(3u/(3u+1)\) over odd departures u on the simple segment,
bounded below by its reciprocal sum bound. Thus \(t=|w|\ll\log Y\)
and \(z\ll Y\) on our octave, using \(A_w\le e^{-\gamma t}\).

Choose fixed \(0<\epsilon<\delta\) and then
\(0<\beta<\epsilon\delta\), with \(\beta<1\). We may discard
a set of \(O(Y^{1-\eta})\) labels at a cost of the same order in
the numerator of (3). Decrease \(\eta>0\) as needed below.
Discard all periodic y and all y on the forward trajectories of
positive inputs \(x\le Y^\epsilon\). This costs
\(O(Y^{1-\delta+\epsilon})\) by the simple-path estimate.
Also discard all y with \(z(y)>Y^\beta\). For each z there are
\(O((1+\log Y)^2)\) choices of the pair of clocks of w. Each
pair gives \(O(Y/z)\) sources by the strict-word interval bound
and (5). Equation (4) gives a total cost
\(O(Y^{1-\beta\delta}(1+\log Y)^2)\).

## 4. Appending the adverse word

At every remaining y and each word v in \(G_{>L}(y)\), write x
for its source. In particular \(x>Y^\epsilon\). The word wv is
legal at z. In the last part v, its endpoint is a weak score
minimum over that part, and \(D(wv)\le D(w)\).

**Strict case.** If \(D(wv)>0\) then the full word wv is strict.
Choose the last prefix length k with \(D_k<D(wv)\), where \(D_k\)
is the score at length k. Such a k exists since the word starts
at score zero. It satisfies \(k<t\), since the final score is a
weak minimum on the part from t onward. The suffix after k is
strict and its final score belongs to \([1,22]\), since a single
increment is at most 22. Its length exceeds L. This step captures
a long adverse block even when the whole strict word has an
ordinary final score.

By (5), \(A_v/y\le A_{wv}/(c_0 z)\). For each fixed z, t and k,
the total product weight is \(O((k+1)e^{-cL})\) by summing first
over strict prefixes of length k and then over all long strict
suffixes of terminal score at most 22 at the resulting integer
target. There is no multiplicity issue at fixed t and k. The word
wv and z determine y and v. Summing over \(t\ll\log Y,\ k<t\)
and over z using (4), the total of \(A_v/y\) in this case is
\(O((1+\log Y)^3e^{-cL})\).

**Nonpositive case.** If \(D(wv)\le0\) then \(x\in\mathcal T\).
Indeed the entire forward path from x through y has nonpositive
scores by the defining property of v. Its continuation through z
has maximum at z relative to arrival at y, so still has
nonpositive scores from x. No later date through the horizon
can improve the maximum from y. The path to y does not cross the
stopping floor earlier, since we discarded every y on a forward
trajectory from that floor.

For a given x and z, the occurrence of z used here is the first
one on the path from x. An occurrence before y would make y
periodic. An earlier occurrence between y and z is excluded by
simplicity of the cut segment. There are only \(O(1+\log Y)\)
choices of the intervening y, all within that many dates of this
fixed occurrence of z by (5). The inverse word v is unique for
each such y, since y is nonperiodic. Using \(A_v/y\le 1/x\)
and \(z\le Y^\beta\), the total in this case is at most
\[
       O\left((1+\log Y)Y^\beta
                     \sum_{\substack{x\in\mathcal T\\x>Y^\epsilon}}
                                \frac1x\right)
               \ll (1+\log Y)Y^{\beta-\epsilon\delta}.
\]
This proves (3) at the specified logarithmic L and hence at any
larger L, with a power saving in Y.

For smaller L, the contribution of grade d up to
\(\tfrac12\log_3Y\) has mean \(O(e^{-cd})\) on the octave.
Indeed each word has one legal trit cylinder modulo \(3^d\).
Its contribution is at most a constant times
\(3^{-d}A_v=2^{-|v|}\) in the mean over odd y. The total of
these weights for grade d is at most the fair probability that
the d-th one occurs by \(\lfloor35d/22\rfloor\), exponentially
small by the binomial tail. This completes (3).

## 5. From the counting estimate to the trace

We now use the proposed analytic statements of
[TERNARY_TRACE, (2)–(8)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md),
with their dependencies. On every positive odd unit
\(H(y)\asymp G(y)\ge1\). For a trit target a write \(s_r(a)\)
for the total strict prefix mass at grade r stopped at the
r-th one, including \(s_0=1\). It converges to \(\Lambda(a)\)
with \(O_B((1+r)^{-B})\) error for each B, uniformly in a. The
cut at the last minimum gives
\[
      \rho_j(y)=\sum_{\substack{v\in\mathcal N\ {\rm legal\ at}\ y\\
                                  d=\#1(v)\le j}}
                     A_v s_{j-d}(y_v).
\]
Extend \(s_r\) by zero for negative r. Its variation from any
date \(k\ge0\) onward is \(O_B((1+k)^{-B})\), by summing the
error bounds with exponent \(B+2\). Its total variation over
all integer dates is bounded uniformly, including its jump at
zero. Therefore
\[
 \sum_{j\ge L}|\rho_{j+1}(y)-\rho_j(y)|
         \ll_B (1+L)^{-B}G(y)+G_{>L/2}(y).
\]
Divide by H and use (3) to obtain (1).

To see the distribution and moment consequences, put
\(m_Y=\lfloor\tfrac12\log_3 Y\rfloor\). On the odd octave, the
distribution of the trits to depth \(m_Y\) differs from Haar by
a relative \(O(Y^{-1/2})\) in every cell. Consequently
\(\rho_{m_Y}(y)\) samples the law of H in the weak limit, and
its moments of order \(p<1\) converge. Indeed the trit
martingale has mean one at each depth, which gives uniform
integrability of its p-th powers for \(0<p<1\).

On the units \(H(y)\ll G(y)\ll Y^2\) by §2. The relative
variation estimate implies \(\rho_j(y)\ll H(y)\) uniformly
for \(j\ge1\), and also
\[
        H(y)\ll \rho_{m_Y}(y)+G_{>m_Y/2}(y)
\]
for large Y, by absorbing the term of small relative size.
By (3) at this depth, for some \(\eta'>0\) and every \(0<p<1\),
\[
        \frac1Y\sum_{y\in\mathcal V_Y}G_{>m_Y/2}(y)^p
                    \ll_p Y^{2p-\eta'}+Y^{-p\eta'}\qquad(0<p<1).
\]
For the terms at most one apply concavity and (3), and for the
larger terms use their count and \(G\ll Y^2\).
Taking \(0<p_0<\min(1,\eta'/2)\) gives bounded \(p_0\)-th
moments for H. The relative error in (1) is small in probability,
and tightness of H converts this to absolute error in probability.
Outside the units all positive-depth densities vanish. This proves
the distributional assertions and (2) by uniform integrability at
every \(0<p<p_0\).

## 6. What the estimates leave open

The cap in (3) matters. For example, if one positive odd x escapes,
then at \(y_i=S^i x\) the actual inverse path gives
\(H(y_i)\gg_x y_i\) for a unit starting x, by iterating the positive
harmonic identity for H and using the simple-path reciprocal bound.
One can always start an escaping path at a unit after a single odd
step. Thus a uniform integrability bound for the **first** moments
on odd octaves would exclude escape. Equations (1) and (2) give no
such bound. An additional cycle is a separate possibility.

Here S denotes the next-odd map. The harmonic identity used in this
last comparison is
[FLUX, (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/FLUX.md).
The elementary estimate (3) and \(G(y)\ll y^2\) are independent
of that identity and of the limiting theorems used in §5.
