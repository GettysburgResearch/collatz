# Uniform rates on approach to the critical bias

**Explore · PROPOSED.** The tests in [Drift](Drift.md)
can use the local height at each scale, and the comparison
of a pair at one length can be used at all greater lengths.
We give the resulting interpolation, including a diverging
gain in the exponent at the critical bias for $a=3$.

## 1. Bounds

Keep the notation and bias interval of [Tree](Tree.md), shrinking
$\delta_0$ if necessary. Put $\delta=(\alpha-p)_+$ and let
$$
      P(n,p)=\Pr_p(M_\infty>M_n).
$$
The assertions below are uniform in the indicated ranges.
Write $\lambda_0=2$, or take $\lambda_0=2+1/9$ for $a=3$
with the quantitative inputs of [Sparse](Sparse.md).

For any fixed $0<\eta<1/4$,
$$
 n^{-1/3+\eta}\le\delta\le\delta_0
  \quad\Longrightarrow\quad
   P(n,p)\ll\exp(-c_\eta\delta^{-1}\log^{\lambda_0} n).
                                                                    \tag{1}
$$
If $0\le\delta\le n^{-1/3}$ then
$$
   P(n,p)\ll\exp(-c n^{1/3}\log^{2/3}n).                        \tag{2}
$$
In this latter range, for $a=3$ with the same quantitative inputs,
$$
      P(n,p)\le\exp\big(-\omega(n^{1/3}\log^{2/3}n)\big).         \tag{3}
$$
In addition, for each fixed $0<\epsilon<2/27$,
$$
     P(n,p)\ll
       \exp\big(-c_\epsilon n^{1/3}
                         \log^{2/3+2/27-\epsilon}n\big)           \tag{4}
$$
for all sufficiently large $n$ outside a set of dyadic epochs
of density zero, as defined in Sparse §1.

The same rates apply to the probability of a fresh comparison
of uniform siblings at **any** length $j\ge n$, with the bias
range and exceptional epochs determined by $n$.

## 2. A local estimate and its use at every later date

For each desired rate, write $H$ for a constant multiple of the
size of its exponent. We prove that outside a set of iid
length-$n$ words of probability $O(e^{-cH})$, two remaining
words cannot have different final letters and agree in
numerator modulo the power of $a$ given by the lesser of their
grades. This is the case of [Drift (10)](Drift.md) with
$e=U=0$, $V_0=1$. At any equal remaining grades $g_i=0$,
the intercept $D_i$ of Drift (11) is then a nonzero integer
at every cut before the end, by the last mismatch.

For $j\ge n$ a fresh pair of siblings projects to just such
a pair of length-$n$ suffixes, since earlier terms are
multiples of the two suffix grade powers, and the powers
of 2 are units modulo $a$. The two marginal suffixes still
have the iid law. Thus
$$
         \mathbb E_p(1-M_{j-1}/M_j)\ll e^{-cH}.
$$
Sum over $n<j\le e^{cH/2}$, then use the uniform elementary
$O(e^{-c'\log^2 j})$ estimate of Drift (1) at larger $j$.
As $H/\log n\to\infty$, the result is
$\mathbb E_p(1-M_n/M_\infty)\ll e^{-c''H}$. The positive moment
of Tree (1) gives $P(n,p)\ll e^{-c'''H}$ as in Tree §1.
There is no need to require nonexceptional scales at all
later dates in (4).

## 3. Bookkeeping for a good pair

Use Drift §§2–4 with the chosen $H$. The arguments through
(16) there only need $H/\log n\to\infty$, concentration on
every driver interval of length $t$ to grade tolerance
$K\sqrt{tH}$, and the availability of the comparison blocks.
Here we have $H\le n^{1/3+o(1)}$ and may use the reduced
block length
$$
             R_m=\left\lceil C_5(\delta m+\sqrt{mH}
                                              +\log n)\right\rceil
$$
because the offset and terminal exponent are zero.
The argument giving Drift (16) before replacing the coefficient
by $1/8$ gives, for $\sqrt n\le m\le n$,
$$
  G(\lfloor m/2\rfloor)
       \le C H+C\big(\delta+\sqrt{H/m}\big)G(m).                \tag{5}
$$
Here $G(m)$ counts the mismatches in the final $m$ dates with
their log agreement charges and excess off-grade agreements,
as in Drift (3). We can take the second coefficient at most
$1/8$ by decreasing $\delta_0$. These estimates hold outside
the stated exceptions of probability $O(e^{-cH})$ for either
word. All constants in (5) and this probability are independent
of the fixed multiplier on $H$.

Suppose we have reached a suffix with $G\le C'H$.
At most $O(H\log n)$ dates there are mismatches or off-grade
agreements, including all dates with unaligned left cuts.
In an interval of length $M$ starting at a cut of remaining
length $t$ inside this suffix, we use the condition
$$
               \gamma\delta t+C\sqrt{tH}+C\log n\le M/4.        \tag{6}
$$
It gives $\log_2|D_i|\le M/4$ at the starting cut if aligned,
by the termwise bounds of Drift §3. We will pack such intervals
with aligned ends, never ending at the final cut. There are
two tests.

* **Elementary test.** There must be a mismatch in the
  interval. Otherwise $2^M\mid D_i$, contradicting its height
  and nonvanishing. In a consecutive pair of disjoint tests
  of the same length, at least $\log(1+M)$ is charged to $F$
  over their span, precisely as in Drift §4.
* **Signed congruence test at 3.** Take a power of two $M$
  good for $d$ in [Sparse §3](Sparse.md).
  Mark complete aligned agreement runs of length at least
  $n^{1/8}$ and all boundary fragments of aligned runs.
  If at most $M/16$ dates go unmarked, there are at least
  $d-4$ complete long runs by the proof of Drift §5, using
  the explicit $M/16$ budget from Sparse (11). Each such
  complete run costs at least $(\log n)/8$ in $F$ at the
  mismatch following it. The pair has different last letters.
  Across disjoint tests the total unmarked count is
  $O(H\log n+(H+1)n^{1/8})$, since this counts exceptional
  dates and allows one short agreement per mismatch.

Intervals of length $M$ can be placed inside reserved spans
of length $2M$ with both ends aligned whenever
$H\log n=o(M)$, by avoiding the unaligned cuts at both
positions. Use disjoint spans throughout.

## 4. The negative-drift range (1)

Put $H=\xi\delta^{-1}\log^{\lambda_0}n$ with $\xi>0$ small.
We describe a range of dyadic $T$ with $\gg_\eta\log n$
values, each allowing tests on dates with remaining lengths
in $(T,2T]$.

* If $\delta\ge n^{-1/12}$, iterate (5) as in Drift §4 to get
  $G\ll H$ on the final $\lfloor\sqrt n\rfloor$ dates.
  Take $n^{1/3}\le T\le n^{5/12}$.
* If $n^{-1/3+\eta}\le\delta<n^{-1/12}$, iterate (5) just
  24 times. Its second coefficient is $O(n^{-1/12})$ throughout,
  so $G\ll H$ on the final $\lfloor n/2^{24}\rfloor$ dates.
  Take $n^{1-\eta}\le T\le n^{1-\eta/2}$.

In both cases $\delta^3T$ tends to infinity at least as
a positive power of $n$, so $\sqrt{TH}=o(\delta T)$.
Take $M$ the first power of two at least $C_0\delta T$
for a large fixed $C_0$. This gives (6). We may take
$\delta_0$ so small that each range $(T,2T]$ has room for
$\gg\delta^{-1}$ disjoint tests with aligned ends, and at
least four. Indeed $H\log n+H n^{1/8}=o(M)$, since in the
first case $M\gg n^{1/4}$ and $H\le n^{1/12+o(1)}$, and in
the second $M\gg n^{2/3}$ and $H\le n^{1/3+o(1)}$.

For $\lambda_0=2$, pair the elementary tests in each range,
giving $G\gg_\eta \delta^{-1}\log^2 n$. For
$\lambda_0=2+1/9$ take $d=\lfloor\kappa(\log n)^{1/9}\rfloor$.
The $M$'s double successively. At most $O(d^9)$ of them are
bad by [General §4][gen], so $\gg_\eta\log n$ good scales
remain for sufficiently small $\kappa$ depending on $\eta$.
Use the signed test on each, since its unmarked budget holds
even using the aggregate upper bound. This gives
$G\gg_\eta d\delta^{-1}\log^2 n$. In both cases take $\xi$
small enough for a contradiction.

## 5. Near the critical bias

Suppose $\delta\le n^{-1/3}$. Put
$H=A n^{1/3}\log^\lambda n$ with $A>0$ fixed,
$2/3\le\lambda\le1$. For large $n$ equation (5) has second
coefficient $O(\sqrt{H/n})$ in the first two applications,
so $G(\lfloor n/4\rfloor)\ll H$. Use the first power of two
$M$ at least $C_0\sqrt{nH}$ with $C_0$ sufficiently large,
which gives (6) since $\delta n=o(\sqrt{nH})$. Then
$H\log n+Hn^{1/8}=o(M)$, and the final quarter before the
last cut has room for $\gg n/M$ disjoint tests.

The elementary test gives $H\gg n\log n/M$, so
$H\gg n^{1/3}\log^{2/3} n$. Taking $\lambda=2/3$ and $A$
small enough gives (2). Here the constants are independent
of fixed $A$ once $n$ is sufficiently large in terms of $A$.

At 3, if $M$ is good for $d\ge8$ the signed test gives
$$
 H\gg d n\log n/M,\qquad
      d\ll A^{3/2}(\log n)^{3\lambda/2-1}.                      \tag{7}
$$
For $\lambda=2/3$ choose any fixed $A$ and then take $d$
a sufficiently large fixed integer for a contradiction.
The scale is eventually good since there are only finitely
many exceptions for fixed $d$. Since $A$ can be arbitrarily
large and the probability constants of §2 are independent
of this choice, (3) follows.

Finally take $A=1$ and $\lambda=2/3+2/27-\epsilon$.
In epochs $J\le\lfloor\log_2 n\rfloor<2J$ with dyadic $J$,
set $d=\lfloor J^{1/9-\epsilon}\rfloor$.
For large $J$ this contradicts (7) at each good $M$.
There are $O(J^{1-9\epsilon})$ exceptional $M$, each of which
can arise in only a bounded number of these epochs since
$\sqrt{nH}$ increases by at least $2^{2/3}$ on doubling $n$.
This proves (4).

**Scope.** These are estimates on a sampled address. The
quantitative gain from [General][gen] does not rule out a
sparse exceptional deterministic pair. No optimality claim
is made about the exponents or the exceptional epochs.

[gen]: ../cycle-count-dec29/General.md
