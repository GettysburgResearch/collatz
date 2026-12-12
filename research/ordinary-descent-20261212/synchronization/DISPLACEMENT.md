# Two starts at large separation

**Proposed theorem.** Take binary Haar x, use the shortcut T and
start at x and x+d with equal initial odd counts. Write
\(\sigma_d\) for the first time the states and the counts
are both equal. Put
\[
 \nu=\log 2-\tfrac12\log 3,\quad N=(\log D)/\nu,\qquad
 F_N(t)=
 \begin{cases}
 1 & 0\le t\le N,\\
 (2/\pi)\arcsin\sqrt{N/t} & t>N .
 \end{cases}
\]
Then
\[
 \boxed{\displaystyle
   \max_{D\le d<2D}\Pr(\sigma_d>t)
       =(1+o_{D\to\infty}(1))F_N(t) \qquad(t\ge0).}            \tag{1}
\]
The error is **uniform and relative**. Moreover, after removing
\(o(D)\) shifts from this interval, the same estimate holds
individually for every remaining d, with the same uniformity.
The location of the exceptional set is independent of t.
There must be exceptions. A power of two has a strictly smaller
upper tail constant by §5 below.

In particular the maximal tail constant (also the typical one)
is asymptotic to \((2/\pi)\sqrt N\). For \(0<p<1/2\) the
corresponding maximal and typical p-th moments are
\[
       (1+o(1))N^p
        \frac{\Gamma(1/2-p)}{\sqrt\pi\,\Gamma(1-p)}.           \tag{2}
\]
Compare the offset estimate of [Leen](https://doi.org/10.5281/zenodo.23268751)
and the fixed-gap clock in [Weaver 13](https://rstation.ai/problems/collatz/papers/13).
For simultaneous agreement over a whole interval of starts
the scale is larger, as in [RANGE](RANGE.md). We use
[PAIR](PAIR.md), [CLOCK](CLOCK.md), and RANGE §1.

## 1. The clock on dates of unequal counts

Let \(q_i,r_i\) be the number of odd steps up to time i
on the two arms, and \(G_i=r_i-q_i\). The first i low binary
digits of x determine these counts. Conditional on them,
the parity mismatch indicator \(J_i\) for step \(i\to i+1\)
is predictable. The signed change in G is zero if they match,
and otherwise a fresh fair sign. This follows by writing the
states as affine functions of the same fresh Haar input with
odd slopes. Once counted fusion occurs G stays zero.

For each fixed \(C<\infty\), uniformly in d, we have
\[
 \frac1n\sup_{m\le Cn}\left|
  \sum_{i<m}(J_i-\tfrac12{\bf1}_{G_i\ne0})\right|
       \longrightarrow 0 \quad\text{in }L^1.                 \tag{3}
\]
In fact this works for a general initial affine pair at equal
count. To see it, pad the embedded jump walk to \(\lceil Cn\rceil\)
steps by independent signs. The expected number of jumps from
zero and the expected number of arrivals at zero by a jump
are \(O_C(\sqrt n)\), by the binomial atom bound. It suffices to
work at a fixed deterministic horizon \(m\le Cn\), by a finite
mesh, and count mismatches only from nonzero levels.

If one side of the deviation in (3) on these dates exceeds
\(\delta n\) with probability \(\rho\) bounded below, condition
on that event. Order the affine pair with the lower count first
at every nonzero gap. Write \(k=|G_i|\) and c for the integer
offset of the second state relative to \(3^k\) times the first.
Use the conditional expected occupation measure of these
positive levels, normalized by the conditional expected number
\(M\ge\delta n\) of such dates. The resulting probability
\(\eta\) satisfies
\[
 \|\eta P-\eta\|_{\rm TV}=o(1),\qquad
   |\eta\{c\text{ odd}\}-1/2|\ge\delta/C ,
\]
for the fair transition P of CLOCK §1. Indeed the entropy cost
of conditioning is \(\log(1/\rho)\), so replacing conditional
transitions by fair ones costs \(O(\sqrt{n\log(1/\rho)})\)
before normalization by Pinsker and Cauchy–Schwarz. Telescoping
on each positive excursion costs at most twice the number of
excursions, conditionally \(O_C(1+\sqrt n/\rho)\) in expectation.

For every fixed b the limiting upper mass of any residue of k
modulo \(2^b\) is \(O_{C,\rho,\delta}((1+b)2^{-b})\).
Use the progression argument of CLOCK §1, with at most
\(\lceil Cn\rceil+1\) positions of the signed walk and the
two progressions for the absolute value. A nonzero level k
has mean holding time at most \(4+\nu_2(k)\), even with the
currently known offset, before conditioning. The valuation
sum can be truncated at \(\log_2(Cn+1)\). This gives the same
bound as there after division by \(\rho M\), with an error
\(O_{C,\rho,\delta}(n^{-1/2}\log n)\).
The two-input collision estimate of CLOCK §2 therefore gives
\[
 b(1-H_2(\eta\{c\text{ odd}\}))
       \le 2\log_2(1+b)+O_{C,\rho,\delta}(1)+o(1).
\]
Let n and then b tend to infinity. This contradicts the deviation
and proves (3) by boundedness. This argument permits very long
holds at zero.

## 2. For most shifts the clock does not slow down

Set \(n=\lfloor N\rfloor\). Write the states as
\[
     2^{-i}3^{q_i}x+B_i,\qquad 2^{-i}3^{r_i}(x+d)+B'_i .
\]
The intercepts here are nonnegative dyadic rationals. For either
arm they evolve from zero by multiplication by \(3^e/2\) followed
by addition of \(e/2\), with e a fresh fair bit. Thus
\(\sup_i\mathbb E(\sqrt{B_i}+\sqrt{B'_i})<\infty\) by the strict
contraction of PAIR (3). With probability \(1-o(1)\) uniformly
in d, for all \(i\le n\) both intercepts are below \(n^6\)
and \(|q_i-i/2|\le n^{3/5}\), by the union bound and Hoeffding.

When \(G_i=0\), the difference of the states is the integer
\[
        c_i=d\Delta+B'_i-B_i,\qquad \Delta=3^{q_i}2^{-i}.
\]
In particular there is no counted fusion through \(n-n^{4/5}\)
on this high probability event, since \(D\Delta\) is then at
least \(\exp(c n^{4/5})\) for some \(c>0\).
For \(n^{4/5}\le i\le n-n^{4/5}\) we also have
\(\Delta\le\exp(-c n^{4/5})\).

For the gap to stay zero for another
\(l=\lceil20\log_2 n\rceil\) steps, the two current states
must agree modulo \(2^l\), by the parity bijection. Thus
\(d\Delta\) has distance at most \(2n^6\) from \(2^l\mathbb Z\).
For fixed i and fixed feasible \(q_i\) in the middle range,
the fraction of shifts in the octave satisfying this test is
\[
     O\left((n^6+1)(2^{-l}+(D\Delta)^{-1})\right).
\]
Indeed there are \(O(1+D\Delta/2^l)\) possible multiples, each
covering \(O(1+n^6/\Delta)\) integers d. Union over all
\(O(n^2)\) pairs of parameters to discard just \(o(D)\) shifts.
No independence of a count and an offset is used.

For each remaining d the number of zero dates in the middle
interval is at most l times one plus the number of arrivals
at zero by jumps, on the high probability event. Consequently
\[
   n^{-1}\sum_{i<n}{\bf1}_{G_i=0}\longrightarrow0
          \quad\text{in }L^1                                  \tag{4}
\]
uniformly over the remaining shifts. Call these shifts typical.

## 3. Comparison at the contraction time

For all sequences of d, and \(Z\) a centered real Gaussian of
variance \(1/2\), we claim
\[
 \limsup_{n\to\infty}
 \left(\mathbb E\,\phi(G_n/\sqrt n)-\mathbb E\,\phi(Z)\right)
 \le 0                                                        \tag{5}
\]
for every smooth even function \(\phi\) increasing on the
positive half-line, with bounded derivatives of orders 1 to 4.
For typical d there is equality in the sense of convergence.
This includes the tests \(|x|\) and \(\mathrm{erf}(a|x|)\),
\(a>0\), by uniform approximation with a symmetric Gaussian
mollifier. Such convolution preserves the monotonicity, by
integrating over centered intervals.

Here is a direct discrete proof. Set
\(f(s,x)=\mathbb E\,\phi(x+\sqrt{1-s}Z)\) for \(0\le s\le1\).
Then \(f_s=-f_{xx}/4\), and \(f_{xx}(s,0)\ge0\) since zero is
a minimum. With \(x_i=G_i/\sqrt n\), Taylor expansion followed
by conditional expectation and summation gives
\[
 \mathbb E\,\phi(x_n)-f(0,0)=
  \frac1{2n}\mathbb E\sum_{i<n}
       (J_i-\tfrac12) f_{xx}(i/n,x_i)+O_\phi(n^{-1/2}).
\]
In this sum replace \(J_i\) by \({\bf1}_{G_i\ne0}/2\) at cost
\(o(1)\) in the normalized expression. Freeze \(f_{xx}\) at
the left endpoints of a fixed mesh of width h in scaled time.
The error is \(O_\phi(h+\sqrt{h+1/n})\) by the second-moment
bound for martingale increments. For frozen weights apply
(3), then let h decrease to zero. What remains is
\[
           -\frac1{4n}\mathbb E\sum_{i<n:G_i=0} f_{xx}(i/n,0).
\]
This proves (5), using (4) for the equality statement.

## 4. From the count gap to fusion

At time n use the normalized offset \(U=|c|/3^{|G_n|}\),
ordering the arms as in PAIR. In either order
\[
 U\le d\,2^{-n}3^{\min(q_n,r_n)}+B_n+B'_n.
\]
It follows that \(\mathbb E\log(2+U)=O(1+\sqrt n)\) from the
binomial bound on \(\mathbb E|q_n-n/2|\) and the intercept
moment estimate. Let \(\tau\) be the additional time to the
next gap zero, allowing time zero. For \(s>u>0\) we have
\[
 \Pr(\tau>s)\le\Pr(\sigma_d>n+s)
      \le\Pr(\tau>s-u)+O((1+n^{1/4})/\sqrt{1+u}),              \tag{6}
\]
by RANGE (5) and Jensen. These estimates allow earlier fusion.

For \(s\ge\epsilon n\), any fixed \(\epsilon>0\), CLOCK (1)
conditionally at date n gives
\[
 \Pr(\tau>s)=\mathbb E\,\mathrm{erf}(|G_n|/\sqrt s)
                 +o(\sqrt{n/s}).
\]
Indeed truncate first at \(|G_n|\le C\sqrt n\), and on the
complement use PAIR (2), the linear upper bound on the error
function and \(\mathbb E G_n^2\le n\). Let C tend to infinity.
Use this estimate also at \(s-u\) in (6) with \(u=\delta s\).
The difference of the two expectations is
\(O(\delta\sqrt{n/s})\) for \(0<\delta<1/2\). Let \(\delta\)
decrease to zero after passing to the limit.

If \(s/n\to b\in(0,\infty)\), comparison (5) now gives the
upper limit, attained for typical d,
\[
       \mathbb E\,\mathrm{erf}(|Z|/\sqrt b)
           =\frac2\pi\arctan(1/\sqrt b).
\]
The identity follows by comparing the two coordinates of an
isotropic Gaussian. If \(s/n\to\infty\), divide by \(\sqrt{n/s}\)
and use uniform integrability from the second moment. The
corresponding upper limit is
\(2\mathbb E|Z|/\sqrt\pi=2/\pi\), again attained for typical
d. For times with \(t/N\) tending to a limit at most one,
use monotonicity and the typical lower bound at \((1+\delta)N\)
for arbitrarily small fixed \(\delta>0\). This proves all the
uniform assertions in (1) by subsequences. The same proof uses
integer times or their real interpolation by flooring.

For tail constants one can take upper and lower limits as
\(t\to\infty\) at each fixed D before letting D grow. For (2)
integrate (1), using the uniform upper estimate and the estimate
on one typical d. The reference distribution is \(N/V\) with
V of beta law \((1/2,1/2)\), giving the stated gamma ratio.

## 5. Why an exception is necessary

For \(d=2^m\in[D,2D)\), the first m steps must match. In (5)
apply the same comparison starting at date m with the remaining
time \(n-m\) as the scaling parameter. The proof of (3) works
conditionally at m with zero gap and any integer offset.
The estimate at n on \(\log(2+U)\) is unchanged. Consequently
for \(s/n\to b>0\) the upper bound becomes
\[
     \frac2\pi\arctan\sqrt{\frac{1-\nu/\log 2}{b}},
\]
and the upper limit for the far tail divided by \(\sqrt{n/s}\)
is at most \((2/\pi)\sqrt{1-\nu/\log 2}<2/\pi\).
The maximum in (1) therefore cannot be replaced by a minimum.
