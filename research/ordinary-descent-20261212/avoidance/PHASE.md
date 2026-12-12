# A nonconstant phase for whole-orbit avoidance

**Proposed written theorem.** This sharpens the comparison in
[AVOIDANCE](AVOIDANCE.md) for the unaugmented set \({\cal D}_M\).
It addresses the distinction between floor survival and whole-orbit
avoidance in [Weaver, paper 176 v1, §§5.5–5.6](https://rstation.ai/problems/collatz/papers/176).
We use the notation and external inputs of AVOIDANCE, in particular
the upper floor bound (37) of that paper and the clock and valuation
inputs specified in [EXCHANGE](EXCHANGE.md). Our additional inputs are
the two-end limit in [BOUNDARY](BOUNDARY.md) and the witness estimate
in [LOCAL](LOCAL.md). No asymptotic for the distribution of trits
of a single ordinary orbit is assumed.

Let \(k=\lfloor\log_2 M\rfloor,\ n=k+s,\ 0\le s\le c F(k)\)
for a sufficiently small absolute c. As before
\(\alpha=\log_3 2,\ h=H_2(\alpha),\ \rho=2^{h-1}\),
\(z_*=\alpha/(1-\alpha),\ \theta=\log_3 z_*\in(0,1)\).
Then there is a **positive, continuous, nonconstant** function
\({\cal P}\) of period one such that, uniformly in this range,
\[
        M (n+1)^{3/2}\rho^{-n} H_n({\cal D}_M)
                            ={\cal P}(\alpha n)+o(1).            \tag{1}
\]
The same assertion for the first-entry mass \(P_{n+1}\) holds
with \({\cal P}(x)-\rho{\cal P}(x+\alpha)\), also positive,
continuous and nonconstant. We may reduce c to include the extra
step. This is an ensemble result at finite horizons.

## 1. Formula

Take the measures \(\mu_+,\mu_-\) of BOUNDARY, respectively on e
read from the start and f read backwards from the end. Write
\(F_a(z)=(3^a z+a)/2\) on trits for \(a=0,1\). Use an additional
independent probability Haar trit z for the start. Write \(z_i\)
for its forward images following e, \(z_0=z\), and \(z_{\rm end}\)
for the limiting trit coded by f as in BOUNDARY.

For each trit y let \(D_L(y)\) be the largest multiplier \(3^b2^{-j}\)
of any legal inverse word of length \(j\le L\) from y, including
the empty word. The legality of each candidate is just its terminal
residue test. This test on the trits of a positive integer is
equivalent to the existence of that positive ordinary inverse.
Define
\[
 \begin{split}
 A_L(e,z)&=\max_{0\le i\le L}D_L(z_i)\,3^{-S_i(e)},&
 A&=\lim_{L\to\infty} A_L,\\
 B_L(f)&=D_L(z_{\rm end}),&
 B&=\lim_{L\to\infty} B_L .
 \end{split}
\]
Both limits are at least 1. We allow infinity, whose reciprocal is
zero. Put \(d\Pi=d\mu_+(e)\,dm_3(z)\,d\mu_-(f)\) and
\(c_\sigma=(2\pi\alpha(1-\alpha))^{-1/2}\). The proposed formula is
\[
 \boxed{\displaystyle
 {\cal P}(x)=c_\sigma\sum_{d\in\mathbb Z-x} z_*^{-d}
      \int 1_{\{e_1=1\}}\min\{A^{-1},\,3^d B^{-1}\}\,d\Pi .}   \tag{2}
\]
The first letter of e is numbered 1. No primality test on the
starting trit is imposed. The two random quantities have different
roles. A compares against alternative ancestors of the initial
path, while B is an inverse gain at the far endpoint.

For convergence, \(A\ge3^{-\inf S_i(e)}\) by the empty word,
and \(B\ge3^{-\inf(-S_i(f))}\) by the actual reversed suffixes.
These give
\[
      \int A^{-\gamma}\,d\mu_+\,dm_3<\infty,\qquad
      \int B^{-\gamma}\,d\mu_-<\infty\qquad(\gamma>0),           \tag{3}
\]
since both lower-height tails of the measures have at most polynomial
growth by BOUNDARY. For fixed finite A and B, the summand in
(2), before integration, is
\[
 A^{-(1-\theta)}B^{-\theta}\,
 \psi(d-\log_3(B/A)),\qquad
 \psi(y)=\min\{3^{-\theta y},3^{(1-\theta)y}\}.                  \tag{4}
\]
The periodization of \(\psi\) is bounded and continuous.
Equations (3)–(4) justify summation, integration and continuity.
If A or B is infinite take the entire expression as zero.

## 2. Truncating ordinary starts

For the moment write \(t=x/M\) for an actual source ratio.
The normalized weight of x on the left of (1) is exactly
\(t^{-2}/Q(n)\) with \(Q(n)=M\rho^n(n+1)^{-3/2}\).
We may restrict to a compact interval \(1<t\le C\) and
\(|d_n|=|Q_n(x)-\alpha n|\le D\), losing arbitrarily little in
upper limiting weight by increasing C and then D. We spell out
the uniform bounds used here.

Avoidance requires survival above M for the entire prefix through
n. For \(jM\le x<(j+1)M\) this forces every prefix log multiplier
in base three above \(-\log_3(2(j+1))\), by the small correction
bound for paths above M. The block comparison (40)–(41) and tail
estimate of paper 176 §5.5 give
\[
 \limsup\sum_{\substack{x>CM,\ x\ {\rm odd}\\\tau(x)>n}}
       \frac{t^{-2}}{Q(n)}
          \ \ll\ \sum_{j\ge\lfloor C\rfloor}
                  j^{-2}(1+\log(j+1))(j+1)^\theta .              \tag{5}
\]
In detail, use those interval comparisons up to
\(J=\lceil C e^{K(s+1)}\rceil\) for the fixed sufficiently large
K in the paper. Their summed discrepancy is \(o(1)\) for each
fixed C after shrinking c. For larger j the bound using k letters
is \(O(\rho^{-s}(1+\log J)J^{\theta-1})\), absorbed into (5)
by choosing K with strict slack. If \(s=0\) use the k-letter
bound directly on the entire tail.

On the compact interval choose \(U>\log_3(2C)+1\), forcing
\(\min S_i>-U\). The positive tail \(d_n>D\) costs
\(O_{C,U}((1+D)z_*^{-D})+o(1)\). Indeed apply the terminal
count argument in AVOIDANCE §2, with a fixed initial padding
height exceeding U, summing the centered kernel times the geometric
weight over \(d_n>D\). The negative tail is absent for \(D>U\).

## 3. The finite comparison and the last exit

On the truncated ensemble with a specified r and \({\cal W}_n\)
of BOUNDARY, take \(A_L,B_L\) from the actual source trits, letters
and terminal trits. The event
\[
             t>\max\{A_L,\ 3^{-d_n}B_L\}                        \tag{6}
\]
is necessary for avoidance up to an error of vanishing normalized
mass for each fixed L. Indeed if a represented inverse score is
strictly greater than t by any fixed margin, the corresponding
positive ancestor is at most M for large M, by the affine formula.
For the terminal test we use \(y=T^n x=3^{d_n}(x+O_U(n))\).
For the initial test the analogous estimate has bounded length.
There are finitely many possible threshold values for each L
and r, so the total mass of the vanishing boundary strips tends
to zero by BOUNDARY (2) or by approximating with fixed-width strips.
The same argument below permits a violation of the threshold by
\(o(1)\) in the other direction.

We show that passing (6) is also sufficient outside a mass
tending to zero as L grows, in the iterated upper limit. Let
\(w\le M\) be the last state at or below M on a positive path
from the floor to y if \(y\in{\cal D}_M\). If \(y\le M\) the
terminal empty test suffices, up to the same boundary strip.
Otherwise the last exit has length j with \(2M/3-O(1)<w\le M\).
All subsequent states through y exceed M. For any fixed R,
if \(j\le n+R\) its word is bounded in the sense of LOCAL (1)
for a constant depending only on C, U and D. This follows from
the correction \(1+O((n+R)/M)\) along that word and
\(y\asymp M\). Its score satisfies
\[
                3^{S_j(w)-d_n}
                    =\frac{x+V({\rm actual})}{w+V({\rm exit})}
                    \ge t-o(1).                                \tag{7}
\]
Therefore the localization lemma and (6) suffice for such j.

Here it is necessary to justify discarding **all** last exits
longer than \(n+R\), including arbitrarily late returns. We may
first discard the actual paths with \(V>C'\) for large fixed
\(C'\), as in LOCAL §1. Each endpoint then has at most
\(O_{C'}(1)\) sources at the fixed r. Among sources satisfying (6),
we can require the actual path to stay above M through n, up to
an additional error tending to zero as L grows. In fact a failure
at some date \(i\le n\) gives the actual suffix as a witness
from \(X_i\le M\) with score \(3^{-S_i(x)}\ge t\).
For this assertion its relative lower barrier and terminal height
are bounded: \(S_i(x)\le0\) by \(x>M\) and positivity of the
correction, while \(S_i(x)>-U\) and \(|d_n|\le D\).
Use LOCAL with \(R=0\) on these witnesses and the same boundary
strip estimate.

We may further require that the actual y visits the floor within
the next fixed J steps. The normalized mass lost is \(O(\rho^J)\)
by the floor upper estimate of paper 176 (37) at \(n+J\),
using a smaller window constant c than there. Here and below
a fixed extra shift fits the window for all sufficiently large k.
Now any long last exit w can reach at most J such distinct endpoints
before returning to the floor, since the first one returns within
J steps. And the number of w is \(O(Q(n+R))\), by counting their
odd successors as in AVOIDANCE §3. The upper limiting mass is
\(O_{C'}(J\rho^R)\). Choose \(C'\), then J, then R sufficiently
large, and finally L. This proves the sufficiency assertion.
In particular the finite comparison does not tacitly discard
the possibility of an infinite trajectory.

## 4. Passage to the phase

Along any sequence take a subsequence with \(\alpha n\bmod1\)
converging to a phase x on the circle. We may use real representatives
of these phases converging to a fixed representative of x, so that
each relevant \(d_n\) tends to \(d\in\mathbb Z-x\). Take C fixed,
choose U as in §2 avoiding the countably many exceptional barrier
levels of BOUNDARY for all these d, and choose the truncation D off
the limiting lattice. If \(U+d<0\) there are no corresponding
surviving words.

Apply (3) of BOUNDARY with the odd-first restriction and (6).
The tests involving terminal trits are covered by the final
paragraph of that note. Integrating \(t^{-2}\) on \((1,C]\)
first gives
\[
                   \big(\min(A_L^{-1},3^d B_L^{-1})-1/C\big)_+ .
\]
On the resulting finite measure space pass to the decreasing
limit as L tends to infinity, using §3. The barrier indicators can
then be omitted since a nonzero integrand forces both lower
barriers by the inequalities preceding (3). This also assigns
zero to any omitted lattice point with \(U+d<0\).
Let D and C tend to infinity using §2 and monotone convergence
in (2). This proves (1) on the chosen subsequence. Continuity
of (2) and compactness of the circle give the asserted uniformity.

## 5. Why the phase cannot become constant

We justify a property beyond the distributional convergence used
in (1). Each of A and B is **attained at a finite depth almost
everywhere on its finite locus**. In particular it then takes
values in the countable multiplicative group generated by 2 and 3.

Use a sequence \(n=k,\ M=2^k\) with \(d_n\) tending to a fixed
finite d. For example take \(r=\lceil\alpha n\rceil\) along
a convergent subsequence. Work on the finite restrictions of
\(\Pi\) in BOUNDARY (3) with a generic U, and any fixed positive
length compact interval of t. We do not require \(e_1=1\) for
this argument. Fix \(D'>1\). Compare depths \(L'>L\), both fixed
before taking the limit in n.

* If \(B_{L'}>B_L\) and \(B_{L'}\le D'\), a maximizing terminal
  word has length \(>L\) and \(\le L'\). Every forward prefix
  has multiplier at least one, since deleting a contracting prefix
  would improve the maximum. It is a bounded witness with a fixed
  parameter, independent of \(L'\). For large n its length is
  below \(n/2\).
* If \(A_{L'}>A_L\) and \(A_{L'}\le D'\), take the maximizing
  pair \(i,a\le L'\) in LOCAL (2). Again the alternative word
  has every forward prefix multiplier at least one. Append the
  actual suffix from date i. Each subsequent partial multiplier
  is \(A_{L'}3^{S_j(x)}\) at the corresponding actual date j,
  so is bounded below by \(3^{-U}\). The full exponent is bounded
  in terms of \(D',d\). This witness has length \(n-i+a\)
  in \((n/2,n+L']\) eventually. It has no initial representation
  at depth L, since its score strictly exceeds \(A_L\).

For each pair of fixed depths use BOUNDARY (3) to transfer these
events, which have finite trit precision. LOCAL gives upper
bounds tending to zero with L **uniformly over fixed \(L'>L\)**.
For the second case this uses precisely the independence from R
of the upper limiting bound. On \(A\le D'\), failure of attainment
implies \(A_{L'}>A_L\) for all sufficiently large \(L'\) at each
fixed L. Fatou's lemma as \(L'\to\infty\), followed by \(L\to\infty\),
gives a null event. The same argument works for B. Increase \(D'\)
and U along countable sequences exhausting their ranges. Both
measures have nonzero mass on bounded-minimum sets, so the product
assertion implies the corresponding individual assertions.

Let \(\nu\) be the finite measure on the circle obtained by sending
the weight \(1_{\{e_1=1\}} A^{-(1-\theta)}B^{-\theta}d\Pi\)
on the finite loci to \(\log_3(B/A)\bmod1\). It is nonzero by
(1) and the lower bound of AVOIDANCE, and by attainment it is
purely atomic. Formula (4) expresses the phase as a translate
average of a periodization. At any integer frequency l the
Fourier transform of \(\psi\) is
\[
  \frac1{(1-\theta)\log3-2\pi i l}
       +\frac1{\theta\log3+2\pi i l}\ne0 .
\]
A constant phase would force all nonzero Fourier coefficients
of \(\nu\) to vanish, impossible for a nonzero finite atomic
measure. Positivity follows from (4). Finally
\(P_{n+1}=H_n-H_{n+1}\); the asserted difference of phases follows,
is positive by the uniform lower bound on that atom and density
of the irrational rotation, and is nonconstant since
\(1-\rho e^{2\pi i l\alpha}\ne0\) for all l.

## Scope

The formula is a limit expression in terms of two independent
boundary laws, not a numerically evaluated coefficient. Uniformity
does not extend here to proportional excess time, to a single
specified source, or to an arbitrary enlarged set of orbits.
