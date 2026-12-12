# A uniform lower bound for the capacity of an additive displacement

**Proposed written theorem.** Let \(T(2n)=n,\ T(2n+1)=3n+2\), let
\(Q_t\) count odd departures in t steps, and let x have independent
fair low binary digits. Each observation through t uses only the
residue of x modulo \(2^t\). For integral \(h\ne0\), set
\[
 H(h)=\lim_{t\to\infty}\mathbb E\,|Q_t(x+h)-Q_t(x)| .
\]
For every \(\epsilon>0\),
\[
 \boxed{\quad
 (1+\log|h|)^{1/4-\epsilon}\ll_\epsilon H(h)
                    \ll (1+\log|h|)^{1/2}.
 \quad}                                                          \tag{1}
\]
The upper bound follows from scalar absorption. The lower bound uses
the binary digits of **ordinary powers of three**, via
[QUADRATIC (1)](../altitude/QUADRATIC.md). In fact the lower bound
already holds at a date of size \(O(1+\log |h|)\). Its mechanism is
a stretch of order \(\sqrt{\log |h|}\) dates near the usual time
to contract the displacement to unit size. On this stretch, the
fluctuations of the first arm's grade sample a whole two-dimensional
board of bits of \(h3^q\).

By [INTERFACE](INTERFACE.md), (1) applies also to the exact leading
constant for change of an ordinary binary orbit label. For a label
of mean \(0<p<1\) invariant above a fixed cutoff,
\[
 \lim_{X\to\infty}\sqrt{\log_2 X}\,
       \Pr_{X\le x<2X}\{f(x+h)\ne f(x)\}
       =4\sqrt{\mu/\pi}\,p(1-p)H(h),\qquad
                 \mu=1-\tfrac12\log_2 3 .
\]
Consequently these limiting coefficients tend to infinity as
\(|h|\to\infty\). Here the X-limit is taken at each fixed h.
The existence of a nonconstant exact invariant label is open.

## 1. Two grade martingales

By translation of the binary source suppose \(h>0\), and put
\[
       Q_t=Q_t(x),\quad Q'_t=Q_t(x+h),\quad D_t=Q'_t-Q_t .
\]
Let \(M_t\) indicate a mixed departure, namely different parities
at date t. This indicator is determined by the t low bits, since
the fresh bit flips both parities. Therefore \(D_t\) is a martingale
with change either zero or a fair sign, and
\[
     \mathbb E(D_b-D_a)^2=\mathbb E\sum_{a\le t<b}M_t
                                \qquad(0\le a\le b).               \tag{2}
\]
Its absolute value is a submartingale. By the scalar absorption
estimate [INTERFACE (3)](INTERFACE.md), failure to have joined by t
has probability at most \(C\sqrt{(1+\log h)/(1+t)}\). Once the
pair has joined, neither \(D_t\) nor \(M_t\) can be nonzero.
Sum the bound for \(M_t\) in (2) to get
\(\mathbb E D_t^2\ll\sqrt{t(1+\log h)}\). Apply Cauchy–Schwarz on
the event of nonjoining to get the upper bound in (1), and hence
existence of the limit. We have \(H(h)\ge1\) from the first mixed
departure. It suffices to work with \(m=\log_2 h\) large below.

## 2. An observed bit change needs a nearby mixed departure

For a positive integer y write \(b_t(y)=\lfloor2^{-t}y\rfloor\bmod 2\),
with bit zero the least significant. Fix an absolute \(C_0>2/\mu\).
Let \(J=\lceil C_1\log m\rceil\) with a sufficiently large absolute
constant. Except on an event of probability \(O(m^{-4})\), for
**every** \(J\le t\le C_0m\),
\[
   b_t(h3^{Q_t})\ne b_{t-1}(h3^{Q_t})
      \quad\Longrightarrow\quad
                    \sum_{t-J\le j<t+J}M_j\ge1 .                  \tag{3}
\]

Indeed suppose there is no such mixed departure. If \(D_t\ne0\),
the conditional probability of J further identical bits is at most
\(2^{v_2(3^{|D_t|}-1)-J}\). Equality of the J parity letters is
equivalent to congruence of the two states modulo \(2^J\) by the
parity-word bijection. On the t-bit prefix the states have odd
slopes \(3^{Q_t},3^{Q'_t}\) in the common unread tail, giving the
bound by solving one linear congruence. The valuation is 1 for
odd gaps, \(2+v_2(D_t)\) for even nonzero gaps. Thus the probability
is \(O(m2^{-J})\), small enough after summing over the dates.

For the zero-gap case use the nonnegative real intercepts in
\[
             T^t y=3^{Q_t(y)}2^{-t} y+E_t(y),\qquad y=x,\ x+h .
\]
These identities can be evaluated on any positive lift of the
binary prefix. The intercept is determined by the parity word,
starts at zero, and updates by \(E\mapsto(3^e E+e)/2\) at parity e.
Each arm's tape is marginally fair. Thus
\(\sup_t\mathbb E\sqrt{E_t}\ll1\) by the contraction in
[INTERFACE (9)](INTERFACE.md). With probability \(1-O(m^{-5})\)
both intercepts stay at most \(m^{16}\) through the horizon.
Also, simultaneously on every interval of J dates, each arm
has at most \(0.55J\) odd departures with the same probability
bound, by a binomial tail and the union bound after increasing
\(C_1\).

On the preceding J common departures the difference of intercepts
therefore contracts by a factor at most
\((3^{0.55}/2)^J\), leaving absolute value less than \(1/4\).
If \(D_t=0\) and the next parity agrees, the integer state gap
is even. Hence \(h3^{Q_t}2^{-t}\) lies at distance less than
\(1/4\) from an even integer. Its two bits in positions zero
and minus one agree, proving (3).

## 3. Reading a board with one random grade

Put \(\gamma=\log_2 3\) and choose
\[
            B=\lfloor\sqrt m\rfloor,\qquad
            q_0=\lfloor m/(2\mu)\rfloor,\qquad
            p=\lfloor m+\gamma q_0\rfloor.
\]
Then \(p=2q_0+O(1)\). Normalize
\(Y=h3^{q_0}/2^p\in[1,2)\). By QUADRATIC, for every fixed
\(0<\delta<1\),
\[
         \sum_{0\le j<B} R(\lfloor Y3^j\rfloor)
                               \gg_\delta B^{2-\delta}.            \tag{4}
\]
Here R counts changes with zero padding. After dropping at most
two changes per row, each term observed in (4) is a pair
\((q,t)\) with
\[
 \begin{gathered}
 q_0\le q<q_0+B,\qquad p+1\le t\le p+\lceil\gamma B\rceil+1,\\
               b_t(h3^q)\ne b_{t-1}(h3^q).
 \end{gathered}
\]
Indeed division by \(2^p\) simply deletes the lower p bits.
Throughout this rectangle \(t\asymp m\) and
\(|q-t/2|=O(\sqrt m)\), so
\(\Pr(Q_t=q)=2^{-t}\binom tq\gg1/B\) by Stirling's formula.
Sum over the observed pairs. At a given t the different q
events are disjoint. Thus the expected number of dates in the
rectangle where the premise of (3) holds is
\(\gg_\delta B^{1-\delta}\).

Let \([a,b)\) be the integer date interval in this rectangle
enlarged by J dates at both ends. It has length \(O(B)\).
On the good event (3), each mixed departure in it pays for at
most \(2J\) observed dates. The exceptional cost is
\(O(Bm^{-4})\). By (2),
\[
         \mathbb E(D_b-D_a)^2\gg_\delta B^{1-\delta}/\log m.      \tag{5}
\]

## 4. Returning to the capacity

Put \(Z=D_b-D_a\). Azuma's inequality on this interval gives
\(\mathbb E Z^4\ll B^2\) by integration of the tail.
Interpolation and (5) yield
\[
 2H(h)\ge\mathbb E|Z|
      \ge\frac{(\mathbb E Z^2)^{3/2}}{(\mathbb E Z^4)^{1/2}}
      \gg_\delta B^{1/2-3\delta/2}(\log m)^{-3/2}.
\]
This proves the lower bound of (1), taking \(\delta\) small.
One can replace \(H(h)\) in this display by \(\mathbb E|D_b|\)
by submartingality. The calculation also gives the effective
lower estimate
\[
             H(h)\ge m^{1/4}\exp\!\left(
                       -C\frac{\log m}{\log\log\log m}\right)
\]
for all sufficiently large m on using [EFFECTIVE (1)](EFFECTIVE.md)
in place of (4).

The argument requires a board near the top of the shifted powers.
It leaves a gap between the exponents \(1/4\) and \(1/2\) in (1).
It does not exclude long stretches of matching parities at earlier
dates.

## Lean verification boundary

[Displacement.lean](Displacement.lean) uses Lean and Mathlib 4.36.0.
It checks on the actual shortcut iterates the bit obstruction for
a common-grade block with contracted intercepts, equation (2) for
arbitrary finite windows under the exact binary averages, and a
fourth moment bound of \(3(b-a)^2\) by direct averaging. In particular,
for every positive upper bound K on the final absolute-gap mean,
the theorem named obstruction proves
\[
    \left(\mathbb E\sum_{a\le t<b}M_t\right)^3
                              \le 12K^2(b-a)^2 .
\]
It also proves monotonicity of the absolute-gap mean, its identity
with the expected number of mixed departures from zero, and its
value one just after the first mixed departure. The probability
estimates in §2, counting in §3 and asymptotics remain written
arguments. The finite calculations do not use an imported merger
theorem.
