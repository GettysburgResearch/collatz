# Two sides of one scalar solenoid sample

**Explore · PROPOSED, source-qualified.** The result is about positive
integer escape, with the negative integers used in the proof. Use
[Balanced](Balanced.md), including its dependence on [PR #246,
Transfer §§2,4][transfer]. Additionally use the bounded real density
$F$ of $R$, its bound $F(u)\ll(1+u)^{-2}$ for $u\ge0$, continuity
and strict positivity at positive integers from [Density §§1–3][density].
These are proposed inputs. We do not settle either of the two
escape questions below.

## 1. The two tests

Put $\eta=\log_2 3$, $\delta=1-\eta/2$ and use the joint affine
law $(R,Z)$ from Balanced §1. For a compactly supported Lipschitz
function $h$ supported away from zero take the **scalar** discrepancy
$$
 \begin{aligned}
  j&=N+\lfloor k/\eta\rfloor,\qquad P=3^j2^{-k},\\
  \theta_{j,k}&=\frac{[2^k Z]_{3^j}-2^k R}{3^j}\pmod 1,\\
  A_N(h)&=\frac1N\sum_{k\ge0}\left(
     P\mathbb E\sum_{n\in\mathbb Z} h(P(n+\theta_{j,k}))-\int h
                                                  \right).          \tag{1}
 \end{aligned}
$$
The representative in brackets is the least nonnegative residue.
Each summand uses only a circle projection. Equivalently this is
$L_N(f)/N$ from Balanced with $f(y,r)=h(y-r)$. The latter test
has **unbounded** support in the joint variables. Both that change
and the negative side of the circle matter. For smooth $h$ the
Fourier version is Balanced (3) with $g=1$.

For the ordinary positive shortcut $T(x)=(3^e x+e)/2$,
$e=x\bmod2$, let $E$ be the set of escaping starts. Its logarithmic
density $\rho$ exists, and $\rho=0$ if and only if $E$ is empty.
Take any nonnegative smooth bump $h_+$ with integral one supported
in $(0,\infty)$, and put $h_-(s)=h_+(-s)$. We prove
$$
 \boxed{\begin{aligned}
       A_N(h_+)&=\eta\rho+C_N+o(1),\\
       A_N(h_-)&=\eta+C_N+o(1).
 \end{aligned}}                                                   \tag{2}
$$
The sequence $C_N$ is bounded, nonnegative and independent of the
chosen bump. It tends to zero **if and only if** every positive
integer orbit satisfies $\log(T^t x)=o(t)$.
Thus the difference of the two samples always converges.
The negative side alone tests for an orbit of positive upper
exponential growth rate. The positive side has zero lower limit
precisely when there are no escapes at any speed.

Here is the explicit correction. Write $Q_t(y)$ for the number of
odd departures in the first $t$ steps. Let $U$ be the visit measure
in Balanced §3 of the walk $s_k=k-\eta r_k$, where $r_k$ counts
ones in $k$ fair bits. Put
$$
 W(q)=U([\eta q,\eta(q+1))),\qquad
 C_N=\frac1N\sum_{\substack{y\in E\\ y\ {\rm odd}}} F(y)
            \sum_{1\le t\le\eta N}W(Q_t(y)-N).                    \tag{3}
$$
By Balanced §3, $W$ is bounded, tends to zero at $-\infty$ and
to $\eta/\delta$ at $+\infty$. It is bounded below away from
zero on nonnegative integers. Each such interval contains a
nonnegative integer reached by all-zero bits.

On escape, $\log_2(T^t y)=\eta Q_t(y)-t+O_y(1)$ by reciprocal
packing. If all these orbits have zero upper growth rate, take
$t\le(\eta-\epsilon)N$ first in (3), then let $\epsilon$ tend
to zero, using $\sum F(y)<\infty$ over positive integers.
Conversely, if $\eta Q_t(y)-t\ge\epsilon t$ at arbitrarily large
dates on one escaping odd orbit, set $N=Q_t(y)$. Every term from
$t$ to $\lfloor\eta N\rfloor$ in the inner sum has a positive
lower bound. This proves the speed assertion. Initial even steps
have no effect on it.

## 2. Two sums over ordinary origins

Extend the definitions in Balanced §2 to every **signed odd**
$x$, always using $0,1$ as residues. In particular $Y_t=T^t x$,
$B_i$ is the date of the $i$th return to an odd state, and
$$
 \mathcal T(x)=\{t\ge1:t<\sigma Q_t(x),\
           B_i<\sigma i\ (1\le i<Q_t(x))\},\qquad \sigma=7/4.
$$
An origin has all positive dates in this set. Define $K_+$ to be
the escaping positive origins and $K_-$ to be **all** negative origins.
Use $\Lambda_q(x,du)$ and its limit $\Lambda(x,du)$ from Balanced §2.
These are unnormalized laws of the real mark on the inverse barrier,
at trit depth $q$ into $x$. We claim
$$
   \sum_{x\in K_+}\int\frac{d\Lambda(x,u)}{x-u}
          =\delta(\log 2)\rho,\qquad
   \sum_{x\in K_-}\int\frac{d\Lambda(x,u)}{u-x}
          =\delta\log 2 .                                        \tag{4}
$$

Every escaping positive odd $y$, and every negative odd $y$,
has $B_i(y)-\sigma i\to-\infty$. On the negative side use
$|T^t y|\le3^{Q_t(y)}2^{-t}|y|$ and $|T^t y|\ge1$.
Take the **last** maximum over $i\ge0$, say at $q$.
The odd state $x=T^{B_q(y)}y$ is an origin of the required sign.
The preceding $q$ gaps, read backwards, obey $A_i\ge\sigma i$
for $1\le i\le q$. These descriptions give a bijection. In the
reverse direction require the trits $Z_q\equiv x\pmod{3^q}$ and put
$$
                        y=2^{A_q}3^{-q}(x-Z_q).                  \tag{5}
$$
Successively inverting legal gaps gives odd integers of the
specified sign. The inequalities before and after the cut impose
exactly the last maximum.

For all these words there is an absolute $c>0$, taken below $1/2$,
such that
$$
                    |x-Z_q|\ge c|x|.                            \tag{6}
$$
For negative $x$ use $Z_q\ge0$. For positive $x$ the ratio
$(x-Z_q)/x$ is the product through the first $q$ odd steps of
$3v/(3v+1)$ on the path from $y$. It is bounded below uniformly
by the reciprocal packing on simple paths in [Trit §2](Trit.md).

Let $\Lambda_q^0$ use the real prefix $Z_q$ instead of $R$.
At fixed $x,q$ the sum of $1/|y|$ in (5) equals
$\int |x-u|^{-1}\,d\Lambda_q^0(x,u)$. It tends to the corresponding
integral in (4), since the measures converge and the integrand
is bounded and continuous on the common support by (6).
The costs are $O(1/|x|)$, summable over both sets of origins by
Balanced (4), which works on signed octaves as well.

At fixed $x$, the restriction $|y|\le X$ cuts the sum over $q$
asymptotically at $\log_2 X/(2-\eta)$, with error $o(\log X)$
in total mass. To see this, $A_q/q\to2$ in the sense that
the $\Lambda_q^0$ mass outside any fixed relative tolerance
tends to zero. Indeed the total-clock rows of [Transfer (4)][transfer]
are the sum over $i\le q$ of the defect at depth $i$ convolved
with the ordinary $q-i$ gap sum. The defect norms are summable,
so truncate $i$ and its totals and use the law of large numbers.
The factor $|x-Z_q|$ is bounded above and below for fixed $x$
on the barrier. Also $A_q\ge\sigma q$ and (6) exclude all
$q>C\log X$ uniformly. Hence fixed relative tolerances on the
cut give the claim by taking them arbitrarily small.

Divide the sum through $X$ by $\log X$, sum over $x$ by domination,
and use that the odd negative integers alone have harmonic
coefficient $1/2$. On the positive side adding initial powers of
two doubles the coefficient of the odd starts, by summing the
geometric weights. This proves existence of $\rho$ and (4).
Every escape supplies arbitrarily late unit origins with positive
$\Lambda$ mass as in Balanced §2, proving the assertion about
$\rho=0$.

## 3. The sampled terms after the cut

Write $H_\pm=\int_{\mathbb R_\pm}h$ and $H=H_++H_-$ for a
general test. We will prove
$$
              A_N(h)=\eta(\rho H_+ + H_-)+C_N H+o(1).             \tag{7}
$$
Use the same prefix of length $k$ as in Balanced §4, with
$a=2^{-s}$, $s=s_k$, $m=j-r_k=N+\lfloor s/\eta\rfloor$.
If $m\le0$ the conditional sample in (1) is
$P\mathbb E\sum_{n\in\mathbb Z} h(Pn-aR')$ for a fresh real
tail $R'$. It is bounded independently of the prefix. Indeed
$P/a\le1$, so the periodization of the real density with this
mesh, multiplied by the mesh, is bounded by the tail estimate
for $F$. These dates cost $O(1)$ in the unnormalized sum by
the negative tail of $U$.

For $m>0$ the conditional sample is exactly
$$
         a\sum_{Y\in\mathbb Z}3^m
                 \mathbb E\left[\mathbf1_{Z'\equiv Y\ (3^m)}
                                            h(a(Y-R'))\right].
$$
Apply the first-minimum cut of Balanced §4. For $d>0$ write
$t$ for the inverted prefix length, $x$ for the signed odd input,
$d=Q_t(x)$, $t\in\mathcal T(x)$, and
$$
 z=2^{\eta d-t-s},\qquad
 q=m-d=N+\left\lfloor\frac{-t-\log_2 z}{\eta}\right\rfloor .
$$
The contribution, when $q\ge0$, is
$$
             z\int h(z(x-u))\,d\Lambda_q(x,u).                   \tag{8}
$$
The offset of the affine word has canceled.

As in Balanced, let $l=\lfloor s_+/(4\eta)\rfloor$. Keep only
$d>l/2$ in (8). The shorter part including $d=0$, minus $H$,
costs $o_h(N)$ in total expected absolute value over $k$.
We give details for the unbounded support. Let
$C_0=\sum_{i\ge1}3^{i-1}2^{-\sigma i}$. Uniformly for all targets
$x$ the measure $\Lambda_p(x,du)$ on $u>2C_0+1$ has a density at most
$$
                C 2^{-(\sigma-\eta)p}(1+u)^{-2}.                 \tag{9}
$$
Indeed it is a mixture of real laws of $Z_p+3^p2^{-A_p}R'$ with
$0\le Z_p\le C_0$, $3^p2^{-A_p}\le2^{-(\sigma-\eta)p}$ and
bounded total mass. Use the decay of $F$.

For large $s$ compare the short part with that at depth $l$.
The full depth-$l$ sum is $H+O_h(a3^l)$ by a Riemann sum on a
progression, uniformly in the real mark. Omitting its long part
costs exponentially little as in Balanced §4. At a fixed short
prefix of $d$ gaps and total $t$, the legal progression for $Y$
has spacing $3^d$, so the progression for $x$ has spacing $2^t$.
This includes $d=t=0$ with $x=Y$. Use (8). Here $z2^t=a3^d\le1$.
On bounded $u$ only $O_h(1/(z2^t))$ of these $x$ can contribute.
Insert a fixed Lipschitz cutoff equal to one through $2C_0+1$ and
vanishing above $2C_0+2$. The bounded Lipschitz comparison in
Balanced §2 shows that replacing depth $m-d$ by $l-d$ on these
tests costs $O_h(2^{-t}(1+l)^{-4})$ per prefix. For the discarded
tails use (9) and the same count at each $u$. The integrable
majorant there is independent of $x$. Sum the gap probabilities
$2^{-t}$, then sum over $d\le l/2$. These errors are summable in
expected visits by Balanced §3. For bounded $s$ the bounded short
depths cost $O_h(1)$ by the same counting and (9). For large
negative $s$ the short part consists only of $d=0$, $z=a$.
Now $|h(a(x-u))|$ can be nonzero for only boundedly many $x$ at
bounded $u$. We use a tilted walk to control these terms.

It suffices to bound the short part on $s<0$ by $o_h(N)$
in total expected absolute value. The measure
$2^{-s}U(ds)$ has bounded mass on unit intervals. This is the
visit measure of the same walk with bit-one probability $3/4$, of
strictly negative drift. The Stirling proof of Balanced §3 applies
after reflection. Only $s\ge-\eta N$ is relevant. At bounded $u$
the finite list of $x$ contributes $o_h(1)$ after dividing out
$a$ as $-s,m\to\infty$ since the limiting measures have no atoms
by [Transfer §4 (7)][transfer]. The intervals here have length
$O_h(1/a)$ about those integers. The large-$u$ tail divided by
$a$ tends to zero by (9). At either end use the bounded estimate
after division by $a$. Averaging on this interval of length
$O(N)$ against the tilted visit measure proves the required
$o_h(N)$ estimate before normalization.

## 4. Summation over sources and signs

We now treat the retained part of (8). The same absolute
estimates prove convergence of the series of discrepancies
in (1), for fixed $N$. Constants may depend on the test. For
$x<0$ use the whole integral as the far part. For $x>0$ take
the far part to be $|x-u|\ge c x/2$, with $c$ from (6).

In the far part the support forces $z\ll1/|x|$. Also
$z\le 2^{\eta N-t}$ by $q\ge0$. By the unit interval bound
on $U$, the absolute cost summed over $k$ at fixed $x,t$ is
$$
               O\big(\min(1/|x|,2^{\eta N-t})\big).                \tag{10}
$$
Indeed $z$ is a geometric function of $s$.
Since $s<8\eta(d+1)$ for a retained term, these conditions imply
$t\gg\log|x|$ for large $|x|$. Thus the total cost per $x$ after
division by $N$ has a summable majorant by Balanced (4).

For every sufficiently large positive $x$ the near part has
density in the real mark bounded by $C2^{-(\sigma-\eta)q}/x^2$
by (9). The same bound with an absolute constant holds for
**every escaping** $x>0$. Indeed (6) on each legal prefix
ensures $u-Z_q\ge cx/2$ in this part, so the density estimate
follows by scaling $F$. Thus the factor $z$ in (8) is absorbed
by the integral in $u$. A specified $q$ restricts $s$ to one
interval of length $\eta$, so summing over $k$ and $q$ costs
$O_h(1/x^2)$ per date $t$. The near part vanishes for
$t>\eta N+\log_2 x+O_h(1)$ since $h$ vanishes near zero.
This gives another summable majorant after normalization.

The finitely many exceptional positive $x$ here are eventually
periodic. In fact every fixed eventually periodic positive $x$
has vanishing normalized contribution. To see this use the
**whole** integral (8) with
$z=2^{\eta d-t}2^{-s}$. On a positive cycle the multiplier over
a lap is strictly below one since the affine offset is positive.
Consequently $2^{\eta d-t}$ decays exponentially in $t$ on a
periodic tail. The tilted visit measure $2^{-s}U(ds)$ has finite
mass on $s\ge0$ and bounded mass per unit interval on
$-\eta N\le s<0$. With $t$ fixed, the integrals without $z$
tend to zero when both $-s$ and $q$ tend to infinity, by
non-atomicity as in §3. This gives zero after division by $N$
at fixed $t$, with the exponential majorant allowing summation.
For all other starts with only finitely many active dates use
(10) and the near-part bound.

## 5. Limit in the far part

It remains to use $x\in K_+\cup K_-$. For every such $x$,
$$
                      \eta Q_t(x)-t\longrightarrow+\infty .
$$
On positive escape this follows from the formula for $w_t$.
On negative escape use $|Y_t|\le 3^{Q_t(x)}2^{-t}|x|$.
On a negative cycle the multiplier over a lap is strictly
above one by the same affine offset argument with reversed sign.

Fix $x$ and let both $t$ and $\eta N-t$ tend to infinity.
Restrict $z$ to a compact subinterval of $(0,\infty)$.
Small $z$ can be discarded with arbitrarily small error by
the geometric sum in (10), and $z$ is bounded above here.
On this compact range $q\to\infty$ and the long-term condition
$d>l/2$ holds eventually. The measure $\Lambda_q(x,du)$ may be
replaced by $\Lambda(x,du)$ using Balanced §2. The boundary of
the far region is separated from the limiting support by (6).
Use the translated visit limit of Balanced §3 in
$s-(\eta d-t)$, and then exhaust the range of $z$.
The limit of the far part at this date is
$$
  \frac{1}{\delta\log 2}
       \int\!\int_{0}^{\infty} h(z(x-u))\,dz\,d\Lambda(x,u)
   =\frac{H_{\operatorname{sign} x}}{\delta\log 2}
        \int \frac{d\Lambda(x,u)}{|x-u|}.
$$
Dates beyond $\eta N$ have total cost $O(1)$ for fixed $x$
by (10). Average the interior limits and sum over $x$ by
the majorant of §4. Equation (4) gives the first term in (7).

## 6. Limit in the near part

Only $x\in K_+$ remain. For fixed $q$ the density of
$\Lambda_q(x,du)$ is continuous at $x$ with value
$$
 \lambda_q(x)=
    \sum_{\substack{\text{legal reverse words of }q\text{ gaps into }x\\
                   A_i\ge\sigma i\ (1\le i\le q)}} F(y),         \tag{11}
$$
where $y$ is (5). In fact the weight $3^q2^{-A_q}$ cancels
exactly with the density scaling. Continuity of $F$ at positive
integers applies and the bound from (6) in §4 gives a summable
majorant on the whole near interval, word by word.

At fixed $q$ the constraint on the walk is
$$
                  \eta(d+q-N)\le s<\eta(d+q-N+1).
$$
As $t$ and $\eta N-t$ tend to infinity, the long-term condition
is automatic on this interval and $z\to\infty$ uniformly there.
By (11) the near part of (8) becomes $H\lambda_q(x)+o(1)$.
The interval has visit mass $W(d+q-N)$, uniformly bounded.
Use the near-part bounds of §4 for the ends of the time
interval and for summation over $x,q$. After normalization the
near part is therefore
$$
 \frac HN\sum_{x\in K_+}\sum_{q\ge0}\lambda_q(x)
           \sum_{1\le t\le\eta N} W(Q_t(x)+q-N)+o(1).
$$
Undo (11) by the unique last maximum from §2.
For each resulting $y$ the time shift $B_q(y)$ is fixed and
$Q_{t+B_q(y)}(y)=Q_t(x)+q$. It costs $o(1)$ in the normalized
sum, first at fixed $y$ and then by domination using the weights
$F(y)$. This proves (7) and hence (2).

**What remains open.** Proving $A_N(h_-)=\eta+o(1)$ would
eliminate positive upper exponential growth. The identity $A_N(h_+)-A_N(h_-)\to-\eta$ would exclude every
escape by itself. There is no consequence for positive cycles.

## Bounded replay

Run `python -X utf8 -B research/escape-dec29/check_sides.py`.
With the finite tails of [Balanced](Balanced.md), this compares the
circle projection in (1) and the signed ordinary terms in (8) for 126
prefixes. It checks the last maximum and (5) through twelve odd steps
on 512 positive and negative launches. The replay checks algebra,
not the imported estimates or the limits in (2).

[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[density]: https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DENSITY.md
