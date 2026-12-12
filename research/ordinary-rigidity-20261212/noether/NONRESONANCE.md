# Rational dilations of ordinary inverse residuals

**Proposed written theorem, conditional on the named analytic inputs.**
For a nonperiodic odd positive ternary unit a, let \(Q_a\) be the
natural inverse-ray law. At inverse odd depth k write \(X_k\) for the
state, \(S_k\) for the cumulative shortcut time and
\[
    L_a=\lim_{k\to\infty}3^k2^{-S_k}X_k
       =a-\sum_{j\ge1}3^{j-1}2^{-S_j}.
\]
For two such fixed roots a and b, possibly equal, and a positive
rational v, the assertion is
\[
      v\notin 2^{\mathbb Z}3^{\mathbb Z}
       \quad\Longrightarrow\quad
       {\cal L}_{Q_a}(vL_a)\ \perp\ {\cal L}_{Q_b}(L_b).             \tag{1}
\]
Together with the
[PR226 calibrated decoder](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/REAL_BOUNDARY_DETERMINES_THE_RAY.md)
this gives the ordinary real residual classification at every rational
slope. A common part can come only from literal aligned inverse paths.
For a joint law with absolutely continuous marginals over the indicated
roots, imposing \(L_b=vL_a\) forces \(v=2^u3^w\). For \(u\ge0\)
one must find b at raw inverse date u of the first path with odd count
\(-w\), followed outwards by the second path. For negative u interchange
the roots and invert v. The remaining-ratio question was stated in
[PR226, rational multiplier rigidity](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/RATIONAL_MULTIPLIER_RIGIDITY.md).
The theorem about the stationary joint real and ternary law in that note
concerns a different observation.

The argument here uses the **large local mass** attained at infrequent
meetings of two widely separated grades. Near such a point a second
root would also have to supply large local mass. At a nonsmooth ratio,
the grade of that second source has an extra large-deviation cost, even
after the meeting arms are selected adaptively. We will make the two
costs together summable. This leaves only a short central window of
possible second grades, too short to supply the required mass.

A consequence at the exact gauge
\[
         h(r)=r\sqrt{\log(1/r)\log\log\log(1/r)}
\]
is that the corrections of **all** finite simple segments taken together
have a closure of infinite Hausdorff h-measure in every neighborhood of
zero. The countable decomposition of [COVER](../fiber/COVER.md) gives
sigma-finiteness. This concerns the union over terminal choices and
does not imply any escape or nonstandard cycle.

## 1. Inputs and notation

Use the shortcut map \(T(2x)=x,\ T(2x+1)=3x+2\), natural logarithms,
\(\nu=\log2-(\log3)/2>0\) and \(D_0=2\nu\). Write \(Q_s(x)\) for
the odd count through s shortcut steps and \(d(a)\) for the natural
density of starts visiting a. We use the following results.

* [DENSITY, §§1–2](../fiber/DENSITY.md) gives the precursor laws with
  cylinder probability \(d(x)/d(a)\) for an odd ancestor x, the
  uniform small-tail floor \(d(x)Q_x(x-L_x\le1/32)\gg1/x\), and
  \(c_*a\le L_a\le a\) for an absolute \(c_*>0\). The simple-path sum
  of reciprocals above H is \(O(H^{-\sigma})\) for some \(\sigma>0\).
* We use the [PR222 last-exit shell estimates](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md)
  and the calibrated decoder's local fluctuation and polynomial
  remainder estimates. Write \(x_H\) for the last odd state
  \(\le H\) on an inverse ray, k for its odd depth, t for its
  shortcut depth. For either fixed root a almost surely eventually
  \[
  \begin{split}
    t&=\log H/\nu+O(\sqrt{\log H\log\log\log H}),\\
    k&=\log H/D_0+O(\sqrt{\log H\log\log\log H}),\\
    H/(\log H)^C&\le x_H\le H,\qquad
    0\le x_H-2^t3^{-k}L_a\le(\log H)^C.                           \tag{2}
  \end{split}
  \]
  The constants can be taken absolute with a random onset. Indeed
  the shell bound with \(u_i=C'\log(i+2)\) is summable for a large
  absolute \(C'\) at a fixed root. The sum over preceding shells
  costs a constant times the last error. The maximum gap and the
  single-step crossing give the overshoot bound. The polynomial
  remainder follows from (2)–(3) in the calibrated decoder, using
  the absolute constants in its maximal binomial estimate. Enlarging
  any one of the fixed constants in (2) is harmless.
* A bounded test of the first odd landing through H and its forward
  continuation, **including the condition of hitting a**, has
  expectation for a smooth odd source near \(H^{1+\xi}\) equal to
  its \(d(a)Q_a\) expectation at \(x_H\), up to
  \(O_{A,\xi}((\log H)^{-A})\). Use any sufficiently small fixed
  \(\xi>0\). This is the telescope in the shell proof with the
  [thin fixed-ratio version in PR226](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/STABLE_CLOCK_ON_AN_ORDINARY_INVERSE_RAY.md)
  of [Wren 7/v3, Proposition 6](https://rstation.ai/problems/collatz/papers/7/v3).
  In that proof one can begin at \(H^{1+\xi}\) using
  \(\alpha=1+\xi/2\), so the bounded-test errors sum to the indicated
  order. At a fixed H the landing and the event of hitting a use only
  finitely many inverse dates because all ancestors through H have
  a finite maximum depth. Smooth odd sources tending to infinity
  then give the natural law by partial summation. All smooth profiles
  here can be fixed, supported between two fixed positive multiples
  of their scale V and having weights \(O(1/V)\).
* We use [PR225, local progression comparison (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
  at precision five. On any interval of U consecutive integers a
  single residue of odd modulus \(\le U^{c_5}\) has joint state and
  grade at date \(\lfloor\log_2 U/4\rfloor\) within
  \(O((\log U)^{-5})\) in total variation of the unrestricted law.
* [BRACKET](BRACKET.md) gives the two meeting estimates, using
  PR212, PR222 and the scalar counted agreement input. We use
  [EXACT, §1](../fiber/EXACT.md) for transport on prescribed binary
  classes and its construction of infinitely many successful
  landings. The exact Hausdorff gauge theorem itself is needed only
  for the application at the end.

Logarithmic residual coordinates avoid target-dependent mass factors.
Write \(\alpha\) for the image of \(d(a)Q_a\) under \(\log(vL_a)\),
and \(\beta\) for the image of \(d(b)Q_b\) under \(\log L_b\).
Write
\[
               v=2^\ell p/q,\qquad p,q\text{ positive odd},\quad
                         p/q\notin3^{\mathbb Z}.
\]

## 2. Scales, ordinary clocks and a central mass bound

Fix an integer \(L>2/\sigma\), an integer \(R>4L\), and a small
absolute \(\lambda>0\). It is small enough for EXACT §1 and will
be further bounded in §4 using only \(c_5\). At scale i use
\[
 \begin{gathered}
   n=R^i,\quad H=e^n,\quad m=\lfloor\lambda n\rfloor,\quad
   D=\lfloor\kappa\sqrt{n\log i}\rfloor,\qquad
     \sqrt{\lambda}/2\le\kappa\le\sqrt{\lambda},\\
   n_-=n-C_2\sqrt{n\log i},\qquad H_-=e^{n_-}.
 \end{gathered}                                                      \tag{3}
\]
Take \(C_2\) so large that the raw time t at an a-landing in
\([H,2H)\) through \(2H\), and the raw time s at the b-landing
through \(H_-\), whenever both obey (2), satisfy
\[
                0\le t-s-\ell\ll D .
\]
The odd depth difference is \(O(D)\) too. Here
\(\log\log n=\log i+O_R(1)\). All implied constants may depend
on the fixed roots and slope. In estimates where a small parameter
is chosen *after* a comparison, we specify the required uniformity.

Fix \(0<\epsilon<1/10\). At scale i call a b-ray central if
\[
    |k(H_-)-n_-/D_0|\le\epsilon D.                                  \tag{4}
\]
There are regularity events \(G_i\) holding almost surely for all
sufficiently large i such that, for any union U of N intervals of
length at most \(100/H\), one has
\[
  d(b)Q_b\big(\log L_b\in U,\ G_i,\ {\rm central}\big)
                \le C_3\epsilon D N/H+O_\epsilon(n^{-3}).           \tag{5}
\]
The leading constant \(C_3\) is absolute, independent of \(\epsilon\)
and of \(\kappa\) in the stated range. The error and onset may depend
on all fixed parameters. We include (2) through \(H_-\) in \(G_i\).
We may impose additional almost-sure eventual conditions later.

Here are the details, following the threshold averaging of
[LANDING](../fiber/LANDING.md). For a small fixed \(\zeta>0\) use
thresholds \(B=e^w,\ (1+\zeta)n\le w\le(1+2\zeta)n\). On \(G_i\)
require, for every such w,
\[
   |k(B)-k(H_-)-(w-n_-)/D_0|\le\epsilon D,\qquad
                 0\le x_B-2^{t(B)}3^{-k(B)}L_b\le n^{C}.            \tag{6}
\]
The second bound is from (2). For the first bound compare the path
from the uppermost landing to \(H_-\) with a smooth odd source
of log scale \((1+\xi)(1+2\zeta)n\), with \(0<\xi\ll\zeta\).
Through the first \(C_4\zeta n\) odd steps its gaps are independent
positive geometric of masses \(2^{-e}\) outside a total variation
error exponentially small in n, in the sense of coupling. Indeed
one needs only \(3C_4\zeta n+O(1)\) low bits unless the sum of
gaps exceeds \(3C_4\zeta n\), itself exponentially unlikely.
Here \(C_4\) is a large absolute constant and then \(\zeta\) is
sufficiently small. The geometric maximal exponential inequality
bounds every centered prefix sum by
\(C_5\sqrt{\zeta n\log i}\), except with probability \(O(i^{-4})\),
with absolute \(C_5\). Up to and including the first landing through
\(H_-\), real log corrections total \(O(n/H_-)\). Hence that landing
occurs within the indicated budget. Each intermediate passage clock
differs from the pure log distance divided by \(D_0\) by
\(O(\sqrt{\zeta n\log i})\), including overshoot by the bound on
single gaps from successive prefix sums. Subtract two such estimates.
The joint test on the segment after the uppermost landing is
read at that landing. The thin comparison, division by the fixed
\(d(b)\), and Borel–Cantelli give the first part of (6) on choosing
\(\zeta\) small enough in terms of \(\epsilon,\lambda\).

Also require \(B2^{-K}\le x_B\le B\) on at least half this w-band
for a large **absolute** K. The w-length on which the next inverse
gap exceeds K is at most \(\log2\) times the sum of the gaps larger
than K over indices from the first to the last crossing in the band,
including their successors. The mean gap and all fixed gap frequencies
in PR222 imply that this bound divided by \(\zeta n\) tends to
\((\log2)D_0^{-1}\sum_{e>K}e2^{-e}\) for fixed \(\zeta\).
Indeed the index interval has length \(\zeta n/D_0+o(n)\), and
one subtracts the two prefix estimates for the large-gap sum.
Choose K making the limit less than \(1/4\). All these regularity
conditions thus hold eventually almost surely.

At such a w under (4) and (6), k is confined to \(O(\epsilon D)\)
integers. For each k there are \(O(1)\) possible shortcut times t,
because \(x_B\asymp B\) and \(L_b\in[c_*b,b]\). An interval of
length \(100/H\) in log residual now confines \(x_B\) to intervals
of relative length \(O(1/H)\), one per pair of clocks. The error
from \(n^C\) in (6) is negligible since \(B/H\ge e^{\zeta n}\).
The following concentration estimate for the first landing through
B, for any N' such intervals in this fixed band, suffices:
\[
      d(b)Q_b(x_B\text{ in the union})\ll N'/H+O_\zeta(n^{-3}).       \tag{7}
\]
Integrating (7) over w with normalized measure proves (5).

For (7) take a smooth odd source of scale \(V=B^{1+\xi}\), with
a sufficiently small fixed \(\xi\ll\zeta\). Except for exponentially
small probability the landing takes \(j\le C_6\xi\log B\) odd
steps and total exponent \(s'\le3C_6\xi\log B\) by the same
geometric argument. A word specifies a class modulo \(2^{s'+1}\)
and map \(x\mapsto Ax+c,\ A=3^j2^{-s'}\). The previous states
exceed B, so \(Ax/(Ax+c)=1-O(j/B)\). Thus \(-\log A\) is within
bounded distance of \(\log(V/B)\). Each aperture pulls back to
length \(O(V/H)\), costing \(O(2^{-s'}/H+1/V)\) in probability.
There are at most \(2^{3C_6\xi\log B+O(1)}\) words, so their \(1/V\)
terms cost \(O(1/H)\) for \(\xi\) sufficiently small. The sum of
\(2^{-s'}\) is bounded absolutely by expected visits to a bounded
interval of the walk with increments \(e\log2-\log3\). From each
visit, one large gap puts the walk well above the interval with
fixed positive probability. An exponential supermartingale for a
small negative tilt gives a positive probability of no return.
Thus the expected visits are bounded uniformly in position.
This proves (7) after the thin comparison. Only fixed-width intervals
and the same smooth profile are used for its leading bound.

## 3. Meeting intervals with large first-root mass

Use parameters \(\rho,\eta,\theta\) as in BRACKET, with
\[
                  (1+\rho)\kappa^2/\lambda<1 .                      \tag{8}
\]
At scale i take all odd ternary units \(x\in[H,2H)\) visiting a
which pass the low-bit test of BRACKET §2. Require their first-hit
clocks \(t,k\) to obey (2) at \(2H\). For each take the interval
\[
       I_x=\left[\log(v3^k2^{-t}x)-10/H,\
                         \log(v3^k2^{-t}x)+10/H\right].
\]
Write \(F_i\) for their union. We have
\[
 \alpha(I_x)\ge c_6 D/H,\qquad
             \alpha(\limsup_i F_i)=d(a),                            \tag{9}
\]
with an absolute leading \(c_6>0\).

For the first bound use each scored arm \(u'=3^u x+6j+2\) that
joins. Both paths remain above a through m, so their first-hit
times agree and the arm has \(k-u\) odd departures to a.
The arm's finite residual divided by that of x is
\(1+(6j+2)/(3^u x)\), within \(1/x\) of one. Its continuations
of unnormalized correction at most \(1/32\) therefore lie inside
\(I_x\). These odd units are distinct and their cylinders are
disjoint because of equal first-hit times. The floor in DENSITY
supplies at least \(c/u'\) mass per arm for \(\alpha\). A fraction
f joined at one level thus supplies \(\gg f/H\). Sum the score.

For the second bound use [EXACT §§2–3](../fiber/EXACT.md) with
the low-bit test replaced by BRACKET §2. To spell out the rate,
use the first landing at or below \(2H\) in \([H,2H)\), with its
truncated unnormalized correction from the first landing through
\(H^L\) to x at most \(1/32\). The preceding scale ends below
\(H^{1/3}\). For any condition J read on the preceding scale's
landing through its upper threshold and subsequent path, EXACT (2)
on the low-bit classes of the current octave and one unit class
modulo three gives
\[
  Q_a(\text{current success and }J)
      \ge c\,i^{-\beta_0}Q_a(J)-O(n^{-3}/d(a))
\]
for some \(\beta_0<1\), by (2) of BRACKET and (8). As there, use
the full small-tail events on the candidates x for disjoint lower
bounds, since every subsequent inverse state then exceeds \(2H\).
EXACT (2) applies to \([H,2H)\) with real H as well, by using the
same progression proof with rounding. One can equally choose
\(m=\lfloor\lambda n\rfloor\) by decreasing its constant binary
fraction. The displayed bound initially omits the clock condition
on x. Iterating on absence of preceding successes gives infinitely
many successes almost surely, since on the last half of a long
index range the survival product tends to zero and the errors
are summably small. The clock condition holds eventually almost
surely by (2). The unobserved tail from above \(H^L\) adds
\(O(x H^{-L\sigma})=o(1)\) to the unnormalized correction at x,
by the simple-path reciprocal bound. Thus the actual log residual
lies in \(I_x\), proving (9).

## 4. An estimate for atypical second clocks

We show that for any fixed \(\epsilon\) in (4) the meeting parameters
can be chosen satisfying (8) so that
\[
 \sum_i d(b)Q_b\big(\log L_b\in F_i,\ G_i,\ {\rm not\ central}\big)
                            <\infty.                                \tag{10}
\]
This step concerns an arbitrary point in \(F_i\), including points
away from the actual first-root law.

### Aligning the dates

Write \(y=x_{H_-}\) on the b-ray, and let \(s,j\) be its first-hit
clocks to b. For a contributing \(I_x\) from §3, put
\(d=t-s-\ell\), so \(0\le d=O(D)\) and \(k-j=O(D)\).
The relation of log residuals within \(10/H\) and (2) give
\[
       y=(p/q)3^{k-j}2^{-d}x+O(n^C).
\]
The relative aperture costs only \(O(H_-/H)\) in physical units.
For \(h=0,D\) put \(q_h=Q_d(3^h x)\). At the aligned date,
\[
       T^d(3^h x)=(q/p)3^{h+q_h+j-k}y+O(e^{C_7D}).                 \tag{11}
\]
This uses the exact affine formula through d steps, whose additive
part is bounded by \((3/2)^d\).

Choose \(G=\lceil C_8D\rceil\) large enough to make
\(G+h+q_h+j-k\ge0\). Write \(P=p3^G\), \(y=P w+r\) with
\(0\le r<P\). Equation (11) places both actual states among
\[
                 q3^g w+c,\qquad 0\le g\le C_0D,\quad
                                          |c|\le e^{C_0D} ,
\]
for a sufficiently large fixed \(C_0\). Indeed the intercept after
subtraction of the integer slope term is integral and the part from
r is also bounded by \(e^{O(D)}\). Their effective grades g are the
original effective grades at date d plus the same constant \(G+j-k\).
The second-base arm is \(Y=p3^G w+r=y\). The bases have ratio outside
\(3^{\mathbb Z}\).

After another \(s_0=\lfloor\theta m\rfloor\) dates both effective
grades are within \(C_0D\) of \(s_0/2\), and their separation
is at least \((1-2\eta)D\). Indeed \(d+s_0\le2\theta m\) for
all sufficiently large i, so the prefix part of the first-root
test applies. They join by date m of this new family, since they
joined by m from their original starts. Thus the low-bit event E
in BRACKET §3 holds. In particular its description in the shifted
family no longer involves the first-root clocks, the time difference
d or a choice of x. This avoids summing over their possible values.

### Separating the first M dates from the remaining clock

Use \(M=\lceil(1+\eta)m\rceil\) and fix
\(\lambda_0=\epsilon\nu/(8\log2)\). For Haar w the bounds for
\[
                 E,\qquad E\cap\{|Q_M(Y)-M/2|\ge\lambda_0D\}
\]
are (3) of BRACKET, uniformly in r. Both events depend only on
\(w\bmod 2^M\). Fix a sufficiently small \(\delta>0\) depending only
on \(\epsilon,\lambda\), set \(H_0=e^{\delta n}\), and add to \(G_i\)
the requirement
\[
          |k(H_0)-(\log H_0)/D_0|\le\epsilon D/8 .
\]
This holds eventually almost surely by (2), since
\(\kappa\ge\sqrt\lambda/2\).

If the b-ray is noncentral on \(G_i\), the number of odd departures
from y until the first odd landing through \(H_0\) differs from
\(\log(H_-/H_0)/D_0\) by more than \(7\epsilon D/8\). This follows
by subtracting the true depths of the two last exits. Suppose
\(|Q_M(y)-M/2|<\lambda_0 D\). All states through M exceed \(H_0\)
for large i, since \(H_- n^{-C}\le y\le H_-\) and \(M<2\lambda n\).
For \(y'=T^M y\),
\[
 \log y'=n_- -\nu M+(Q_M(y)-M/2)\log3+O(\log n).
\]
The corrections on these steps are exponentially small by the lower
height bound. Hence
\[
 Q_M(y)+\frac{\log(y'/H_0)}{D_0}
  =\frac{\log(H_-/H_0)}{D_0}
        +\frac{\log2}{D_0}(Q_M(y)-M/2)+O(\log n).
\]
The remaining odd count from \(y'\) to its first odd landing through
\(H_0\) must therefore differ from \(\log(y'/H_0)/D_0\) by at least
\(\epsilon D/2\).

We record an unrestricted estimate used for this last event. Uniformly
on integer intervals of length \(U\) with endpoints comparable to U
by fixed absolute factors and \(0.8n\le\log U\le1.2n\), its probability
is
\[
                        O(i^{-\sigma_0})                            \tag{12}
\]
for some \(\sigma_0>0\) depending only on \(\epsilon,\lambda,\delta\).
One can count passage failure as bad here. To verify this, split off
initial powers of two, discarding exponents above \((\log n)^2\) at
negligible cost. The clock center changes by \(o(D)\). On each odd
subpopulation majorize by a bounded number of smooth profiles at
comparable scales, with the original geometric weights.

From any resulting smooth scale V split the descent through \(H_0\)
at the thresholds \(V^{(1.003)^{-j}}\), ending with \(H_0\) when
it falls in a step. There are boundedly many steps for fixed \(\delta\).
For the initial step use a fresh fair tape at V. For each subsequent
step starting at a threshold B compare the first landing there from
V with a smooth source near \(B^{1.002}\), using the same Wren
telescope as above. The test is of the segment from that landing
through the next threshold. If needed compare the two source scales
through a common threshold above B and iterate intermediate ratios
by the comparison range. Equivalently, compare successive source
scales Z and \(Z^\alpha\) at \(Z^{1/\alpha}>B\), starting with
\(Z=B^{1.002}\), \(\alpha=1.001\), and use a partial final comparison.
The errors total \(O_\delta(n^{-5})\). Passage failure to the first
of two thresholds is charged once at the earlier step, and an
overshoot of both thresholds gives a segment of length zero.

At each fresh source, the initial \(\lfloor(\log B)/10\rfloor\)
odd steps (use B equal to V at the initial step) lie on the fair
geometric tape up to exponentially small error, by exposing at
most \(3\lfloor(\log B)/10\rfloor+1\) bits. The log drop required
is at most \(0.006\log B+O(1)\), smaller than the mean drop with
a fixed margin. The maximal exponential inequality for centered
geometric sums bounds the chance of any prefix error above \(c' D\)
by \(O(\exp(-c(c')^2D^2/n))\) for any sufficiently small fixed
\(c'>0\). Single gaps are bounded by twice the error plus two.
On the complementary event, subtracting the passage-clock estimates
at the two thresholds gives their odd count within \(O(c'D+1)\)
of the log ratio divided by \(D_0\). This also covers an overshoot
of both. Choose \(c'\) small enough for the finite number of
segments and sum their estimates. Since
\(D^2/n\ge(\lambda/5)\log i\) eventually, this proves (12).
The argument requires no quantitative limit theorem for the final
hit of b.

### Applying the estimates on individual low residues

For clarity, we give the ordinary counting that permits multiplication
of the bounds on E by (12). Compare the first odd landing through
\(H_-\) to a smooth odd source near \(V=H_-^{1+\xi}\) with a small
fixed \(\xi>0\), as in §1. All tests used for the upper bound are
now functions of y and its future. They can include reaching b.
Beyond the conditions above we may drop the other ray restrictions.
The comparison costs \(O(n^{-5})\). Except for exponentially small
probability the crossing uses at most \(C_6\xi n\) odd steps with
total exponent at most \(3C_6\xi n\). Write l for this length,
S for its total, \(A=3^l2^{-S}\). For large i we have \(l\ge1\).

Split the landing into bands
\[
                2^{-h-1}H_-<y\le 2^{-h}H_-,\qquad h\ge0 .
\]
We need only \(h=O(\log n)\) by (2). As in (7), eligible words
satisfy
\[
             -\log A=\log(V/H_-)+h\log2+O(1).
\]
Their last gap is at least h, since the preceding odd input exceeds
\(H_-\). Thus the sum of \(2^{-S}\) over eligible words in this
band is \(O(2^{-h})\). Indeed fix the last gap e, use the uniform
expected visit bound of §2 for the preceding word at the translated
fixed-width interval, and sum \(2^{-e}\) over \(e\ge\max(1,h)\).

For each such word we may enlarge the landing population to its
entire odd progression in the indicated band. Its step is
\(2\cdot3^l\), since the word fixes the source modulo \(2^{S+1}\).
Each progression point has source mass \(O(1/V)\), and the total
cost of this enlargement for the word is \(O(2^{-S})\), using
\(2^{-h}H_-\asymp VA\). All the progression counts below have
exponentially many periods at the precisions used.

Split this progression by \(r=y\bmod P\). On each nonempty class
the step is \(2P_l,\ P_l=\operatorname{lcm}(3^l,P)\). In the
variable \(w=(y-r)/P\) this gives a fixed parity and step twice
an odd number. The probabilities of our two binary-prefix tests
are bounded by twice their Haar bounds plus exponentially small
error, by complete periods. Upon further fixing \(w\bmod2^M\)
the y-step is \(2^M P_l\). Its length-M word is fixed with count
\(q'=Q_M(y)\), so its image through M is an entire progression of
step \(3^{q'}P_l\) in an interval of length
\[
             U=3^{q'}2^{-M}2^{-h-1}H_-+O(1)
\]
with endpoints comparable to U. Endpoint rounding costs at most
a bounded number of terms. We have \(0.8n\le\log U\le1.2n\)
and \(3^{q'}P_l\le U^{c_5}\) on choosing \(\lambda\) sufficiently
small first, and \(\xi\) sufficiently small too. Indeed
\(\log P=O(D)=o(n)\), \(q'\le M\le2\lambda n\), and
\(l\le C_6\xi n\). This also justifies the complete-period estimates.

On **every** such class use PR225 at precision five after M.
All states through the additional comparison date on both populations
exceed \(H_0\), by the worst-case halving bound. Thus the remaining
odd count to the first landing through \(H_0\), including failure,
is a function of the joint comparison output. In the test replace
\(\log(y'/H_0)\) by \(\log(U/H_0)\) with \(O(1)\) error.
The tolerance in (12) can be reduced to \(\epsilon D/3\) with a
possibly smaller positive \(\sigma_0\). Consequently the required
remaining-clock deviation costs \(O(i^{-\sigma_0}+n^{-5})\)
conditionally on each tested class in the enlarged population.
This is where a comparison averaged over residues would not suffice.

Sum over these classes and over the bands and words, using
\(\sum_{h\ge0}O(2^{-h})=O(1)\). The two alternatives for \(Q_M\)
and (3) of BRACKET give an upper bound for the summand of (10)
of the form
\[
 \ll
 e^{-(1-\rho+c_1\lambda_0^2)D^2/m}
   +i^{-\sigma_0} e^{-(1-\rho)D^2/m}+O(n^{-5}).                     \tag{13}
\]
Constants can depend on the fixed data. The first term prices
a large grade in the same random bits as the meeting, and the
second uses the remaining path.

### Order of choices

The leading constants of (5) and (9) are absolute. Choose
\(\lambda\) small as above and fix \(\epsilon\) as needed. Then
\(\delta,\zeta,\lambda_0,\sigma_0\) can be fixed working throughout
the range of \(\kappa\) in (3). Pick \(\kappa^2/\lambda\) strictly
below but sufficiently close to one, then \(\rho>0\) small enough
that (8) and
\[
 (1-\rho+c_1\lambda_0^2)\kappa^2/\lambda>1,\qquad
          \sigma_0+(1-\rho)\kappa^2/\lambda>1
\]
hold. Choose \(\eta,\theta\) as in BRACKET for these constants.
Here \(D^2/m=(\kappa^2/\lambda+o(1))\log i\), so (13) is summable.
This proves (10).

## 5. Ruling out a common part

Suppose \(\alpha,\beta\) are not mutually singular. There is a Borel
set W of positive \(\alpha\)-measure and a fixed \(c_7>0\) such that
\(\beta\ge2c_7\alpha|_W\). Choose \(\epsilon\) so small that
\(C_3\epsilon<c_7c_6/4\), then the remaining parameters as above.
By (10), Borel–Cantelli and eventual regularity, we can restrict the
b-rays to a set losing arbitrarily little mass such that at **all**
\(i\ge i_0\) they satisfy \(G_i\) and are central whenever their
log residual belongs to \(F_i\). Denote the resulting image measure
by \(\beta'\). By taking the loss less than \(c_7\alpha(W)/2\)
one retains \(W'\subset W\) of positive \(\alpha\)-measure with
\(\beta'\ge c_7\alpha|_{W'}\), by the Radon–Nikodym decomposition.

At scale i keep only the intervals \(I_x\) of §3 satisfying
\(\alpha(W'\cap I_x)\ge\alpha(I_x)/2\). Their limsup covers
\(\alpha\)-almost all of \(W'\), by (9) and differentiation of
finite Borel measures on the line. One may use the uncentered
interval version, equivalently differentiation on both one-sided
intervals at the point. Select a maximal disjoint subfamily with
N members. All kept intervals are covered by the concentric
threefold dilates of the selected ones. On their disjoint union V,
\[
   c_7c_6 DN/(2H)\le\beta'(V)
           \le C_3\epsilon DN/H+O_\epsilon(n^{-3})
\]
by (5), since \(V\subset F_i\). Therefore \(DN/H=O_\epsilon(n^{-3})\).
Apply (5) once more on the threefold dilates, restricting the test
to the kept union inside \(F_i\) so that centrality holds. The
\(\beta'\)-mass of the kept union is \(O_\epsilon(n^{-3})\).
Its \(\alpha\)-mass on \(W'\) is bounded by this divided by \(c_7\).
These bounds are summable, contradicting the limsup conclusion.
This proves (1).

## 6. The total size when all terminal choices are allowed

At distinct odd nonperiodic units a and b the ratio \(b/a\) cannot
be in \(2^{\mathbb Z}3^{\mathbb Z}\). Thus (1) gives mutual
singularity of the normalized correction laws
\(R=1-L_a/a\) and \(R'=1-L_b/b\). With
[EXACT](../fiber/EXACT.md), the respective compact supports \(K_a,K_b\)
have intersection of Hausdorff h-measure zero. Indeed that theorem
gives both absolute continuities on each closed set. It also gives,
by the small-tail floor,
\[
              \mathcal H^h(K_a\cap[0,1/(32a)])\gg 1/a .
\]
The odd ternary units visiting 5 have positive density, by the
positivity of \(d(5)\) and [DENSITY (5)](../fiber/DENSITY.md)
on the relevant residues. Every such a is nonperiodic, since 5
proceeds to 1 without returning. Their reciprocal sum diverges.
Thus the closure of the union of all finite simple corrections has
infinite h-measure in every neighborhood of zero, already using
terminals known to reach one. Compare the separate assertion for
[each fixed stopping set](../fiber/STOPPING.md).

All infinite and probabilistic claims here are written mathematics.
In particular the stopped estimates, the thin and local progression
comparisons, and the gauge theorem are not certified by a local
formalization. No conclusion on the existence of another component
is used or obtained.
