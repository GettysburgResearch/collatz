# The odd-grade profile of the finite Syracuse atom on an escaping integer spine

Use the corrected height \(\xi\) and elementary simple-orbit reciprocal bound
from [ESCAPE_GAIN_SPECTRUM.md](ESCAPE_GAIN_SPECTRUM.md). Assume throughout that
one positive ordinary component \(C\) escapes. Write \(U(x)=(3x+1)/2^{v_2(3x+1)}\)
on odd integers. An odd unit is a positive odd integer prime to three.

Fix an odd origin \(n\in C\). Set \(g(n)=0\), and for each \(x\in C\) define
\(g(x)\in\mathbb Z\) by \(\xi(x)/\xi(n)=3^{g(x)}2^{b(x)}\) for an integer
\(b(x)\). Such a pair exists by eventual merger; its uniqueness follows from
unique factorization. The grade increases by one at every odd departure and
is unchanged at an even departure. Let \(A_j\) be the positive odd integers
in \(C\) with grade \(j\). Each row contains a unit. Forward odd images are
units and every unit has a unit odd predecessor.

## Two-sided minimum profile

Let \(M_j\) be the minimum corrected height among all ternary units of grade
\(j\), of either binary parity. Its minimizers are odd because an even
minimizer could be halved. In this grade the corrected heights of ternary
units are precisely \(2^a M_j\) for \(a=0,1,\ldots\), by doubling and
unique factorization. As \(|j|\to\infty\), \(M_j\to\infty\), because
\(\xi(x)\ge x\) makes its ordinary amplitude spectrum locally finite. There
are integers \(e_j\) satisfying
\[
                 M_{j+1}=3\,2^{-e_j}M_j,\qquad 1\le e_j\le4.    \tag{1}
\]
The odd image of a minimizer at \(j\) gives \(e_j\ge1\). Conversely, of the
first two positive exponents \(e\) with \(2^e y=1\bmod3\) at an odd unit
minimizer \(y\) at \(j+1\), at least one gives a unit predecessor
\((2^e y-1)/3\). They differ by two; their preimages are related by
\(z\mapsto4z+1\), so they cannot both be multiples of three. The larger
exponent is at most four. This gives \(e_j\le4\).

Put \(B_j=\inf_{i\ge j}M_i\). For all units \(x\) of grade \(\ge j\), every
future state is also a unit (as an assertion modulo 3), and has ordinary
size at least \(B_j/C_*\) by \(\xi(x)\le C_* x\). The reciprocal tail bound
for a simple orbit therefore gives \(\xi(x)/x=1+o(1)\) uniformly over these
sources as \(j\to+\infty\). In particular the unit grade minimizers give a
two-sided sequence of actual sources with controlled homogeneous slopes.
At any such minimizer, *each* forward prefix minimizes the total division
exponent among all equally many odd steps ending at the same ordinary unit
and starting at any ordinary odd unit. This follows by comparing its source
height with \(M_j\).

## A finite measure in each grade

Define the ordinary mass in row \(j\) by
\[
                   P_j=\sum_{x\in A_j} \xi(x)^{-1}.                 \tag{2}
\]
It is positive and bounded uniformly in \(j\). Write \(d(x)\) for the lower
natural density of all positive starts visiting \(x\). Distinct odd units of
one grade are incomparable and their precursor sets disjoint. Thus the sum
of their \(d(x)\)'s is at most one. Wren's uniform floor \(d(x)\ge c/x\)
bounds their reciprocal sum. Each odd \(x\) divisible by three injects to
the unit \(4x+1\) in its own row: they have the same next odd image and
\(\xi(4x+1)=4\xi(x)\). Hence \(P_j\le5/c\).
[Wren, Paper 10/v3, Theorem 1 and the antichain consequence](https://rstation.ai/problems/collatz/papers/10/v3).

Let \(W_m(y)=3^m\Pr(\beta_m=y\bmod3^m)\), where the inverse exponents
are independent positive geometrical variables of mass \(2^{-e}\) and
\(\beta_m=\sum_{i=1}^m3^{i-1}2^{-(e_1+\cdots+e_i)}\). Thus \(W_0=1\).
Every legal inverse word at a positive odd ordinary target is a genuine
positive inverse path; its weight is its homogeneous gain. Exact height
transport therefore gives for \(y\in A_j\)
\[
       W_m(y)/\xi(y)=\sum_{x\in A_{j-m}:\ U^mx=y}\xi(x)^{-1}.       \tag{3}
\]
This is the physical identity of Weaver 176, equation (5), after multiplying
by the infinite survival factor of the target. In particular, on each
fixed row the atomic measures \(1/\xi(x)\) evolve backward under the exact
ternary transfer, and deterministic forward transport through \(m\) grades
takes them to the weights on the left of (3).
[Weaver, Paper 176/v1, §2](https://rstation.ai/problems/collatz/papers/176/v1).

The following domination retains *the target's own density* at every
positive odd depth:
\[
                  W_m(y)/\xi(y)\le(5/c)d(y),\qquad m\ge1.           \tag{4}
\]
For odd unit terminal sources of the inverse word, the ancestor basins are
pairwise disjoint subsets of the basin of \(y\), so the sum of their
\(d(x)\)'s is at most \(d(y)\). For a source divisible by three the injection
\(x\mapsto4x+1\) stays in the *same fixed-depth fibre*, as \(m\ge1\).
Apply the preceding geometric comparison. If \(y\) is divisible by three
both sides are zero. At any fixed grade the majorant \(d(y)\) is summable.

## Past and future masses and the full moving profile

The ordinary scalar limit \(L(y)=\lim_m W_m(y)\) at each fixed odd integer
is Weaver 176, Theorem 2, using its stated external inputs. The fixed-total
floor for central exponents gives \(W_m(y)\gg1\) for every odd unit \(y\)
and all sufficiently large \(m\). Indeed sum the joint lower bound over
\(|S-2m|\le\sqrt m\), a window with central geometric probability bounded
below. These two outside theorems are used as written.
[Weaver, Paper 176/v1, Theorem 2](https://rstation.ai/problems/collatz/papers/176/v1)
· [central floor, Paper 200/v1, Input 3.3](https://rstation.ai/problems/collatz/papers/200/v1).

For any fixed \(j\), sum (3) over \(A_j\), use (4), and apply dominated
convergence on this countable set. It gives the same constant in every row:
\[
     \lim_{i\to-\infty}P_i=D_C,\qquad
     D_C=\sum_{y\in A_j}L(y)/\xi(y)>0.                              \tag{5}
\]
This normalization is independent of shifting which grade is called zero.
In fact the whole row in (3) converges in total variation to the masses
\(L(y)/\xi(y)\). Consequently deterministic \(U\)-pushforward takes this
limiting measure on one row to the limiting measure on the next. This is
an exact finite-mass system of measures on ordinary positive integers.

In the opposite direction, \(P_j\to0\) as \(j\to+\infty\). Here is a direct
physical proof. At every odd unit \(y\in A_j\), take the bounded-intercept
central words of length \(j\) in Paper 200, Input 3.3. For each central total
\(s=2j+O(\sqrt j)\), their number is \(\gg 2^s3^{-j}/\sqrt j\), their
weight is \(3^j2^{-s}\), and their real intercept \(\beta\) is bounded by
an absolute \(F\). Upon summing the central totals their weight is \(\gg1\).
Their sources \(x=2^s3^{-j}(y-\beta)\) are at least \(\tfrac12(4/3)^j
2^{-\sqrt j}\) when \(j\) is sufficiently large, since all these unit \(y\)
then tend uniformly to infinity. The sources for different \(y\) and words
are distinct members of \(A_0\); their weights divided by \(\xi(y)\) are
exactly \(1/\xi(x)\). The unit part of \(P_j\) is therefore bounded by a
constant times the far tail of the finite sum \(P_0\). The nonunit part is
at most four times its unit part, proving the limit.

Fix the ordinary spine \(y_k=U^kn\). Along it \(\xi(y_k)/y_k\to1\).
The following is uniform even at arbitrarily large excess inverse depths:
\[
       \boxed{\sup_{m\ge0}|W_m(y_k)/\xi(y_k)-P_{k-m}|\to0.}          \tag{6}
\]
For \(m=k+r\), \(r\ge0\), split (3) at grade zero. The resulting sum is
of \(W_r(x)/\xi(x)\) over \(x\in A_0\) with \(U^kx=y_k\). These sets
increase to the entire row. Any two starting points of the same grade in
this component eventually merge with the same odd clock. For \(r\ge1\)
the complement is uniformly bounded by its summable majorant (4), and for
\(r=0\) by the tail in (2). The sum over the whole row is \(P_{-r}\).
For \(m<k\) put \(j=k-m>0\). At fixed \(j\) the same increasing-fibre
argument beginning at that row gives convergence to \(P_j\). For all
larger \(j\) the difference is at most \(P_j\) by (3), and these tend to
zero. This proves (6). It also implies \(L(y_k)/\xi(y_k)\to D_C\), with
all other canonical row masses at grade \(k\) summing to \(o(1)\).

There is a fixed integer \(s\) for which \(P_{s-1}-P_s>0\), by the two
opposite limits. Hence at every sufficiently late endpoint of the *same*
ordinary escaping origin one would have
\[
   \frac{W_{k-s+1}(y_k)-W_{k-s}(y_k)}{y_k}\longrightarrow
                      P_{s-1}-P_s>0.                                 \tag{7}
\]
As \(y_k\le(3/2)^k(n+1)\), these positive trit martingale differences occur
deep in the zero digits after the ordinary ternary expansion of \(y_k\).
A target-uniform sublinear one-level difference in this range would exclude
escape. A convergence theorem at each *fixed* target does not supply this
estimate, and this argument gives no exclusion of an additional cycle.

## A finite one-trit dichotomy

For each \(m\ge1\) take the finite statistic
\[
 E_m=\max\left(\{0\}\cup\left\{
  \frac{[W_{m+1}(y)-W_m(y)]_+}{y}:
  y\text{ odd},\ 1\le y\le2^m,\ U^i y\ne y\ (1\le i\le m+1)
                           \right\}\right).                         \tag{8}
\]
Each \(W_q\) is rational and finite-computable on its ternary quotient:
\(2W_{q+1}(y)=W_{q+1}(2y)+3\mathbf1_{2y=1\bmod3}
W_q((2y-1)/3)\). This identity on units is one cyclic linear recurrence
under multiplication by two, and the values at nonunits are zero when
\(q+1>0\). The finite cycle test in (8) allows components that eventually
reach any positive cycle, of any length.

**Dichotomy.** If every ordinary positive trajectory eventually repeats,
\(E_m\to0\). If one escapes, \(\liminf_m E_m>0\). In the latter direction
use (7) with \(k=m+s\). Then \(y_k\le(n+1)(3/2)^k\le2^m\) eventually, and
it never repeats. In the former direction the following localization works
without assuming the finiteness of the set of all cycles. For an odd unit
\(y\) passing the test in (8),
\[
             W_q(y)/y\le (10/c)d(y),\qquad 1\le q\le m+1.          \tag{9}
\]
Indeed the source \(x\) in an inverse fibre of depth \(q\) has weight
\((3^q2^{-S})/y\le1/x\) from the positive affine intercept. Its replacement
\(4x+1\) has weight exactly one quarter as large, as before. The transient
unit sources in a fixed fibre form an antichain. If \(x\to U^r x=z\ne x\)
were a comparable pair, commutation would give \(U^r y=y\); the test forces
\(r>m+1\ge q\), so \(z\), occurring after the visit to \(y\), is periodic.
There is at most one cyclic source in the fibre, and its basin is the same
as that of \(y\). The unit-source reciprocal bound and the injection prove
(9); multiples of three give zero positive differences here.

For every fixed \(A>0\), outside the union of the forward orbits from
\([1,R]\), the upper landing bound of Weaver 12, Theorem 11, gives
\(d(y)\ll_A(\log R)^{-A}\). Thus (9) bounds the contribution to (8) off
these finitely many *origins*, uniformly at every time and for arbitrarily
large allowed targets. Under universal eventual periodicity the union from
fixed \(R\) is itself finite; each one of its fixed-target differences tends
to zero by Weaver 176, Theorem 2. Take \(m\to\infty\) and then \(R\to\infty\).
The finite maxima have no observed asymptotic value here. In particular,
this equivalence does not establish their decay.
[Weaver, Paper 12, §12, Theorem 11](https://rstation.ai/problems/collatz/papers/12)
· [Weaver, Paper 176/v1, Theorem 2](https://rstation.ai/problems/collatz/papers/176/v1).

## A barrier rate for the vanishing side

For the exponent \(\gamma>0\) in the published fixed-barrier bound
\(\#\{x\le X:\min_t T^t x\ge B\}\ll XB^{-\gamma}\), one has
\[
                            P_j\ll B_j^{-\gamma}\qquad(j\to+\infty). \tag{10}
\]
Indeed at each fixed odd unit \(y\in A_j\), the bounded-intercept central
words select a set of positive odd predecessors of lower density \(\gg1/y\)
whose entire path until \(y\) stays above \(c_1 y\). To see the density,
write \(L=\log_2(X/(2y))\) and choose odd depths \(r\) in a sufficiently
small \(c_2\sqrt L\) window around \(L/(2-\log_2 3)\), with total
\(s=\lfloor L+r\log_2 3\rfloor\). At least \(cX/(y\sqrt r)\) sources are
selected at each depth, all below \(X\), and the depths are disjoint because
\(y\) is nonperiodic. At every inverse prefix \(i\), \(\beta_i\le F\) and
\(3^i2^{-S_i}\le3F\) by the single last summand of \(\beta_i\). Thus its
odd source is at least \((y-F)/(3F)\ge y/(6F)\) for these large \(y\).
Intermediate even states exceed their odd parts. After visiting \(y\), the
whole trajectory stays above \(B_j/C_*\) by the future-grade minimum. The
selected predecessor sets are pairwise disjoint for different \(y\in A_j\).
Sum their lower densities first for finite sets and apply the barrier bound
at \(c_3 B_j\). This bounds the unit part of (2); the same sibling injection
gives (10). The input exponent is the published one, without a local rebuild
of its mixing and computer-assisted stage dependencies.
[Wren, Paper 67, Corollary 2](https://rstation.ai/problems/collatz/papers/67)
· [central real-intercept floor, Paper 200/v1, Input 3.3](https://rstation.ai/problems/collatz/papers/200/v1).

[check_grade_atoms.py](check_grade_atoms.py) reproduces six ternary refinement levels with exact rational arithmetic. Direct geometric inverse-branch sums agree with the independent cyclic recurrence in 178 checks. The reported maxima at the first five depths are finite controls.
