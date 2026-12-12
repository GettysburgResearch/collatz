# Displacement and Hamming cost at an arbitrary stopping horizon

**PROPOSED written proof.** A deterministic capacity computed from the
first few rounded powers of \(3/4\) gives the order of a shifted pair's
mean count difference and mean Hamming cost at every horizon. Even
the first few dates after a new carry are included. The underlying
law averages over the starting input. The fixed-source problem for
ordinary positive integers remains open.

For \(T(2x)=x,\ T(2x+1)=3x+2\), write \(Q_t(x)\) for the number of
odd steps among the first \(t\), starting at date 0. Use normalized
Haar measure on \(\mathbb Z_2\). For an integer shift \(h\ge1\), put
\[
 D_t=Q_t(x+h)-Q_t(x),\qquad H_t(h)=\mathbb E|D_t|,\qquad
 H(h)=\lim_t H_t(h),\qquad V_t(h)=\mathbb E D_t^2 .
\]
The statistic \(V_t\) is also the expected Hamming distance of the
two length \(t\) parity words.

The starting point is **PR 232** at
**fa63693e44312363bec66d8d3acb71dd55c68248**,
`research/pointwise-20261212/capacity/CARRIES.md` (1). That paper already gives the
two-sided order of \(H(h)\) from a capacity on carry dates.
We keep its rounding convention and extend it to finite horizons.
Simply deleting the future carry dates in that formula leaves a
problem at the endpoint. A carry would contribute its full weight
even at the first step on which it could matter.

## G1. A formula for every pair of positive integers \(n,h\)

Put
\[
 Y_j=h(3/4)^j,\qquad r_j=\lfloor Y_j+1/2\rfloor,\qquad
 \mathcal D=\{j\ge0:4r_{j+1}\ne3r_j\},\qquad m=1+\max\mathcal D.
\]
Here \(m\asymp1+\log h\), since the last positive \(r_j\) gives
the last carry. For each \(j\in\mathcal D\) we have \(4\nmid r_j\),
since otherwise the next rounding error would be at most \(3/8\)
about the integer \(3r_j/4\). Define
\[
 T_j=2j+v_2(r_j)\in\{2j,2j+1\},\qquad B_j=\sqrt{1+j},\qquad
 W_j(n)=\max(0,\min(n-T_j,\lceil B_j\rceil)).
\]
The deterministic set for the horizon \(n\) is
\[
             E_n=\bigcup_{j\in\mathcal D}
       \{T_j,T_j+1,\ldots,T_j+W_j(n)-1\},
\]
with a zero width giving the empty set. Use \(C(\varnothing)=0\).
For finite nonempty \(F\) in the integers, use the capacity
\[
 K(s,t)=(1+|s-t|)^{-1/2},\qquad
 C(F)=\left(\min_{p}\sum_{s,t}p_s p_t K(s,t)\right)^{-1}
\]
with minimum over probabilities supported on \(F\).

**Theorem G1.** Uniformly, with absolute constants,
\[
 \boxed{\quad H_n(h)\asymp C(E_n),\qquad
         V_n(h)\asymp\sum_{i=1}^n
                    \frac{C(E_i)}{\sqrt{1+n-i}}.\quad}           \tag{1}
\]
Consequently if \(a=v_2(h)\), then for \(1\le k\le\sqrt{1+a}\)
\[
             H_{a+k}(h)\asymp \sqrt k,\qquad V_{a+k}(h)\asymp k.
\]
Indeed the first carry has \(T_j=a\), and its interval covers
a fixed fraction of the \(k\) dates, with the whole set contained
in those dates. The capacity of \(k\) consecutive points has order
\(\sqrt k\). Before or at horizon \(a\), both statistics vanish.
At the other extreme \(E_n\) stabilizes by \(n=4m\), so
\(V_n(h)\asymp\sqrt n\,H(h)\) for \(n\ge8m\).

**Theorem G2.** Inside a gap between carries, the expected count of
new launches beyond \(A\sqrt{1+j}\) dates after \(2j\) is at most
\[
              O(1+(1+j)^{1/4}e^{-cA^2})\qquad(A\ge0).
\]
See §5 for the exact convention. This refines the whole gap budget
of PR 232 CARRIES (2). The proof also gives an elementary uniform
intercept moment at the first tie after any deterministic date.

The specific dependency for the lower bound is PR 230 at
**f5fd2bf15543c05146dcfd4d0561eea82cfcb07b**, under
`research/ordinary-rigidity-20261212/`. We use
`iris/SLICES.md` (1) and §1 with its inputs, including
`altitude/QUADRATIC.md` §1 (2)–(3) and §2, and
`iris/TRIANGLES.md` §2. In particular this proof depends on the
proposed slice theorem in that source and through it on the p-adic
Subspace Theorem. We give the probabilistic estimates, including
versions of `ramanujan/CAPACITY.md` (6)–(7) and the uniform bound of
`iris/DISPLACEMENT.md`, to make clear the stopping and localization
needed here. These estimates and the upper bound are elementary.
The SLICES estimate, used only for the lower bound in G1, has
ineffective constants. The endpoint application in §8 needs slices
of two different widths in the two coordinates. A single late carry
need only show itself on a short interval of dates, while its possible
grades still span a square-root range.

The first open arithmetic question for the uniform sharp order
\(H(h)\gg\sqrt{\log(2+h)}\) is whether \(C(E_{4m})\gg\sqrt m\)
for every \(h\). This remains the question of PR 232 CARRIES §4.
A further, separate obstacle for
Collatz is any transfer to a prescribed ordinary input. In particular
a count along the diagonal \(q=t/2+O(\sqrt t)\) says nothing by itself
about a trajectory that remains near \(q=t/\log_2 3\).

## 1. Elementary capacity facts

For a nonnegative measure \(a\) write \(Ka(s)=\sum_t K(s,t)a_t\).
A minimizing probability \(p\) exists. Moving an infinitesimal part
toward each point of \(F\) shows \(Kp\ge1/C(F)\) on \(F\), with
equality on the support. Between consecutive support points \(Kp\) is
convex, and beyond the extremes it decreases as one moves away. Thus
\(Kp\le1/C(F)\) everywhere, with equality on \(F\). Consequently any
measure with \(Ka\ge1\) on \(F\) has mass at least \(C(F)\), by
integrating against \(p\). Conversely
\[
 \sup_t\sum_{s\le t} K(s,t)a_s\le b\quad\Longrightarrow\quad
           a(F)\le 2b C(F) .                                    \tag{2}
\]
Indeed the energy of the restriction to \(F\) lies between
\(a(F)^2/C(F)\) and \(2b a(F)\). Also
\[
    \sqrt{|F|}\ll C(F)\le\sqrt{1+\operatorname{diam} F}
\]
by testing the uniform measure and by the minimum of the kernel.

For future use, if atoms at \(s,t\) are spread uniformly on
integer intervals of lengths \(u,v\ge1\) starting at the atoms or
one step later, their average kernel is
\[
                \ll(1+|s-t|+\max(u,v))^{-1/2}.                    \tag{3}
\]
When \(|s-t|\) is more than four times the larger length this is
separation. Otherwise sum the kernel over the larger interval.

## 2. Excursions of the grade difference

Reveal the low \(t\) bits of \(x\) by time \(t\), with filtration
\(\mathcal F_t\). Write \(Q_t=Q_t(x)\), using primes for the other arm,
and \(M_t\) for the indicator of different departure parities. In each
prefix the states are affine in the Haar tail, with odd slopes
\(3^{Q_t},3^{Q'_t}\). So \(M_t\) is predictable, meaning here that
it is \(\mathcal F_t\)-measurable. Each arm separately has conditionally
iid fair future departures. The next bit flips both parities. Thus
whenever \(M_t=1\) the jump of \(D\) is a fresh fair sign. Call
\(\{D_s=0,M_s=1\}\) a launch. With \(a(s,r)\) the probability of a
launch at \(s\) with \(Q_s=r\), and \(a_s=\sum_r a(s,r)\), we have
\[
 H_t=\sum_{s<t}a_s,\qquad
 V_t=\sum_{s<t}\Pr(M_s=1).
                                                                    \tag{4}
\]
These are the conditional drifts of \(|D|\) and \(D^2\). A parity
word of length \(k\) determines the input modulo \(2^k\), by successively
recovering fresh bits. In particular the first launch is at
\(v_2(h)\) and \(H(h)\ge1\).

For a launch at \(s\), let \(R\) be the number of physical steps to
the next tie \(D=0\). Uniformly conditional on the prefix, we have
\[
 \Pr(R>k\mid\mathcal F_s)\asymp(1+k)^{-1/2},
 \qquad
 \mathbb E\!\left(\sum_{s\le i<s+\min(k,R)}M_i\mid\mathcal F_s\right)
                   \asymp\sqrt k\qquad(k\ge1).                 \tag{5}
\]
At any nonzero absolute grade gap \(d\), \(l\) more matching departures
force congruence of the states modulo \(2^l\). The difference of slopes
has valuation \(v(d)=v_2(3^d-1)\le 2+v_2(d)\) by repeated squaring.
The conditional probability of this congruence is at most
\(\min(1,2^{v(d)-l})\). The mean wait including the next mixed departure
is at most \(v(d)+2\). Thus the embedded symmetric walk up to the next
tie has no infinite hold and hits zero almost surely.

For any initial nonzero gap, this walk visits absolute level \(d\)
at most \(2d\) times in expectation before zero, by gambler's ruin
from \(d-1\) after a downward step from \(d\). Therefore for the first
tie \(\tau\) at or after any deterministic date \(b\), uniformly in
the starting prefix,
\[
 \mathbb E\!\left(\sum_{i=b}^{\tau-1}\mathbf 1_{\{0<|D_i|\le k\}}
                          \mid\mathcal F_b\right)
        \ll\sum_{1\le d\le k} d(1+v(d))\ll k^2.                 \tag{6}
\]
The last bound follows by counting multiples of powers of two.

Starting from a launch, the probability of still being in this
excursion at absolute level \(d>0\) just after jump number \(i\ge1\)
is \(\ll d i^{-3/2}\exp(-c d^2/i)\). Reflection gives the difference
of the binomial masses for displacements \(d-1,d+1\) in \(i-1\)
steps, and their ratio gives the extra factor \(O(d/i)\). The first
return in jumps has tail \(\asymp(1+i)^{-1/2}\), by summing the
reflection formula. Summing the mean waits against these level
probabilities costs \(O(i^{-1/2})\) at jump \(i\), by the sum in (6)
on dyadic ranges of \(d\). Thus expected physical time through the
first \(j\) jumps or return, whichever comes first, is \(O(\sqrt j)\).
For the first part of (5), at most \(k\) jumps occur in \(k\) dates.
For the upper bound add Markov's inequality for this physical time
with \(j=k\) to the walk survival probability. The second upper bound
follows by summing survival. For the lower bound the expected number
of jumps up to return truncated at \(j\) jumps is \(\gg\sqrt j\).
A limit of \(k\) dates costs at most \(j\cdot O(\sqrt j/k)\) of
this expectation. Take \(j=\lfloor\kappa k\rfloor\) with sufficiently
small fixed \(\kappa>0\) and use the first jump for bounded \(k\).
This proves (5). Partitioning the mixed departures by their launches gives
\[
                  V_n\asymp\sum_{s<n}\sqrt{n-s}\,a_s.           \tag{7}
\]

## 3. A bound for launches far from the central grade

Conditional on any launch prefix, for \(k\ge1\) and any integer \(u\),
\[
 \Pr(R>k,\ Q_{s+k}-Q_s=u\mid\mathcal F_s)
   \ll k^{-1}\exp\!\left(-c\frac{(u-k/2)^2}{k}\right).           \tag{8}
\]
Survival to the midpoint followed by the binomial atom bound on the
remaining suffix pays \(O(k^{-1})\). If \(U=|u-k/2|/\sqrt k\ge1\),
some nonempty block
\([\lfloor k/2^{i+1}\rfloor,\lfloor k/2^i\rfloor)\) relative to the
start has absolute centered count at least
\(c' U\sqrt k\,2^{-i/4}\), by the triangle inequality with \(c'>0\)
sufficiently small. Pay survival to its start by (5), at cost
\(O(2^{i/2}/\sqrt k)\). For \(i=0\) pay the local Gaussian binomial
bound for the specified count on the block after conditioning on
that starting prefix. For \(i>0\) pay Hoeffding's bound on the block
and then the maximal atom on the suffix of length at least \(k/2\).
This costs \(O(k^{-1}2^{i/2}\exp(-cU^2 2^{i/2}))\) including survival.
Summation proves (8).

Write \(Z_s=Q_s-s/2\). For \(U\ge0\), let \(a_s^{U}\) be the
probability of launch with \(|Z_s|\ge U\sqrt{1+s}\). We claim
\[
 \sup_{t\ge0}\sum_{s\le t} K(s,t)a_s^{U}\ll e^{-cU^2}.            \tag{9}
\]
At \(U=0\), use disjointness of the excursions from dates \(s\le t\)
that survive through date \(t+1\), and the lower bound of (5). This
also suffices for bounded \(U\). For \(t/2\le s\le t\) and large \(U\),
consider these same surviving excursions from the indicated launches.
Conditionally at least \(c_0 K(s,t)\) probability survives and has
\(|Z_{t+1}|\ge U\sqrt{1+t}/4\). Indeed failure of the latter requires a
suffix deviation of at least \(U\sqrt{1+t}/4\), and the joint cost
with survival is \(O(K(s,t)e^{-cU^2})\) by summing (8). Disjointness
and Hoeffding at \(t+1\) give the desired estimate on this last half.
In each earlier half-range \(\lfloor b/2\rfloor<s\le b\) with
\(b=\lfloor t/2^i\rfloor\), \(i\ge1\), apply the same result at \(b\).
Replacing the kernel there by \(K(s,t)\) gains \(O(2^{-i/2})\) for
\(b\ge1\). The term \(s=0\) vanishes for \(U>0\). This proves (9).
In particular (2) gives
\[
                     \sum_{s\in F}a_s^{U}
                           \ll e^{-cU^2} C(F).                  \tag{10}
\]

## 4. A uniform moment at the first tie

For the realized parity word write the formal affine expression
\(T^t x=3^{Q_t}2^{-t}x+I_t\), where \(I_0=0\) and
\(I_{i+1}=(3^{b_i}I_i+b_i)/2\) with \(b_i\) the parity at date \(i\).
These intercepts are real nonnegative dyadic rationals. At a tie
the signed state gap is the ordinary integer
\[
                d_t=h3^{Q_t}2^{-t}+I'_t-I_t.                    \tag{11}
\]
Indeed the tail slopes agree and we may compute on ordinary lifts.
The conditional future on the two arms is then the Haar experiment
with shift \(d_t\). Translation exchanges a negative shift for its
absolute value. A zero shift is absorbing at a tie.

For deterministic \(b\) and the first tie \(\tau\ge b\),
\[
 \mathbb E(\sqrt{I_\tau}+\sqrt{I'_\tau})\ll1,\qquad
 \mathbb E\sqrt{|d_\tau|}\ll1+\sqrt h\,\rho^b,\qquad
             \rho=\frac{1+\sqrt3}{2\sqrt2}<1.                  \tag{12}
\]
Indeed for \(P_{i,k}=3^{(Q_{i+k}-Q_i)/2}2^{-k/2}\) the conditional
mean given \(\mathcal F_i\) is \(\rho^k\). The intercept recurrence,
using \(\sqrt{b_i/2}\le P_{i,1}\), yields a uniform deterministic
date bound \(\mathbb E\sqrt{I_b}\ll1\) and
\[
 \sqrt{I_\tau}\le \sqrt{I_b}\, P_{b,\tau-b}
                        +\sum_{i=b}^{\tau-1}P_{i,\tau-i}.
\]
For the first term sum over all lags while dropping the event
\(\tau=b+k\). For the second, if \(\tau=i+k>i\) and \(i\ge b\), we
have \(i<\tau,\ 0<|D_i|\le k\). Retain these predictable conditions
while dropping the others. The resulting bound by (6) is
\(O(\sum_{k\ge1}\rho^k k^2)\). The same proof works for the primed
intercept. In (11) sum the square root of the first term over all
dates at least \(b\) to conclude (12).

For clarity we derive the uniform estimates
\[
 H(h)\ll\sqrt{1+\log(1+h)},\qquad
 H(h)-H_b(h)\ll1\quad\text{if }b\ge64(1+\log_2(1+h)).             \tag{13}
\]
Use \(b=\lceil64(1+\log_2(1+h))\rceil\) first. By (12),
\(\mathbb E\sqrt{\log(1+|d_\tau|)}\le C_1\) uniformly.
The expected number of launches before \(b\) is at most \(\sqrt b\)
by (4) and Cauchy–Schwarz. There are no further launches before
\(\tau\). Hence
\[
 H_n(h)\le\sqrt b+
     \mathbb E[\mathbf1_{\{\tau<n\}}H_{n-\tau}(|d_\tau|)] .
\]
Put \(f(h)=A\mathbf1_{\{h>0\}}+\sqrt{\log(1+h)}\) for \(h\ge0\).
For all sufficiently large \(h\), independently of \(A\ge0\),
\(f(h)-\mathbb E f(|d_\tau|)\gg\sqrt b\). For each of the remaining
finitely many positive \(h\), fusion by \(b\) has positive probability.
For even \(h\) take an even first state to halve the shift. For odd
\(h\ge3\) congruent to 3 modulo 4, take the first state congruent
to 2 modulo 4. After two steps with one odd step each the shift is
\((3h-1)/4\). For \(h\equiv1\bmod4,\ h\ge5\) take the first state
congruent to 1 modulo 4, giving \((3h+1)/4\). These choices reduce
the shift by a factor at most \(4/5\) in at most two steps and leave
a fresh Haar tail. For \(h=1\) take the first state congruent to 2
modulo 16, giving a fused tie in four steps. This fits within \(b\).
Thus a fixed sufficiently large \(A\) gives the same positive lower
bound for \(f(h)-\mathbb E f(|d_\tau|)\) on this finite set. Induction
on \(n\) gives \(H_n\le C f\) for a fixed \(C\), with \(H_n(0)=0\).
Monotone convergence of (4) proves the first part of (13). Restart
at the first tie at or after any indicated date \(b\), using (12)
and this uniform estimate, to obtain the second part.


## 5. G2 and the upper bound in G1

For \(j\in\mathcal D\) let \(j'\) be the next carry index, or
\(+\infty\) after the last one. Our claim G2 is
\[
 \sum_{2j+AB_j\le s<2j'}a_s
                 \ll 1+\sqrt{B_j}\exp(-c A^2)\qquad (A\ge0).     \tag{14}
\]
It suffices to prove this for \(0\le A\le B_j\) since taking
\(A=B_j\) gives \(O(1)\). Put \(l=j+1,\ b=2j+\lceil A B_j\rceil\).
As in PR 232 CARRIES §1, the interval free of further carries gives
\[
 C_*=(4/3)^l r_l,\qquad |C_*-h|\le(4/3)^l/2,\qquad
               4^{j'-l}\mid r_l\quad(j'<\infty).
\]
Indeed \(3^{j'-l}r_l=4^{j'-l}r_{j'}\) when finite, and \(r_l=0\)
otherwise.

Let \(\sigma\) be the first date at or after \(b\) when \(Q\ge l\).
By the conditional mean wait two per missing odd step and a binomial
lower tail bound at \(b\),
\[
       \mathbb E(\sigma-b)=2\mathbb E(l-Q_b)_+
                         \ll B_j\exp(-c A^2).
\]
For bounded \(A\) this follows from the variance, and for large \(A\)
apply Cauchy–Schwarz to \(|Z_b|\) on \(Z_b\le-cAB_j\), using
\(b=O(B_j^2)\). The total expected launches from \(b\) up to but
excluding \(\sigma\) are at most \(\sqrt{\mathbb E(\sigma-b)}\).
Indeed by the drift formula this cost is
\(\mathbb E|D_\sigma|-\mathbb E|D_b|\), and the martingale has
conditional variance at most one per step. First truncate the time
and then pass to the limit.

Let \(\tau\) be the first tie at or after \(\sigma\). There are
no intervening launches. We will need
\[
 \mathbb E(\sqrt{I_\tau}+\sqrt{I'_\tau})
                      \ll 1+\mathbb E(\sigma-b).
\]
The proof of (12) gives this directly. Between \(b\) and \(\sigma\)
in the intercept sum, retain \(i<\sigma\) but drop the constraint on
the full lag \(\sigma-i=k\), paying \(\sum_{k\ge1}\rho^k\) per
expected step. The contribution of \(\sqrt{I_b}\) still costs
\(O(1)\). From \(\sigma\) to \(\tau\) use the conditional form of
(6) and the same occupation argument as in (12), now conditional at
\(\sigma\). Apply this to both arms.

On \(\tau<2j'\) write \(q=Q_\tau\ge l\). The quantity
\[
 3^q2^{-\tau}C_* = 3^{q-l}2^{2l-\tau}r_l
\]
is an integer divisible by \(2^{2j'-\tau}\) if \(j'<\infty\), and
is zero otherwise. Thus the signed shift at the tie can be replaced
by the ordinary integer
\[
           \tilde d=3^q2^{-\tau}(h-C_*)+I'_\tau-I_\tau
\]
up to date \(2j'\) since the parities through that horizon depend
only on the appropriate low bits. We can define the same real
expression off this event for estimates. With
\(\gamma=\log_2 3,\ \mu=1-\gamma/2\), the first term in absolute
value is at most
\(2^{\gamma Z_\tau-\mu(\tau-2l)}\).
The positive part of its binary logarithm has expectation
\(O(1+B_j e^{-cA^2})\). Indeed at \(b\) apply the same binomial
tail estimate as above with the opposite sign and a different
fixed threshold factor. The expected maximal future increase from
\(b\) is bounded by an absolute constant, since the exponential
at rate \((\log 2)/2\) of a lag \(k\) increase has expectation
\(\rho^k\). Sum over \(k\).

Consequently \(\mathbb E\log(2+|\tilde d|)\ll1+B_j e^{-c A^2}\),
using the intercept bound. At the tie the conditional expected
launches through the gap are at most \(H(|\tilde d|)\) on
\(\{\tau<2j'\}\). Taking expectations with (13) and Cauchy–Schwarz
proves (14), reducing \(c\) as necessary. This argument accounts
also for ties that occur arbitrarily late.

For the upper bound of G1 we may now restrict the launches to \(s<n\).
If the first carry is \(j\), then \(h=(4/3)^j r_j\), so \(T_j=v_2(h)\)
and there are no launches before \(T_j\). Thus both sides vanish
when \(E_n\) is empty, and otherwise \(H_n\ge1\) and \(C(E_n)\ge1\).
Let \(M_j\) be the launch mass in \([2j,2j')\cap[0,n)\).
For each \(j\) with \(W_j(n)>0\),
\[
                  M_j\ll\sqrt{W_j(n)} .                          \tag{15}
\]
This uses (14) at \(A=0\) and, for a short remaining horizon,
\(\sum_{2j\le s<n}a_s\ll\sqrt{n-2j}\) by (9). A carry with \(W_j=0\)
can contribute before \(n\) only at \(s=2j=n-1\), costing at most one.

Spread each mass \(M_j\) with \(W_j(n)>0\) uniformly on its interval
in \(E_n\). Write \(M\) for the total mass so spread. By (3) and (15)
the own-interval energy costs \(O(\sum M_j^2/\sqrt{W_j(n)})=O(M)\).
Against interval \(j\) the earlier masses cost at most a constant times
\[
                M_j\sum_{i<j}\frac{M_i}{\sqrt{1+2j-2i}}
                          \ll M_j
\]
with sums over the included carries. Indeed each such earlier launch
was originally at a date \(s\) with \(2i\le s<2j\), so (9) at \(2j\)
applies. Thus \(M^2/C(E_n)\ll M\), giving \(H_n\ll C(E_n)\).


## 6. A local measure at a signal

This is where we use the source theorem SLICES (1) of PR 230.
Call an integer pair \((t_*,q_*)\) a signal when
\(\operatorname{dist}(h3^{q_*}2^{-t_*},2\mathbb Z)\ge1/7\).
Fix large \(j\in\mathcal D\), put \(B=B_j\), and suppose
\[
          |t_*-2j|+|q_*-j|\le 4B .
\]
For every \(1\le U\le B\) there is a probability \(\pi\) on
integer pairs \((t,q)\) with
\[
   |t-t_*|+|q-q_*|\le C_0 U,\qquad
     \operatorname{dist}(h3^q2^{-t},2\mathbb Z)\ge1/7             \tag{16}
\]
such that for all intervals \(I,J\) of lengths at least 1,
\[
 \pi\{t\in I,\ q-t/2\in J\}
  \ll\min(1,|I|/U)^{3/4}\min(1,|J|/U).                           \tag{17}
\]
The constants are independent of \(h,j,U\). We may take \(U\)
sufficiently large, since bounded \(U\) allows the atom at the
signal itself.

Introduce a row offset \(Q_*=100(m+j+1)\), a bit offset
\(P_*=\lfloor\log_2 h-\gamma Q_*\rfloor\), and real
\(X=h2^{-P_*}3^{-Q_*}\in[1,2)\). Use the board of QUADRATIC with
this \(X\), taking the board height \(10Q_*\). Its coordinates obey
\[
 u,v>0,\qquad u+v<10Q_*,\qquad
 t=P_*+\gamma u,\qquad q=u+v-Q_* .
\]
In SLICES coordinates \((u,w)\), \(w=v+\mu u\), the second coordinate
is \(q-t/2\) up to a constant. The target \((t_*,q_*)\) has
\(u=u_*\gg m+j+1\), and with \(Y_*=h3^{q_*}2^{-t_*}\),
\[
             v=v_*=(\log_2 Y_*-\log_2 X)/\gamma\ge-O(1).
\]
We used \(Y_*\ge1/7\). The target is far from the upper board boundary.

We explain how to find an admissible SLICES rectangle of width
\(\asymp U\) within \(O(U)\) of this target. Center a trial
rectangle of width \(U\) and height \(U/32\) in \((u,w)\) at the
point with \(u=u_*,\ v=\max(v_*,10U)\). If all tiles meeting it have
side at most \(U\), it is normal. Otherwise take a meeting tile of
side greater than \(U\). Its completed triangle has inequalities
\(u<h_i,\ v<a_i,\ u+v>b_i\) with \(b_i\ge h_i\). Some point on an
edge is within \(O(U)\) of the target, as follows.

* If \(v_*<10U\), from a meeting point move left to \(u+v=b_i\),
  a distance at most \(v\le11U\).
* If \(v_*\ge10U\) and the target lies outside the open tile, use
  the segment from a meeting point to the target.
* If \(v_*\ge10U\) and the target lies in the tile, use its rational
  center \(Z_i\) from QUADRATIC §1 (3). The number
  \(2^{-\gamma u_*}3^{u_*+v_*} Z_i\) is an even integer since both exponents
  before the sign are integral, \(u_*<h_i\), \(u_*+v_*>b_i\), and
  \(Z_i\in\mathbb Z[1/3]\) has the stated two- and three-adic bounds.
  Its distance from \(Y_*=2^{-\gamma u_*}3^{u_*+v_*}X\) is at most
  \(3^{v_*-a_i}\). Thus \(a_i-v_*\le\log_3 7\). Move up to \(v=a_i\).

In each case the edge point has \(v\ge 8U\). Choose \(R=U/10^5\).
Move a distance at most \(O(10^3R)\) along the edge if necessary
to accommodate a \(w\)-interval of length \(R/32\) with edge margins
of at least \(100R\) at both ends. The change of \(w\) per unit of
edge parameter has absolute value \(1,\mu\) or \(1-\mu\) on the
three edge types. All placements lie well inside the board. Use the
corresponding protected rectangle of SLICES §1 of width \(R\) just
outside this edge. Its left coordinate is at least \(2R\), as required.

Apply SLICES (1) with \(\alpha=3/4\) to the normal or protected
rectangle. A changed bit at position \(p\) on integer row \(k\)
of \(\lfloor X3^k\rfloor\) implies
\(\operatorname{dist}(X3^k2^{-p},2\mathbb Z)\ge1/2\) since bits
\(p,p-1\) differ and \(p>0\). Set \(t=P_*+p,\ q=k-Q_*\).
These are positive integers at this scale. The affine coordinate
changes and support conclusion of SLICES give (16)–(17).

## 7. Potential forced by a measure of signals

Take a point satisfying (16), with \(z=q-t/2\), \(t\asymp j\) and
\(|z|\ll B\). We need the following one-sided version of the
estimate of PR 230, CAPACITY (7).
\[
 \frac1B\ll
 \sum_{s\le t,r}\frac{a(s,r)}{1+t-s}
       \exp\!\left(-c\frac{(z-r+s/2)^2}{1+t-s}\right).           \tag{18}
\]
By (8) the right side, with suitable absolute constants, bounds
the probability of \(Q_t=q\) and either \(D_t\ne0\) or \(M_t=1\).
Use the still surviving launch or the launch at \(t\) in the latter
case when tied.

To see why probabilities of this kind must be large near the indicated
point, condition on \(Q_t=q\). A suffix of length \(i\) is sampled
without replacement with odd proportion \(p=q/t\). Its expected
product of factors \(3^{b_k/2}\) is at most
\((1-p+p\sqrt3)^i\), by expanding and bounding joint odd events by
powers of \(p\). Dividing by \(2^{i/2}\) leaves an upper bound
\(\rho_*^i\) for some fixed \(\rho_*<1\) for large \(j\), since
\(p=1/2+O(1/B)\). The part of \(I_t\) contributed before the last
\(k\) steps has conditional expected square root \(O(\rho_*^k)\),
by the intercept sum used in (12). The primed estimate holds given
\(Q'_t=q\), an event of the same probability as \(Q_t=q\).

If \(Q_t=q\), \(D_t=0\), and the last \(k\) departures matched,
these last contributions cancel. Thus \(|I'_t-I_t|<1/10\) except
on an event of probability \(O(\rho_*^k)\Pr(Q_t=q)\), by applying
the two conditional bounds separately. If also \(M_t=0\), (11)
would yield an even integer within \(1/10\) of \(h3^q2^{-t}\),
contradicting (16). Take \(k\) a sufficiently large fixed integer.
The binomial lower bound gives \(\Pr(Q_t=q)\gg1/B\). Hence the
same order of probability must occur in the union of the active
events considered above at \((t-i,q-e)\) for \(0\le e\le i\le k\).
Applying (8) to these events gives (18), since all the kernels with
bounded shifts are dominated by a constant times the displayed
kernel with a smaller \(c>0\), still using \(s\le t\).

Suppose there is a probability \(\nu\) on such signals with
\(t<n,\ |t-T_j|\ll U,\ |q-j|\ll B\), and the following two widths,
\[
 \nu\{t\in I,\ q-t/2\in J\}
          \ll\min(1,|I|/U)^{3/4}\min(1,|J|/B)
\]
for lengths at least 1 and \(1\le U\le B\). Integrate (18) against
\(\nu\). For fixed \(s,r\) a dyadic band \(d\le1+t-s<2d\)
costs at most
\[
          \ll d^{-1}\min(1,d/U)^{3/4}\min(1,\sqrt d/B)
\]
without the mass factor \(a(s,r)\). Indeed slice \(z\) into strips
of width \(\sqrt d\) around the center and sum their Gaussian tails.
For \(|s-T_j|\ll U\) the sum over the bands is
\(O(1/(B\sqrt U))\). Up to \(U\) it is bounded by a geometric sum
of \(d^{1/4}/(B U^{3/4})\), and afterwards by one of
\(1/(B\sqrt d)\). If \(|s-T_j|\) exceeds a large enough multiple
of \(U\) the only contributing bands have \(d\asymp |s-T_j|\).
Multiplication by \(B\) now proves
\[
           1\ll\sum_{s<n}\frac{a_s}{\sqrt{U+|s-T_j|}}.           \tag{19}
\]
The one-sided restriction in (18) is essential here.

## 8. Interior carries and the last visible carry cluster

Assume \(E_n\ne\varnothing\). Call a visible carry \(j\), meaning
\(T_j<n\), interior if \(n-T_j\ge C_3\sqrt n\), with
\(C_3\) a sufficiently large absolute constant compared with
\(C_0\) in (16). For a sufficiently large interior \(j\) take \(d=j\)
or \(j+1\) with \(\operatorname{dist}(Y_d,\mathbb Z)\ge1/7\).
Such a choice exists since otherwise the nonzero integer
\(4r_{j+1}-3r_j\) has absolute value less than one. The pair
\((2d,d)\) is a signal. Use (16)–(17) there with \(U=B_j\),
so the resulting dates satisfy \(t<n\). Thus (19) shows that
the potential \(Ka^{<n}\), where \(a^{<n}\) denotes the launch
measure restricted to \([0,n)\), is bounded below by a positive
absolute constant on the entire corresponding interval in \(E_n\).
Indeed its length is \(\le 2 B_j\), and use the triangle inequality.
All bounded \(j\) can be treated by adding a unit atom at zero.

If there are no visible non-interior carries we are done. Otherwise
let \(j\) be the **first** such carry. We may suppose \(n\) sufficiently
large, so \(j\asymp n\), \(B=B_j\asymp\sqrt n\). All the corresponding
late intervals are contained in \([T_j,n)\), of length
\(D=n-T_j\ll B\). If the preceding carry \(i\) exists and \(j-i<10B\),
it is interior, with \(B_i\asymp B\), and (19) there bounds the
potential from below throughout this last range. We can suppose
\(j-i\ge10B\), admitting a missing predecessor.

Put \(l=i+1\) when there is a predecessor and \(l=0\) otherwise.
On the carry-free stretch from \(l\) up to \(j\) we have
\[
 C_*=(4/3)^l r_l=(4/3)^j r_j,\qquad
          |C_*-h|\le(4/3)^l/2,\qquad v_2(C_*)=T_j.
\]
For every integer \(q\) with \(|q-j|\le B\), we have \(q\ge l\)
and \(3^q2^{-T_j}C_*\) is an odd integer, since any power of three
in the denominator divides \(3^l\). Moreover
\[
  3^q2^{-T_j}|h-C_*|\le
    \tfrac12\,2^{\gamma B-(2-\gamma)(j-l)}\le 2^{-cB}
\]
since \(j-l\ge 10B-1\) for large \(j\). This gives signals on a
whole vertical line at the **exact date** \(T_j\).

Use a width
\[
               U=\max(1,\min(B,D/(2C_0+2))).
\]
When \(D\le 2C_0+2\) take the uniform distribution on those signals
themselves. This gives the needed two widths \(1,B\). Otherwise
average the measures of (16)–(17) at width \(U\) over all those
signals with uniform weights. Their supports have \(t<n\).
A \(z=q-t/2\) interval of length \(w\ge1\) sees at most
\(O(\min(B,w+U))\) of these measures, because the centers are one
unit apart in that coordinate. Multiplying (17) by the resulting
fraction gives the two-width estimate in §7. Consequently (19)
holds with this \(U\). As \(D\ll U\), the potential is bounded
below by a positive constant throughout \([T_j,n)\).

By §1 this proves \(C(E_n)\ll H_n+1\ll H_n\). Together with §5
it proves the first estimate of (1). For the second use (4) and
(7) and interchange two nonnegative finite sums,
\[
 \sum_{i=1}^n\frac{H_i}{\sqrt{1+n-i}}
 =\sum_{s<n} a_s\sum_{s<i\le n}\frac1{\sqrt{1+n-i}}
 \asymp\sum_{s<n}\sqrt{n-s}\,a_s\asymp V_n .
\]
This completes the proof of G1.
