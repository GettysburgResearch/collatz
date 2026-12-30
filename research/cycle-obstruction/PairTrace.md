# Two trit sums at every residue, with prescribed digits

**Explore · PROPOSED, source-qualified.** For calendars in a fixed
ratio strip the sum or difference of two independent trit words has
probability comparable to uniform **at every residue of the full
closing denominator**. One may fix a digit in either word on any
prescribed $O(\sqrt k)$ dates. In particular, even a complete block
of that length in one word is allowed.

The inputs are an elementary trace inequality, stochastic rounding
as in [TritMass][tm], and the finiteness of the irrationality exponent
of $\log_2 3$ used there. We do not need exponent two or the Subspace
Theorem. [TritCover][tc] gave a smaller exponential lower bound by an
elementary argument. [TritMix][mix] obtains a relative error tending
to zero for **three** words. The constants here for two words can
differ from one.

## 1. Precise bounds

Let $g_i$ be positive integers for $0\le i<k$ and put
$$
 A_j=\sum_{i<j}g_i,\qquad n=A_k,\qquad
 D=2^n-3^k>0,\quad \lambda=2^n/3^k,\quad Q=3^k/D.
$$
Use $L_i=2^{A_i}3^{k-1-i}$ and $r_j=2^{A_j}/3^j$. Assume
$$
                       \max_{0\le j\le k}r_j
                   \ \le F\min_{0\le j\le k}r_j                \tag{1}
$$
for fixed $F$. Let $b,b'$ have length $k$ and digits in
$\{0,1,2\}$. On each of $m\le C\sqrt k$ dates specify **one**
digit, choosing its word and value in advance, freely and
separately on those dates. All other digits are independent
uniform trits. Call these $m$ dates pinned.

**Theorem.** For each fixed $C,F$, for all sufficiently large $k$
and every $a\bmod D$, uniformly in the calendar and prescriptions,
$$
    \boxed{\displaystyle
     \Pr\left(\sum_{i<k}(b_i-b'_i)L_i\equiv a\pmod D\right)
                                 \asymp_{C,F} \frac1D.}          \tag{2}
$$
Equivalently the number of ordered pairs at that residue is
$\asymp_{C,F}3^{k-m}Q$. Complementing the second word, including
its prescribed digits, and translating the residue gives the
identical estimate for sums. Relative to the uniform law on the
pairs giving any one residue, the chance of any such prescription
is comparable to $3^{-m}$ with the same dependence of constants.

An ordinary positive odd cycle $2^{g_i}x_{i+1}=3x_i+1$ with distinct
states in $[M,BM]$ satisfies (1) with $F$ depending only on $B$,
and $Q\asymp_B M/k$, by [TritMass §1][tm]. Ordinary integer closure
itself is the single-word equality $\sum L_i=0\bmod D$.
Estimate (2) does not decide this. In particular, differences at
residue zero include identical pairs and also pairs sharing some
other common residue.

## 2. An exact nonnegative trace

In $(D^{-1}\mathbb Z)/\mathbb Z$ put $\alpha_0=a/D\bmod1$ and
propagate $2^{g_i}\alpha_{i+1}=3\alpha_i$. Then $\alpha_k=\alpha_0$,
since $D$ is coprime to six and $2^n\equiv3^k\bmod D$. Write
$\mathcal L_i=\alpha_i+\mathbb Z$. For a pair of words the unique
periodic rational profile
$$
          2^{g_i}u_{i+1}-3u_i=b_i-b'_i
$$
has $D u_0=\sum (b_i-b'_i)L_i$, by telescoping. It therefore gives
the residue $a$ exactly when $u_i\in\mathcal L_i$ at every cut.

Compute backwards from $s\in\mathcal L_{i+1}$. Put $c_i=2^{g_i}/3$.
On prescribing the first trit $b_i=p$, the other trit is unique
and the next value in $\mathcal L_i$ is
$$
 P_{i,p}(s)=\alpha_i+
          \left\lceil c_i s-\alpha_i-p/3\right\rceil.             \tag{3}
$$
On prescribing $b'_i=p'$ instead, the corresponding map is
$\alpha_i+\lfloor c_i s-\alpha_i+p'/3\rfloor$. These are
nondecreasing. Indeed $3(c_i s-\alpha_i)$ is integral and the
remaining trit must supply its unique residue modulo three.
At a free date take $p$ uniform in (3). This rounds $c_i s$
to the adjacent points of $\mathcal L_i$ with mean $c_i s$.
The probabilities are $1/3,2/3$ in one order or the other on
a nonexact rounding, and the result is deterministic on an exact one.

Let $K$ be the row-stochastic kernel from $\mathcal L_k$ to
$\mathcal L_0$ given by these steps in reverse date order. Then
$$
   \#\{\text{admissible pairs at }a\}
       =3^{k-m}\sum_{s\in\mathcal L_0} K(s,s).                  \tag{4}
$$
Each choice of the $k-m$ free first trits and of an initial value
returning to itself gives one pair, and each pair gives just one
such value. The trace is finite since after a lap the value differs
from $\lambda s$ by $O_F(k)$ and $\lambda>1$.

We need one positivity property. Every two-by-two minor with rows
and columns in increasing order is nonnegative. This holds for
each deterministic step by monotonicity. On a free step the rows
are linear interpolation weights on two consecutive lattice
points, with increasing parameter $c_i s$. Two rows either have
ordered supports up to a common endpoint or interpolate on the
same pair with increasing right weight. The property passes to
products by Cauchy–Binet, using only finite supports on every
finite set of input rows.

**Trace inequality.** For a finite nonempty subset $I\subset
\mathcal L_0$,
$$
                   \sum_{s\in I} K(s,s)
                         \ge \min_{s\in I} K(s,I).               \tag{5}
$$
If the minimum is positive, restrict rows and columns to $I$ and
normalize each row to have sum one, preserving the minor property.
The normalized row distribution functions $F_i(j)$, indexed in
increasing order, satisfy $F_i(j)\ge F_{i+1}(j)$ by summing the
minors on rows $i,i+1$ with columns on opposite sides of the cut
after $j$. Thus the normalized trace is
$1+\sum_{j<|I|}(F_j(j)-F_{j+1}(j))\ge1$ with indices starting at
one. Undo the normalization to prove (5).

## 3. A deterministic constraint on a pair of paths

Write $h_j=g_{k-j}$, $B_j=2^{h_1+\cdots+h_j}/3^j$ for $1\le j\le k$
and $B_0=1$. Then $B_k=\lambda$ and $B_j/B_l\in[1/F,F]$.
For a path $Z_0=s,Z_1,\ldots,Z_k$ of the kernel put
$Y_j=Z_j/B_j$. Its increments have absolute value at most $F$.
At a free step they have conditional mean zero and variance
$2/(9 B_j^2)$ when the rounding is nonexact. Call such a
step active. Free steps that are not active have zero increment.

We record the needed extension of [TritMass §3][tm]. With (1)
on a run of length $t$, if
$$
       2^{h_j}d_{j-1}=3d_j+f_j,\quad |f_j|\le4,\qquad
                1\le d_j\le t^P
$$
for integers $d_0,\ldots,d_t$ and fixed $P>0$, at least $\rho t$
of the $f_j$ are nonzero for all sufficiently large $t$, with
$\rho>0$ depending on $F,P$. Constant factors in the height
bound can be absorbed by increasing $P$.

For clarity, the changes to that proof are as follows. Read the
run in the forward direction, from $d_t$ to $d_0$. If the
fraction of nonzero errors tends to zero, the initial state at
a uniform forward date tends to infinity in probability, by
divisibility by arbitrarily large fixed powers of two. A value
in $[2^{b-1},2^b)$ with at most $\eta b$ nonzero errors in the
next $b$ steps has at most
$\sum_{j\le\eta b}\binom bj^2 8^j\le 2^{\delta b/2}$
possibilities, by recording the error signs and magnitudes and
the two lists of marked positions and binary clocks below $b$.
Here $\delta>0$ is small and $\eta$ sufficiently small in terms
of it. The same disjoint interval selection as in [TritMass (7)][tm]
controls all violating starts, discarding also $O_P(\log t)$
terminal dates. The spacing count of visits without return within
$2^{\delta(b-1)}$ now sums up to $b\le P\log_2 t+1$. Its part
coming from one final visit per value is $O(t^{P\delta/2})=o(t)$
if $P\delta<2$. The remaining part divided by $t$ tends to zero
as the lower octave cutoff grows. On a return to a large value
$d$ within $l\le d^\delta$ steps with total exponent $A$ one
has $d|1-3^l/2^A|\ll_F l$, impossible for sufficiently small
$\delta$ by the same two-logarithm lower bound as in [TritMass][tm].
This also explains why merely having bounded signed errors
suffices in this version.

In particular, two paths of our **same** shifted kernels that
remain strictly ordered have a positive integer difference path
of this kind. Its nonzero errors occur only on dates active
for at least one path or pinned. No common randomization is
needed for this assertion. Also $Q\le k^{O(1)}$ by the
two-logarithm bound on $|2^n/3^k-1|$ and $n=O_F(k)$.

## 4. A uniform lower bound by steering toward an interval

Choose a large fixed $R$ depending only on $C,F$. Put
$$
        a_0=0,\qquad a_{j+1}=\lambda(a_j+5R),
        \qquad 0\le j<\lceil Q\rceil .
$$
Define $I_j$ to consist of the lattice points in
$[a_j-R,a_j+R]\sqrt k$. Its target in **normalized**
coordinates at the end of the lap is the interval with center
$z_j=a_j\sqrt k/\lambda$ and radius $R\sqrt k/\lambda$.
The enlarged normalized bands
$$
            [a_j/\lambda-2R,\ a_j+2R]\sqrt k                    \tag{6}
$$
are disjoint. We have $a_j/\lambda=5RQ(\lambda^j-1)$ and
$\lambda^{\lceil Q\rceil}\le eF$, so the distance from any
start in $I_j$ to $z_j$ is at most $C_F R\sqrt k$.

We show there exists $p>0$ depending only on $C,F$ such that
all but at most one $I_j$ satisfy
$$
                    K(s,I_j)\ge p\quad\text{for all }s\in I_j.   \tag{7}
$$
Fix $j,s$ and modify the law up to the first time, including
time zero, that $Y$ enters
$[z_j-R\sqrt k/(2\lambda),z_j+R\sqrt k/(2\lambda)]$.
On each active step up to entry, transfer $A/\sqrt k$ of
conditional probability from the less favorable rounding to
the one moving $Y$ toward $z_j$. The positive constant $A$
will be fixed, and $k$ is sufficiently large that both
probabilities stay positive. The new conditional drift there
is toward the target, of magnitude $A/(B_l\sqrt k)$ at step
$l$. All other free steps have zero drift. The accumulated
absolute contribution of the pinned steps is at most $CF\sqrt k$.

Under this new law subtract the conditional drifts, leaving
martingale increments bounded by $2F$. With probability at
least $3/4$ the maximum absolute centered displacement from
the start is at most $L_F\sqrt k$, for a fixed $L_F$,
by the martingale maximal inequality. Take
$R>8F(2L_F+CF+1)$. On this event any entrance to the
inner interval gives a final point in the target, since the
tilt stops upon entry. The interval is wider than a single
increment, so a path avoiding it remains on the original
side. On such a path the active drifts all point the same
way. Its normalized coordinates throughout belong to (6),
and the number of active steps is at most
$$
                        C'_F R k/A.                             \tag{8}
$$
Indeed the accumulated directed displacement is at most
the initial distance to the center plus $(L_F+CF)\sqrt k$,
and each active step contributes at least $A/(F\sqrt k)$.

The likelihood ratio of the new path law to the original has
second moment at most $\exp(6A^2)$. Each conditional factor
has second moment at most $1+6A^2/k$ because both original
probabilities on an active step are at least $1/3$. Iterate
conditional expectations. If $K(s,I_j)<p$ and $p$ is small
enough in terms of $A$, the chance of returning under the
modified law is below $1/4$ by Cauchy. Thus there exists a
path staying in (6) and satisfying (8).

If two intervals fail (7), choose one such path for each.
Their positive difference is integral at all cuts and bounded
by $O_F(R(Q+1)\sqrt k)$, a fixed polynomial in $k$. Apply
§3 with $P$ large enough for that bound. Choose $A$ large
enough that $2C'_F R/A<\rho/2$, and then choose $p$ as
above. The union of the two sets of active steps and all
pinned dates has size less than $\rho k$ for large $k$,
a contradiction. This proves (7). Summing (5) over the
good intervals gives
$$
                     \operatorname{tr} K\ge p\lceil Q\rceil.     \tag{9}
$$

## 5. Survival with pinned dates

For the upper bound move the starting cut so that the number
$M(t)$ of pinned dates in the first $t$ steps of the **backward**
lap obeys
$$
                           M(t)\le mt/k .                        \tag{10}
$$
Start just after a maximum of the partial sums of the pin
indicator minus $m/k$ on that clock. This preserves the trace,
since it merely rotates the closed paths and their weights.
All intermediate lattices and prescriptions rotate with them.
The product ratio bound (1) now holds with $F^2$ in place of
$F$, by splitting a wrapping interval in two. In this section
and the next, enlarge $F$ accordingly.

Use the same uniform first trit on each free step for all
starting points, and the fixed monotone map on pinned steps.
For two adjacent inputs $s,s+1$ let $d_j=Z_j(s+1)-Z_j(s)$,
and let $p_s(t)=\Pr(d_t>0)$. The gaps are nonnegative and
absorbed at zero. At a free step $j$, conditionally on the
past, the new gap rounds $2^{h_j}d_{j-1}/3$ to the two
neighboring integers with the correct mean. This follows by
subtracting the two formulas (3), or by using monotonicity,
the at-most-one rounding ambiguity and the two marginal means.
The normalized gap $d_j/B_j$ therefore has bounded increments,
of conditional variance at least $2/(9F^2)$ whenever
$3\nmid d_{j-1}$ on a free step. A pinned step can change the
normalized gap by at most $F$ from the previous value.

Fix $t\ge1$. Stop the normalized gap on hitting zero, reaching
$\sqrt t$, or at $t$, whichever comes first. Its stopped value
has expectation at most
$$
      H_t=1+F\sum_{j\le t,\ j\ \mathrm{pinned}}p_s(j-1).
$$
In particular the probability of reaching the upper barrier is
at most $H_t/\sqrt t$. The expected sum of free conditional
variances through the stop is $O_F(\sqrt t\,H_t)$. To see this,
telescope the squared normalized gap. Its final expectation is
at most $(\sqrt t+F)H_t$ since the overshoot is bounded.
A pinned increment of the square before stopping can cost at
most $2F\sqrt t+F^2$, incurred with probability at most
$p_s(j-1)$. The free increments of the square have conditional
mean equal to the conditional variance.

On survival to $t$ without reaching the upper barrier the
integer gaps stay between 1 and $F\sqrt t$. By §3 at least
$\rho t$ steps have a nonzero error, for large $t$. On free
steps that requires $3\nmid d_{j-1}$. At most $mt/k=o(t)$
steps are pinned by (10), so the sum of free conditional
variances is $\gg_F t$ on this event. Consequently, increasing
the constant for bounded $t$,
$$
       p_s(t)\le C_F H_t/\sqrt t .                              \tag{11}
$$
For large $k$ the first date is free, and iteration of (11)
gives
$$
 H_t\le \prod_{2\le j\le t,\ j\ \mathrm{pinned}}
                           (1+C'_F/\sqrt j)\ll_{C,F}1.
$$
Indeed $H_j-H_{j-1}=F p_s(j-1)$ at pins, and partial summation
of (10) gives $\sum_{j\ \mathrm{pinned}} j^{-1/2}\le2m/\sqrt k$.
Thus $p_s(t)\ll_{C,F} t^{-1/2}$ uniformly in $s$.

## 6. Summing the diagonal

We spell out the effect of pins on the simultaneous tail method
of [TritMass §§4–5][tm]. For a fixed start $s$ let $V$ be the
martingale part of $Y$ after subtracting the pinned increments.
Since those increments have total magnitude at most $CF\sqrt k$,
$$
 \Pr\{d_k>0,\ |Y_k-s|\ge u\sqrt k\}
            \ll_{C,F} k^{-1/2}\exp(-c_{C,F}u^2),\qquad u\ge0.    \tag{12}
$$
For bounded $u$ this follows from (11). For $u>2CF+2$ the
martingale must move by at least $u\sqrt k/2$. Divide its time
interval at $t_j=\lfloor k2^{-j}\rfloor$ through the first zero.
Some piece $[t_{j+1},t_j]$ must contribute at least
$c u\sqrt k\, 2^{-j/4}$ in absolute value for a small absolute
$c>0$. Require survival only through its start. Applying the
conditional bounded increments inequality over the piece and
(11) at its start bounds its contribution by
$$
         O_{C,F}\big(k^{-1/2} 2^{j/2}
                             \exp(-c'_F u^2 2^{j/2})\big).
$$
Here $1+t_{j+1}\ge k2^{-j-1}$ covers the piece starting at zero.
Summation proves (12).

Each realized map $s\mapsto Z_k(s)$ is nondecreasing and differs
from $\lambda s$ by a bounded amount for fixed $k$. Its expected
number of fixed points equals $\operatorname{tr}K$. To every
positive fixed point $d$ assign the largest input $s$ mapped
to $d$. Then $s\ge d>0$, the adjacent gap from $s$ survives,
and $s-Y_k\ge(1-1/\lambda)s$. The assignments are distinct.
For negative fixed points use the smallest input and the gap
on its left, or reflect all paths and interchange the two words.
The proof of (12) applies to either adjacent gap with the
specified endpoint as the start for $Y$. Allowing also zero,
$$
 \operatorname{tr}K
   \ll_{C,F} 1+\frac1{\sqrt k}\sum_{s\in\mathcal L_0}
        \exp\big(-c_{C,F}(1-1/\lambda)^2s^2/k\big)
   \ll_{C,F} 1+\frac1{1-1/\lambda}\ll_F Q
$$
where the final comparison uses $\lambda\le F$ and retains
the earlier dependence on $C$.
Together with (4) and (9) this gives (2).

**Boundary.** Pinning one whole word would cost $k$ dates.
Our argument uses an absolute drift budget of order $\sqrt k$
and the corresponding bound in (11). It gives no lower bound
at a specified residue after pinning all the trits of one word.

[tm]: ../exclude-cycles/TritMass.md
[tc]: ../exclude-cycles/TritCover.md
[mix]: ../exclude-cycles/TritMix.md

[check_pair_trace.py](check_pair_trace.py) compares direct pair
counts with the diagonal and checks minors and principal windows
on small calendars, using exact integers. It does not test the
asymptotic estimates.
