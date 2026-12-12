# The square-root scale of a primitive frequency

**PROPOSED theorem and written proof.** Use either d-adic
Collatz law in [ALL.md](ALL.md), with any fixed bias \(0<p<1\).
There is a finite \(r_1\) such that for every fixed real
\(r\ge r_1\),
\[
 \boxed{\displaystyle
   \sum_{2n-1\le\ell(\xi)\le2n}|\widehat\mu(\xi)|^r
                         \le n^{-(r-1)/2+o(1)} .}               \tag{1}
\]
In particular \(\max_{\ell(\xi)=n}|\widehat\mu(\xi)|
\le n^{-1/2+o(1)}\), by taking arbitrarily large fixed powers.
This includes critical drift. For positive mean log lift growth
[SUM.md](SUM.md) gives faster decay. No numerical \(r_1\)
is asserted.

The proof uses [ALL.md](ALL.md), [MASK.md](MASK.md) and
[SEPARATION.md](SEPARATION.md). A clock string conditioned
on its total will be called a bridge. The new issue is to
estimate entropy relative to **this** law. A fresh iid clock
comparison loses the very \(\tfrac12\log n\) that will give (1).

## 1. Separating the entropy of the total

Keep all notation from ALL §§1–2. In particular T is the sum
of n pair clocks, k is a random numerator not divisible by Q,
\(D_*\) is the expected clock divergence conditional on k,
\(B=\mathbb E J\) counts jumps on average and L is the mean
negative log mask. Write \(\pi_c\) for the reference clock
law and \(\mu_t\) for its real mean. Define
\[
 \begin{split}
 d_n(T)&=\min((T-n\mu_t)^2/n,\ |T-n\mu_t|),\\
 D_{\rm br}&=\mathbb E_{k,T}D\big(\mathcal L(\mathbf t\mid k,T)
                   \;\Vert\;\pi_c^n(\cdot\mid T)\big),\\
 W&=1+D_{\rm br}+\mathbb E d_n(T).
 \end{split}
\]
If \(p_n(U)=\Pr_{\pi_c^n}(T=U)\), the chain rule gives
\[
 D_*=D_{\rm br}+\mathbb E[-\log p_n(T)]-H(T\mid k)
    \ge \tfrac12\log n+c W-H(T\mid k)-C .                       \tag{2}
\]
Here \(p_n(U)\ll n^{-1/2}\exp(-c d_n(U))\). Split the sum
into two comparable independent parts. At least one deviates
from its mean by half the specified amount. Use the
exponential tail inequality on that part and the largest
atom bound on the other. The former follows by the exponential
moment test at a parameter of size
\(c'\min(1,|U-n\mu_t|/n)\) with the appropriate sign. The
latter follows as in ALL §4.

We will prove
\[
             B\ll W+L,\qquad H(k)\le D_*+O(W+L) .              \tag{3}
\]
Here is why these estimates suffice. As in ALL take the
variational supremum of \(H(k)-r(D_*+L)\). By ALL (4)–(5),
\(H(k)\ll D_*+L\), also for \(D_*>n\) by the trivial bound.
For r sufficiently large it suffices to consider laws with
\(D_*+L=O_r(\log n)\). On these laws
\(B=O_r(\log n)\) and
\[
                           H(T\mid k)=o_r(\log n).              \tag{4}
\]
Indeed \(\mathbb E T=O(n)\). For any large fixed A drop
events \(T>An\) and \(J>A\log n\), of total probability
\(O_r(1/A)\). Also drop failure of regularity (2) in
[SEPARATION §2](SEPARATION.md) at any scale used in its §3,
choosing \(\gamma\) sufficiently small. Its iid probability
is \(O(\exp(-c(\log n)^2))\) by the clock tail, exponential
concentration and a union bound, so its actual probability
is \(o(1)\) by relative entropy. For the retained paths there
are \(n^{o(1)}\) totals for each k by that packing result.
The conditional entropy on a dropped set of probability s,
weighted by s, is \(O(s(1+\log(n/s)))\) by the conditional
mean bound and integer coding. Include a flag for dropping
and let A tend to infinity after n. This proves (4).

Now (3) gives
\[
 H(k)-r(D_*+L)\le -(r-1)D_*+O(W+L)-rL .
\]
Use (2) and (4), taking r large enough to absorb W and L.
This proves (1) once (3) is established.

## 2. Some uniform facts about bridges

Allow the parameter of the underlying Bernoulli or geometric
law to vary in a fixed small compact neighborhood of p.
Conditional on a specified total the clock string law is
unchanged, since its weight is multiplied by a function of
the total alone. The pair-clock probabilities are
\[
  {2\choose t}p^t(1-p)^{2-t}\quad(0\le t\le2),
    \qquad (t-1)p^2(1-p)^{t-2}\quad(t\ge2)
\]
respectively. When m clocks have prescribed total U with
\(U/m\) sufficiently close to \(\mu_t\), use the parameter
matching that mean, \(p'=U/(2m)\) or \(2m/U\). The matching
total has probability \(\asymp m^{-1/2}\), by Stirling in
the binomial law or in
\({U-1\choose 2m-1}(p')^{2m}(1-p')^{U-2m}\).
Every other total has probability \(O(m^{-1/2})\) uniformly
on the parameter neighborhood. Consequently any specified
subset of at most half the clocks under the bridge has law
bounded above by a fixed multiple of the corresponding
product law at \(p'\), using the remaining total probability.

For the first clock and any test bounded in magnitude by
\(C(1+t)^C\), the absolute expectation difference from
the product test at p is
\[
                  O_C(|U/m-\mu_t|+1/m).                        \tag{5}
\]
The same holds for sufficiently small exponential growth.
For the binomial law the first pair has the hypergeometric
law for two draws without replacement among \(2m\) bits.
For gaps the conditional probability at t is
\[
           (t-1){U-t-1\choose2m-3}/{U-1\choose2m-1}
\]
when \(m\ge2\), with impossible values given zero. Its ratio
to the product probability at \(p'\) is
\(1+O((1+t)^2/m)\) for \(t\le m^{1/3}\). Indeed the ratio
of binomials is
\((2m-1)(2m-2)(U-2m)_{\underline{t-2}}/
 (U-1)_{\underline t}\), using falling factorials. Extract
the powers and sum the log errors. The rest is covered by
the uniform exponential tails just proved. Changing \(p'\)
to p costs \(O_C(|U/m-\mu_t|)\) by differentiation on the
compact parameter interval. This proves (5).

## 3. Drift and stopping near the end

Call the entire string typical if
\(|T/n-\mu_t|\le\epsilon_0/2\) for small fixed
\(\epsilon_0>0\). Otherwise \(d_n(T)\gg n+T\), with a
constant depending on \(\epsilon_0\). We may pay \(O(n)\)
for all jumps and the direct encoding of k in that case.
For a typical string, let \(U_m\) denote the total of the
last m clocks. At date \(i=n-m\), it is known from the past
and T. Stop at the first date with
\[
      |U_m/m-\mu_t|>\epsilon_0
             \quad\text{or}\quad m<m_0 ,
\]
where \(m_0\) is a sufficiently large fixed constant. The
number of dates from this stop to the end is denoted by R.

The following bounds use actual expectation, restricted to
typical strings with their original mass:
\[
 \mathbb E(R+U_R)\ll W,\qquad
 \mathbb E\sum_{i<{\rm stop}}
      \big(|U_{n-i}/(n-i)-\mu_t|+1/(n-i)\big)^3\ll W.            \tag{6}
\]
In fact under the reference bridge of a typical total, for
\(0<z\le1\),
\[
 \Pr\big(|U_m/m-T/n|>z\mid T\big)\ll\exp(-c m z^2).
\]
For \(m\le n/2\) use the upper comparison with iid clocks
in §2. For larger m use that comparison for the complementary
prefix, whose deviation must exceed \(mz\), and use the
two-regime tail inequality of §1. Thus R has exponential
tail beyond \(m_0\) uniformly. Also \(U_R\) is the sum of
the remaining clocks just after a stage where the remaining
mean was bounded, so \(U_R\ll R+1\). For the cube bound
the random variable
\[
 Z=\max_{m\le n}\left(c m\min(1,|U_m/m-T/n|)^2
                             -3\log(1+m)\right)_+
\]
has a uniform exponential tail for small c by the union
bound. The sum of the cubes of the truncated deviations is
\(O(1+Z)\), since
\(\sum_{m\ge1}\min(1,((Z+\log(1+m))/m)^{3/2})\ll1+Z\).
Use also \(n|T/n-\mu_t|^3\ll d_n(T)\) and choose
\(\epsilon_0<1/2\). The entropy inequality relative to the
bridge now proves (6).

## 4. Occupation and the mixed mask

With k and T given, at each date compare to the reference
bridge conditional on earlier clocks. The remaining string
has the bridge law with m clocks and total \(U_m\).
The sum of the expected conditional divergences is
\(D_{\rm br}\). We give the changes to [MASK](MASK.md)
for the pre-stop dates. No test requiring independence
of the clocks is applied to the actual law.

Use the same potential tests as MASK §1. Write
\(\epsilon_i=|U_m/m-\mu_t|+1/m\). When \(\bar b\ge0\),
the first term of its \(F_D\) changes in expectation by
\(O(\epsilon_i/(1+D)^2)\) under the conditional reference,
by (5) for the capped variable, whose absolute value is
bounded by \(|b|\). The second changes by
\(O(\epsilon_i/(1+D)^3)\). The second moment bound is
unchanged up to constants. Absorb the first error by
\[
  C\epsilon_i/(1+D)^2\le
                 c/(2(1+D)^3)+C'\epsilon_i^3,
\]
where c is the positive mean constant in MASK. Choose
\(\epsilon_0\) small and \(m_0\) large. For \(\bar b<0\)
the small exponential moment in (5) stays below one by
a fixed amount, so the test needs no additional error.
The entropy inequality and bounded stopped telescoping,
now using (6), give
\[
           \mathbb E\sum_{1\le i<{\rm stop}}w(D_i)\ll B+W.
\]
Here and in the rest of this section only typical strings
are included in pre-stop sums. The bounds on tails of label
costs in MASK (4) similarly hold there with right side
\(O(\exp(-cA)(B+W)+W)\) using uniform clock tails.
Thus the expected total of \(1+t_i\) on all jumps is
\(O(B+W)\), including the omitted suffix by (6) and the
atypical totals as in §3.

For clarity, if \(B/(W+L)\to\infty\), the argument of MASK
§4 again gives a contradiction. The omitted suffix and
atypical strings cost \(O(W)=o(B)\) expected dates. Count
large phases only before stopping, ignoring the first and
last \(4h+2\) physical dates, for each fixed h. In (5)
of MASK every test on the next \(2h\) clocks at an included
start has reference probability at most a fixed constant
times its product probability at the corresponding \(p'\)
by §2. Thus inactivity estimates use a common
\(\rho<1\) for the compact parameter neighborhood, and
all large-sum tests retain the same exponential bounds
with uniform constants. The initial test at the central
large phase, the test h dates before it and the test at
a preceding forced jump all start **before** the stop.
The observed interval may extend past it. The accumulated
errors in (5) of MASK are bounded by \(2h D_{\rm br}\)
for each scan of possible start dates by the chain rule.
The two cases in MASK §4 therefore give a vanishing relative
number of large phases in the same iterated limit. This
contradicts the lower bound from the jump count and proves
\(B\ll W+L\).

## 5. Coding a forced gap relative to the remaining horizon

The argument of ALL §§4–5 has to be adjusted at a long gap
near the end. Start a scan before the stop, with m dates left,
using the current reference bridge as in §4. The length h
until a next forced jump, if it occurs with no intervening
jump, is predicted at entrance. Set
\[
              u=\min(h,m-h).
\]
Give the length using a side bit and this shorter quantity,
cost \(O(1+\log(1+u))\). When u is large use
\(P=\lceil C_0\log(1+u)\rceil\le(m-h)/2\) dates beginning
at the forced jump. For bounded u just give the jump label
and restart.

For large u the probability of this forced gap and at most
\(\eta P\) jumps in the P dates is \(O(u^{-c})\)
under the reference bridge. Indeed the sparse-label list
has at most \(u^{1/4}\) possibilities except on a test of
probability \(O(\exp(-cP))\), as in ALL §4 by comparison
on those P dates. The sum over the shorter of the h dates
and their complement is at most \(u^2\) except with an
exponentially small probability by the same comparison.
Hence the unknown h-date total lies in an interval of
length \(u^2\), since the full total is fixed. Congruence
(8) of ALL picks at most one value there for each list
and fixed P clocks, with \(C_0\) sufficiently large.

To bound the atom cost, work first with the mean-matching
product law and condition on the P clocks. The other
two disjoint parts have lengths h and \(m-h-P\).
Both their totals are specified, so the product probability
is \(O(1/\sqrt{h(m-h-P)})\). Divide by the probability
\(\gg m^{-1/2}\) of the full total to obtain \(O(u^{-1/2})\)
after averaging over the P clocks. This proves the claimed
power saving.

Use the disjoint sequential scans of ALL §5 with this
choice of length cost and P. A terminal run or a side exit
still needs no length field. The preceding test gives a
uniform conditional exponential moment for the cost of a
sparse forced scan. Pay by the entropy inequality relative
to the bridge, totaling \(O(B+1+D_{\rm br})\) as before.
If a scan crosses the stop, finish that scan. Whenever
a start is already beyond or at the stop, send the
remaining labels directly, with one bit per date for
jump presence. Both the encoder and the decoder with
the clocks know the stop. The additional expected cost is
\(O(W)\) by (6). Atypical totals use direct encoding.

Consequently \(H(k\mid\mathbf t)\ll B+W\), by the label
cost in §4. As \(I(k;\mathbf t)\le D_*\), this completes
(3) and the proof of (1).
