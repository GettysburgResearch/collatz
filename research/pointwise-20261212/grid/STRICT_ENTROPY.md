# The logarithmic entropy loss at every strict ternary fibre

**Proposed written theorem, source-qualified.**
Use [STRICT_WINDOWS](STRICT_WINDOWS.md) with its inputs. At each
ternary unit y, the closed set of real marks has Lebesgue measure
zero and Hausdorff dimension one. Here we quantify the loss at a
single resolution, uniformly in y, both on the entire set and for
the natural measure.

For an outermost-first word w on
\(F_0(x)=x/2,\ F_1(x)=(3x+1)/2\), write
\[
 F_w(v)=B_w+A_wv,\qquad
 A_w=3^q 2^{-t},\qquad D_w=22t-35q
\]
at length t and grade q. Use the strict words, meaning positive
D at every nonempty prefix, and require legality
\((y-B_w)/A_w\in\mathbb Z_3\).
Let \(K_y\) be the closure of all their real marks \(B_w\),
including zero. At fixed t and q let \(U_y(t,q)\) be the measure
on these marks with weight \(A_w\) each. Let \(\mu_y\) be the
weak limit as t grows of the sum over q, as in STRICT_WINDOWS.

For \(0<r<1/4\) put \(J=\log_2(1/r)\). Uniformly over
\(y\in\mathbb Z_3^\times\),
\[
 \boxed{\displaystyle
   |(K_y)_r|\asymp J^{-1/2},\qquad
   \int_{\mathbb R}
       \left(\frac{\mu_y([z-r,z+r])}r\right)^p dz
          \asymp_p J^{(p-1)/2}\qquad (0<p<\infty).}               \tag{1}
\]
Here the first quantity is the length of the open r-neighborhood.
The upper bound for it includes **all** finite strict words,
regardless of whether they have any continuation with a positive
grade. The constants in the second assertion can depend on p.

In particular normalize \(\mu_y\) to a probability, and quantize
into intervals of length r on any translate of that mesh.
For every fixed Rényi order \(0\le p<\infty\), including Shannon
entropy in bits at order one, the entropy is
\[
                  \boxed{ J-\tfrac12\log_2 J+O_p(1). }            \tag{2}
\]
At order zero this counts mesh cells with positive probability.
For a nonunit y the strict measure has mass zero and \(K_y=\{0\}\).

The order in (1) is related to
[PR 229, SHARP](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/SHARP.md)
and [PR 230, ordinary correction fibres](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md).
Those results use a first-arrival or ordinary positive root and
a normalization by its real height or a log correction variable.
For an arbitrary ternary y we can lift any finite number of its
trits to a positive integer Y. But Y can be arbitrarily large,
and multiplying a normalized neighborhood bound by Y would lose
uniformity even on marks inside a fixed bounded interval.

## 1. Two estimates on one strict row

We record the following consequences of
[PR 231, TERNARY_TRACE §1, (3)–(4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).
Write \(u_y(t,q)=U_y(t,q)(\mathbb R)\).
For every fixed L we have
\[
  u_y(t,q)\ll_L\frac1{\sqrt{1+t}}
          \left(1+\frac{|q-t/2|}{\sqrt{1+t}}\right)^{-L},
  \qquad \sum_q u_y(t,q)\ll1 .                                  \tag{3}
\]
Indeed the mass is the convolution in both indices of the fair
binomial rows with a signed array of uniformly bounded absolute
moments of all orders in the time index. For shifts \((a,b)\)
with \(a\le t/2\), use the binomial bound with polynomial tails
at the shifted indices and
\(|q-t/2|\le|q-b-(t-a)/2|+a\). The resulting extra factor is
at most \((1+a)^L\). For \(a>t/2\) just use arbitrary decay of
the sum of the absolute coefficients. This proves (3).

For the second estimate take a positive lift Y, sufficiently
large to exceed \(2C_0+10\), where \(C_0\) is the strict
intercept bound in STRICT_WINDOWS. Use as many trits as needed
for the finite lengths under consideration. At fixed t and q
our legal words then correspond to positive integer sources
\[
             x=(Y-B_w)/A_w
\]
with \(T^t x=Y\) and the indicated grade and suffix tests
for the parity shortcut T. Integrality of the final value
forces all parities by peeling, as in STRICT_WINDOWS.

There is a fixed small \(\epsilon>0\) with the following property.
Let \(m=\lfloor\epsilon t\rfloor\) and mark any set E of residues
modulo \(2^m\), using the same E for all q. Uniformly in the lift,
\[
       \sum_q\ \sum_{\substack{w\ \mathrm{strict,legal}\\
                 |w|=t,\ \#1(w)=q\\ x\bmod2^m\in E}} A_w
         \ll \frac{|E|}{2^m}+O((1+t)^{-3}).                        \tag{4}
\]
Here and below the word tests refer to y.

To prove this discard \(q>0.54t\) by (3). In one residue the
first m chronological parities have a fixed grade P and the
state after m is in a fixed class modulo \(3^P\), injectively
as a function of x on the residue. Put \(s=t-m,\ h=q-P\).
Skip negative h. We may assume \(h\le0.55s\) by taking
\(\epsilon\) sufficiently small. The remaining word must be
strict at length s and grade h, ending at Y. All such sources
at this restart lie in a positive integer interval of length
\[
     H\asymp R=2^s3^{-h},\qquad
          \log_2 H=s-\gamma h+O(1),\quad \gamma=\log_2 3 ,
\]
by the strict mark bound. We may take the integer hull of
\([(Y-C_0)R,YR]\), enlarged by one at each end.

Apply [PR 225, translated progression law (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
with error \(O(t^{-6})\). It applies since \(\log H\gg t\)
and we fix \(\epsilon\) small enough that \(3^P\le H^{c_6}\)
for its small exponent, reducing that exponent below one if
needed. The test is a function of the exact state and grade
at date \(d=\lfloor(\log_2 H)/4\rfloor\).
Indeed these give the endpoint, total grade and all suffixes
of length at most \(s-d\). On the required grade the longer
suffixes pass automatically, since
\[
     h< (22/35)(s-d),\qquad s-d\ge(3s+\gamma h)/4-O(1)
\]
for large s by \(h\le0.55s\).
The count in the indicated progression is consequently at most
\[
         C 3^{-P} \big(R\,u_y(s,h)+H t^{-6}\big).
\]
Multiply by \(A_w=2^{-m}3^P/R\). Summing over q at fixed
residue costs \(O(2^{-m})\) by (3), proving (4).

## 2. Shortening at fixed grade

Fix a sufficiently large absolute C, specified below, and let
\[
                 I_w=[B_w-C A_w,B_w+C A_w].
\]
For an integer N consider at each positive grade q the union
of the intervals for strict legal words of length at most N.
We claim, uniformly in the root and N,
\[
           \sum_{q\ge1}\left|\bigcup_{\substack{w\ \mathrm{strict,legal}\\
                     |w|\le N,\ \#1(w)=q}} I_w\right|\ll_C\sqrt N .
                                                                      \tag{5}
\]
This is the shortening idea of SHARP §3 applied at full mark
scale. Use one common lift Y as above for the whole list.

At a covered point for q take a shortest representing word w.
We can pay the whole length of the intervals with \(q>0.54t\)
at cost \(O_C(1)\) by (3), and likewise the bounded small times.
For any other representative with source x the following
event must fail at \(m=\lfloor\epsilon t\rfloor\):
\[
                T^m(x)=T^m(x+1),\qquad
                Q_m(x)=Q_m(x+1).
\]
In fact if x is even use \(v=x\) directly. If x is odd and this
event holds use \(v=x+1\). The even v leads to the same Y in t
steps with the same grade. Thus \(v/2\) gives a shorter word at
the same grade. This word is strict. Its suffixes of length at
most \(t-m\) are unchanged. All longer suffixes pass since
\(q\le0.54t<(22/35)(t-m)\). Its slope is \(2A_w\) and its mark
is \(B_w-(v-x)A_w\), so its interval contains \(I_w\) for
\(C\ge1\), contradicting minimality.

Failure is a residue test modulo \(2^m\): at equal grades the
difference of terminal states is unchanged on adding a multiple
of \(2^m\) to both starts. Its fraction under the uniform law is
\(O((1+m)^{-1/2})\) by the scalar counted-fusion estimate of
[PR 222, Mixed affine families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md),
with its inputs. Use (4) and sum the lengths over t. This proves
(5).

## 3. A second score selects many grades

Every point of \(K_y\) is the mark of an infinite word whose
every prefix is strict and legal. Indeed a finite word can be
extended by zeros. Take a diagonal subsequence of such
extensions for a convergent sequence of marks. The strict
prefix bound gives uniform convergence of the real series on
these words. This also works when the limiting word has only
finitely many ones.

Fix a rational \(\alpha\), for instance \(63/100\), with
\[
                      22/35<\alpha<1/\gamma .
\]
At outer prefix length t and grade \(q_t\) the second score
\(D'_t=\alpha t-q_t\) is at least \((\alpha-22/35)t\).
For each positive integer
\(l\le (\alpha-22/35)J/4\), take the **last** t with
\(D'_t\le l\). These choices give distinct dates since
\(D'_t>l-\alpha\). They have \(t\le J/4\) and every
nonempty prefix of the continuation has positive second score.
Thus its real mark is at most a constant \(C_1\) depending
only on \(\alpha\), by the geometric slope bound
\((3^\alpha/2)^i\). At a point z within r of the original
mark all these prefixes w have
\[
             |z-B_w|\le r+C_1 A_w\le(1+C_1)A_w ,
\]
since \(A_w\ge 2^{-t}\). Fix \(C=1+C_1\) in §2.

For clarity we justify that this supplies \(\gg J\) **different
grades** outside an exponentially small set of z. Write
\(N=\lfloor J/4\rfloor\), and fix \(c_1>0\) small enough that
there are at least \(c_1 N\) selected dates for large N.
Choose a large fixed integer L. Call a date long if its last
L outer bits through that date are zero. Among selected dates
which are not long, at most \(L+1\) have any one grade:
after the last 1 that grade can persist for fewer than L zeros,
and the same bound holds before the first 1.

If at least \(c_1 N/2\) selected dates are long, we isolate
an atypical binary word in the *initial chronological* bits
of some selected prefix. Here are full details of the block
choice. Put \(c_0=1-22\gamma/35>0\).
Discard dates below \(c_1N/8\). Partition the remaining dates
into consecutive blocks of length
\(b=\lfloor c_0 c_1 N/100\rfloor\), with a shorter last block
allowed. Some block has at least \(c_2 b\) long selected dates
for an absolute \(c_2>0\) independent of L. Take t the last
of these dates. All these L-runs are seen in the last \(2b\)
outer bits of this prefix for large N, since \(L\le b\).
At least \(c_2 b\) distinct L-windows there are all zero.

For fair bits this last event costs \(O(e^{-c_3 b})\) with
a fixed \(c_3>0\) when L is fixed sufficiently large.
Indeed split the starting positions into their classes modulo L.
In each class the windows are disjoint, so the count is binomial
with success probability \(2^{-L}\). Use the exponential upper
tail and a union bound over L, choosing \(2^{-L}<c_2/10\).
Reversal preserves the test. At each possible t and q the
sources x for those words lie in an interval of length
\(C_0/A_w\) with \(1/A_w\ge 2^{c_0 t}\gg2^{2b}\).
Uniform parity periods of length \(2^{2b}\) bound their count
by \(O(e^{-c_3 b}/A_w)\), enlarging to complete periods.
Consequently the total length of \(I_w\) at all these
possibilities is \(O(N^2 e^{-c_3 b})\).

Outside this exception a positive multiple of N selected times
are not long. They supply \(\gg N\) grades even after omitting
zero. For every z in the neighborhood outside the exception,
the indicator sum for the unions in (5) is therefore
\(\gg N\). Integration proves
\[
                        |(K_y)_r|\ll J^{-1/2}.                    \tag{6}
\]

## 4. Moment upper bounds and the matching orders

For the upper bound when \(p>1\) use the last score cut of
STRICT_WINDOWS §§2–3 with \(B=22+\lceil35\log_3(1/r)\rceil\).
At each possible cut length l the condition
\(B-22<D_w\le B\) specifies at most one grade q.
These prefixes have \(A_w\le r\), and the remaining word is
strict. Consequently for a fixed large C the density
\(\mu_y([z-r,z+r])/r\) is bounded above by
\[
       C \sum_{l\ge0} f_l(z),\qquad
       f_l(z)=\frac1r
          U_y(l,q)\big([z-Cr,z+Cr]\big),                          \tag{7}
\]
with zero where the grade does not exist. Indeed one can use the
open interval of radius \(2r\) first, then weak convergence.
The uncut terms with final score at most B vanish in total
mass by STRICT_WINDOWS (5) when sending the length to infinity
at fixed B. Strict continuations after every cut have
uniformly bounded aggregate mass.

By spacing at fixed length and grade, \(\|f_l\|_\infty\ll1\).
Also \(\|f_l\|_1\ll u_y(l,q)\). Hence
\[
 \left\|\mu_y([z-r,z+r])/r\right\|_{L^p(dz)}
      \ll_p \sum_l u_y(l,q)^{1/p}
      \ll_p (1+B)^{(1-1/p)/2}.                                   \tag{8}
\]
For the last step use \(q-l/2=(9l/2-B+O(1))/35\) in (3).
For l comparable to B the sum of the polynomial tails after
the p-th root costs \(O_p(\sqrt B)\). For the other l take
the exponent in (3) larger than \(4p+4\), and note
\(l\gg B\) whenever the required grade exists.

The integral of the smoothed density is \(2\mu_y(\mathbb R)\),
bounded above and bounded below away from zero on the units.
This uses TERNARY_TRACE (4) and the mass floor there.
Since its support is within the closed r-neighborhood, (6) at
radius \(2r\) and Hölder give the matching moment lower bounds
for \(p>1\). Conversely (8) at \(p=2\) and Cauchy–Schwarz
give the lower bound for the neighborhood, using radius \(r/2\)
in (8). For \(0<p<1\) the neighborhood bound gives the upper
estimate by concavity, and interpolation of integrals between p
and 2 at 1 gives the lower estimate. This proves (1).
All these assertions are asymptotic for large J. Enlarging constants
handles bounded J using compact support, the mass floor and
the trivial bound by total mass divided by r.

For (2), the number of occupied cells is \(O(1/(r\sqrt J))\)
by (6). At order \(p>1\), with normalized cell probabilities
\(p_i\), (8) gives
\[
                \sum_i p_i^p\ll_p(r\sqrt J)^{p-1},
\]
since each point in a cell sees all its mass at radius r.
The order-p entropy is thus at least the claimed expression
up to a bounded error. Monotonicity in the order, using any
larger fixed order, and the support-size upper bound prove
(2) at every stated order.

The argument concerns the strict fibres at all trit roots.
It gives no general pointwise estimate on correlations of two
distinct translates of the same fibre, and does not exclude
a cycle or escape.


[StrictEntropy.lean](StrictEntropy.lean) verifies the second slope,
last crossing and grade-count argument, long-suffix test and
interval comparison in the shortening. The analytic estimates
and their cited dependencies are written proofs.
