# A finite late window measures individual first visits and their moments

**Explore · PROPOSED, source-qualified.** We use the record estimates
of [PR 251, Flux][flux] and [Octaves][oct] and the ordinary Gaussian
law in [Routes §3](Routes.md) with their stated inputs. Every
experiment in §§1–2 stops after $6n$ ordinary shortcuts. The
criteria concern the times of actual visits, including a single
exceptionally late launch. They impose no requirement that a
nonvisitor should visit.

## 1. Window and maximal atom

Write $T(2x)=x$, $T(2x+1)=3x+2$, and $\tau(x)$ for first visit
to a fixed positive integer $b$, infinite on misses. Use binary
logarithms unless indicated. Set
$$
 \gamma=\log 3,\qquad \mu=1-\gamma/2,\qquad
 c=\ln(2/\sqrt3),\qquad a=5-1/\mu>0 .
$$
Sample $X$ uniformly on the ordinary $n$-octave
$[2^n,2^{n+1})$. Record a strict new high of $11i-20Q_i(X)$,
starting with a record at zero, where $Q_i$ counts odd
departures through the first $i$ steps. Fix a sufficiently
large integer cutoff $L\ge\max(2,b)$ as in Flux (4).
Let $Y$ be the last record state above $L$ before stopping
at a record at or below $L$, including the possibility of no
next record. The set of possible terminals is $\mathcal U\cup
\mathcal B$ of Flux §1.

On hits this information needs only the path through $\tau$.
Indeed a strict record above $L$ has **all** earlier states
above $L$ by the strict suffix contraction of Flux (5).
Consequently for a hit among large launches the finite
experiment reads $Y$ as the last strict record above $L$
through the hit. Put
$$
        u_n=\Pr(5n<\tau(X)\le6n),\qquad
        v_n=\max_y\Pr(5n<\tau(X)\le6n,\ Y=y).
$$

Let $\mathcal Y$ be the terminals with $\tau(y)<\infty$ and
$\mathcal Y^\times$ its elements prime to three. Write
$H(y)$ for the limiting incoming record weight of Flux §1.
For every $p>0$ we obtain
$$
 \boxed{\begin{aligned}
 \limsup_n n^p v_n
    &=\frac{1}{c\,a^p}
           \limsup_{y\to\infty,\ y\in\mathcal Y^\times}
                           \tau(y)^p H(y)\\
    &\asymp
           \limsup_{x\to\infty,\ \tau(x)<\infty}
                           \frac{\tau(x)^p}{x},\\[2mm]
 \limsup_n n^p u_n
    &\asymp
       \limsup_{T\to\infty} T^p
          \sum_{\substack{y\in\mathcal Y\\T\le\tau(y)\le2T}}
                                  \frac1y .
 \end{aligned}}                                                    \tag{1}
$$
Constants may depend on $p,L,b$. We allow zero and infinity
and assign zero to an eventually empty nonnegative tail.
In particular
$$
   \sqrt n\,v_n\to0
   \quad\Longleftrightarrow\quad
      \tau(x)=o(x^2)\quad\text{along all hits}.
$$
No lower bound on an unknown failure density enters these tests.

## 2. Capped moments

Let $p_b$ denote the ordinary density of hits. For
$G\sim\mathcal N(0,\gamma^2/(4\mu^3))$ define
$$
  C_r(n)=\mathbb E\left[
   \left|\frac{\tau(X)-n/\mu}{\sqrt n}\right|^r
                  1_{\{\tau(X)\le6n\}}\right],\qquad r>0 ,
$$
using zero on excluded inputs. Then
$$
       C_{2p}(n)\to p_b\,\mathbb E|G|^{2p}
        \quad\Longleftrightarrow\quad
                 n^p u_n\to0 .                                  \tag{2}
$$

Thus even the **absolute first moment** in the capped
experiment, if it has the Gaussian limit, rules out
superquadratic delays and forces the stronger summation
condition on the right of (1) with $p=1/2$. Moreover these
three statements are equivalent.

* The capped Gaussian limits hold for all positive orders.
* The same holds with the cap removed and every finite visit
  included.
* Along all hits, $\tau(x)=x^{o(1)}$ as $x\to\infty$.

The Gaussian limit in distribution is an input. None of
these moment assertions is deduced merely from that limit.

## 3. Incoming estimates

Write $J$ for the date of $Y$. On visits we have exactly
$$
                  \tau(X)=J+\tau(Y).
$$
The shift is valid even when $Y$ is the initial launch,
and an incoming path to $Y$ cannot already have visited $b$.
Flux §§1,4 and Octaves §§1–2 give the following estimates.
For $y\in\mathcal Y$, write $N_y=n-\log y$.
$$
 \begin{aligned}
 \sum_{\substack{y\in\mathcal Y\\ y>R}}\frac1y
     &\ll R^{-\eta}\qquad(\eta>0),\\
 \Pr(Y=y)&\ll1/y,\qquad
    \Pr(Y=y)=H(y)/c+o(1/y)\quad(N_y\to\infty),\\
 H(y)&\asymp1/y\quad(3\nmid y),
                    \qquad H(y)=0\quad(3\mid y).
 \end{aligned}                                                    \tag{3}
$$
The first estimate includes nonunits by the actual word count
in Flux §4. The approximation in the second is uniform.
We will also use, for every $r>0$,
$$
 \mathbb E\left[
      |J-N_y/\mu|^r 1_{\{Y=y\}}\right]
       \ll_r (1+\max(0,N_y))^{r/2}/y.                            \tag{4}
$$

Indeed on date $t$ and grade $j$ the octave condition gives
$t-\gamma j=N_y+O(1)$ and $j\le.55t$, so for $N_y$ large
$t\asymp N_y$. By Octaves (3)–(4), each pair has probability
$$
  \ll_A\frac1{y\sqrt{1+t}}
          (1+|j-t/2|/\sqrt{1+t})^{-A}
$$
for every fixed $A$. Only boundedly many $j$ occur for
each $t$, and
$\gamma(j-t/2)=\mu t-N_y+O(1)$. Sum with $A$ large for
(4). Bounded $N_y$ permits only bounded dates, and
$Y\le X$ since strict record segments decrease above $L$.

### Accounting for nonunits

A terminal $y>2L$ is odd, since otherwise the next step
is a record above $L$. When such a $y$ is divisible by
three, put $z=Ty$ and let $w$ be the last record above
$L$ starting at $z$, at date $h$. Then $w\in\mathcal
Y^\times$, since $z$ and every subsequent state are
units. The record bounds give
$$
     w\le z\le 2y,\qquad
     \tau(w)=\tau(y)-1-h,\qquad h\ll1+\log y .
$$
We claim
$$
   \sum_{\substack{y>2L,\ y\in\mathcal Y,\ 3\mid y\\
                         \text{mapped to }w}}\frac1y
                                      \ll\frac1w.                 \tag{5}
$$
The strict record path from $z$ to $w$ stays above $L$,
and the score at $z$ from $y$ is $-9$. If the score at
$w$ from $z$ exceeded nine there would be a further strict
record above $L$ from $y$. Hence $11h-20Q_h(z)\le9$.
At each $h,j$ the incoming sum of $1/z$ for strict records
ending at $w$ is bounded by

$$
      \frac{C_A}{w\sqrt{1+h}}
             (1+|j-h/2|/\sqrt{1+h})^{-A}
$$
by Octaves (3), as in [Dates (3)](../Dates.md).
The imposed grade is at least $.55h-9/20$. Summing over
$h,j$ with $A$ large gives $O(1/w)$. Since $y\mapsto Ty$
is injective on odd inputs and $1/y\le2/z$, this proves (5).

It follows that the last limsup in (1) is comparable with
the version restricted to units. For $T\le\tau(y)\le2T$
remove $y>2^{\sqrt T}$ at exponentially small cost in
$\sqrt T$ by (3). For the remaining nonunits of large size,
$\tau(w)\in[T/2,2T]$ for large $T$. Use (5) and the two
dyadic windows covering that interval. Boundedly many small
$y$ are irrelevant in the limit.

## 4. Proof of the window tests

First consider the maximal atom. In the upper bound discard
$y>2^{\sqrt n}$ at negligible cost by (3). For each remaining
$y$,
$$
        |J-n/\mu|\le n^{3/4}
$$
except for mass $O_A(n^{-A}/y)$ for any fixed $A$, by (4).
A contribution to $v_n$ therefore requires
$$
            an-n^{3/4}<\tau(y)
                  \le(a+1)n+n^{3/4}
$$
apart from those errors. The nonunit case has exponentially
small mass here since an incoming word to a nonunit has
only even departures, forcing $X=2^J y$ with $J\ge
n-\sqrt n$. For each unit (3) gives relative error $o(1)$.
Thus $n^p$ times that mass is at most
$(1+o(1))\tau(y)^p H(y)/(c a^p)$, up to negligible errors.
Every contributing $y$ tends to infinity. This proves the
upper bound with the displayed constant.

For the lower bound take units along any sequence with
$\tau(y)^p H(y)$ bounded below by a positive constant,
so $\log y=O_p(\log\tau(y))$. Set
$$
           n=\lfloor(\tau(y)-\tau(y)^{7/8})/a\rfloor .
$$
Then both margins inside the window exceed $n^{3/4}$
for large $y$, and $n/\tau(y)\to1/a$. By (3)–(4) the
observed mass of this atom is $(1+o(1))H(y)/c$, proving
the exact limsup. If the right side is zero the upper
bound already suffices.

To pass to all hits, start at any $x$ with
$\tau(x)^p/x$ bounded below on an unbounded sequence.
Run through the first odd departure to the unit $z$,
then to the last record $w$ above $L$. The first leg
takes at most $1+\log x$ steps and $z\le2x$. A bounded
$z$ is impossible for large $x$ on the chosen sequence
since only finitely many remaining times would occur.
The record leg takes $O(1+\log x)$ steps. We have
$w\le2x$, $w\in\mathcal Y^\times$ and
$\tau(w)\sim\tau(x)$, so $w$ tends to infinity. This
gives the comparability in (1) using (3). The opposite
comparison is immediate by restricting the launches.

For $u_n$, the same upper bound on admissible $\tau(y)$
restricts it, outside negligible total errors, to a
fixed finite number of dyadic windows with endpoints
comparable to $n$. Sum (3) on them. For the lower bound
take $n=\lfloor3T\rfloor$, $T\le\tau(y)\le2T$,
$y\le2^{\sqrt T}$ and $3\nmid y$. Both margins inside
$[5n,6n]$ after adding $n/\mu$ are bounded below by
a fixed positive multiple of $n$. By (3)–(4) each
such terminal contributes $\gg1/y$ to $u_n$.

Restore the larger terminals by (3) at negligible cost
and use the reduction (5) to include nonunits. This
completes (1).

## 5. Proof of the moment tests

On hits write the normalized clock as
$$
      \frac{J-n/\mu}{\sqrt n}+\frac{\tau(Y)}{\sqrt n}.
$$
The first summand restricted to hits has uniformly bounded
absolute moments of every fixed order by (3)–(4) and
$\sum_{\mathcal Y}(1+\log y)^A/y<\infty$.
The second tends to zero in probability on hits by (3)
and finite truncation. By the one-arm law of Routes (2),
the first summand therefore has all absolute moments
converging to the Gaussian moments with the factor $p_b$.
The same holds with the additional restriction to
$\tau(X)\le6n$, since the proportion of visits excluded
tends to zero.

If $n^p u_n\to0$, (1) gives
$$
        \sum_{\substack{y\in\mathcal Y\\ T\le\tau(y)\le2T}}
                   1/y=o(T^{-p}).
$$
Sum on dyadic times through $6n$ to obtain
$$
 n^{-p}\sum_{\substack{y\in\mathcal Y\\ \tau(y)\le6n}}
                  \tau(y)^{2p}/y=o(1).
$$
Indeed a window with lower endpoint $T$ costs
$o((T/n)^p)$ as $T$ grows, and each fixed initial segment
costs $O(n^{-p})$. By (3) the second normalized summand
on the capped event has vanishing absolute moment of order
$2p$. By the triangle inequality when $2p\ge1$ and
subadditivity otherwise, this proves convergence in (2).
Conversely, convergence of that moment and the distributional
limit imply uniform integrability at that order, by taking
bounded continuous truncations of the power. Throughout the
late window the absolute normalized value is at least
$a\sqrt n$, giving $n^p u_n\to0$.

### A separate test without a cap

For any $r>0$ the absolute moment of order $r$ on all finite
visits converges to the Gaussian value if and only if
$$
             \sum_{\substack{y\in\mathcal Y\\ y\le2^n}}
                        \tau(y)^r/y=o(n^{r/2}).                  \tag{6}
$$
Indeed the same moment argument shows equivalence to vanishing
of the moment of $\tau(Y)/\sqrt n$ on hits. For necessity
use uniform integrability of the difference from the first
summand and convergence to zero in probability. For sufficiency
of (6) use (3) and $Y\le X<2^{n+1}$. Conversely apply the
moment conclusion at $n+C$ for a sufficiently large **fixed**
$C$. By (3) the unit terminals $y\le2^{n+1}$ have probability
at least a constant times $1/y$. This proves (6) restricted
to those units. Use (5) to include nonunits up to $2^n$,
since $w\le2y$ and
$\tau(y)^r\ll_r \tau(w)^r+(1+\log y)^r$ with the latter
error summable after weighting by $1/y$.

If all capped moment limits hold, (1) and (2) imply
$\tau(x)=o(x^{1/p})$ on hits for every $p>0$, proving
the subpower bound. Conversely that bound gives
$\sum_{\mathcal Y}\tau(y)^r/y<\infty$ for every $r>0$
using the first line of (3). This gives every uncapped
limit by (6). Every uncapped limit implies the corresponding
capped one by uniform integrability, as claimed.

## 6. Relevance to counting distinct explanations

Use $K_m^b$ of [Support](../Support.md). Suppose the capped
**absolute first moment** in §2 converges to the Gaussian
value. Then for every fixed $\delta>0$ the portion of
$$
          \sqrt m\int_0^b 1_{\{K_m^b(t)>0\}}\,dt
$$
covered by explanations whose terminal satisfies
$\tau(Y)\ge\delta m$ is $o(1)$. In fact by (1)–(2),
$\sqrt m\sum_{y\in\mathcal Y,\ \tau(y)\ge\delta m}1/y=o(1)$
by dyadic summation. For an explanation from $x$ at date $m$
the interval length $3^{Q_m(x)}2^{-m}$ is at most $b/x$.
At a fixed terminal $y$ the incoming record date
$m-\tau(y)$ is prescribed. The sum of $1/x$ there is
$O(1/y)$ by the uniform incoming bound of Flux. Finitely
many starts $\le L$ disappear for large $m$. This proves
the assertion by covering with intervals, without any
multiplicity assumption.

### A scale-by-scale sufficient and necessary pair

Using [Exceptional](../Exceptional.md), including its hypotheses,
we obtain a family of comparisons without global summability.
For $2\le q\le\infty$ put
$$
       W_q(n)=
       \begin{cases}
          \sqrt{\log(2+n)} & q=2,\\
          n^{1/2-1/q} & 2<q\le\infty .
       \end{cases}
$$
Consider convergence of the full distinct-gap statistic in
strong $L^q$ over uniform dates $M\le m<2M$, meaning
every-date convergence for $q=\infty$.

* A **sufficient** condition for all the tests there is
  $W_q(n)u_n\to0$.
* A **necessary** condition already for the unweighted
  distinct count is $W_q(n)v_n\to0$.

For $q=\infty$ these use exactly the absolute first capped
moment and maximal-atom tests above. For $2<q<\infty$ the
sufficient test uses the capped moment of order $1-2/q$.

For the proof, the two comparabilities in (1) still hold
with $n^p,T^p,\tau(x)^p$ replaced by $W_q(n),W_q(T),W_q(\tau(x))$.
Only the logarithmic case is new. All arguments with
constant-factor changes of date have bounded weight ratios.
In the maximal-atom lower bound
$W_2(\tau(y))H(y)\gg1$ forces $\log y=O(\log\log(2+\tau(y)))$.
The reduction to arbitrary hits again loses $O(1+\log x)$
dates, negligible on the sequences in question. This proves
the two needed comparisons.

For sufficiency use Exceptional (1) and its deleted-witness
bound (4). On $M\le m<2M$ the terms with
$M/2\le \tau(y)\le 2M$ cost at most
$$
                    O\left(W_q(M)
                      \sum_{M/2\le\tau(y)\le2M,\ y\in\mathcal Y}
                                 \frac1y\right)
$$
in this norm by the kernel estimate of Exceptional §5
and the triangle inequality. This tends to zero by the
window comparison. For $\tau(y)<M/2$ the contribution
is dominated by $O(1/y)$ and tends to zero at every fixed
$y$ for the deletion test, as in Exceptional §4. Larger
dates cannot contribute. Necessity follows from the individual
trajectory lower bounds of Exceptional §§1,5, giving
$W_q(\tau(x))/x\to0$ on hits. We have separate
conditions. Neither their equality nor the decay
of the observed late mass at any specified rate is asserted.

## 7. Arithmetic checks

Run [check_spikes.py](check_spikes.py) with Python and assertions
enabled. With $b=1,L=2$ it checks 32,760 launches, including
3,088 visits in the late window and 145 distinct large nonunit
terminals for the reduction (5).

It also checks the repeated
block identity of [Copies](Copies.md) and the integer split
of [Heights](Heights.md) on 672 starts. Even the last window
has 39 samples in this small test. All these examples have
successful constituent blocks, illustrating that the windows
classify populations only in the stated limits.

[flux]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/OCTAVES.md
