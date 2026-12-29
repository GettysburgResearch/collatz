# One parity sum, late launches and a centered mean with absolute error

**Explore · PROPOSED, source-qualified.** This uses
[Parity](../Parity.md), [Spikes](Spikes.md), [Flux][flux]
and their stated inputs. The identities reduce the same
pointwise problem to several finite tests, including the
existence of a finite second term for a mean. The required
upper bounds on these tests remain open.

## 1. Tests

Let $T(2x)=x,\ T(2x+1)=3x+2$ and $\tau(x)$ be the first
visit to 1, with value infinity for a miss. Put
$$
   \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
   c=\mu\ln 2,\qquad a(x)=(\log_2 x)/\mu .
$$
Let $X_k$ be uniform on $[2^k,2^{k+1})$ in the integers. Use
$$
 B_n=\sum_{x=1}^{2^n}\frac{2(T^n x\bmod2)-1}{x},\qquad
 P_k=\Pr(\tau(X_k)>5k).
$$
For the centered mean fix $W$ nonnegative, $C^3$, supported
in $[0,1]$, with integral one. Take $\psi$ continuously
differentiable with Lipschitz derivative, nondecreasing,
equal to $u$ at $u\le1$, constant at $u\ge2$. For example
use the normalized $u^4(1-u)^4$ on that interval for $W$,
and prescribe $\psi'(u)=2-u$ for $1\le u\le2$. Write
$\psi_n(v)=n\psi(v/n)$ including its value at infinity.
Set
$$
 L_n=\frac1{n\ln2}\sum_{x=1}^{2^n}
       W\left(\frac{\log_2 x}{n}\right)
       \frac{\psi_n(\tau(x)-a(x))}{x}.
$$
The cap acts on the centered time and never discards a
launch. All three tests use fewer than $7n+1$ steps per
launch for indices through $n$. We obtain
$$
  \boxed{\qquad
      1+|B_n|\asymp1+\sum_{k=1}^n P_k\asymp1+|L_n| .
       \qquad}                                                    \tag{1}
$$
Moreover **boundedness along a subsequence** for any of
the three expressions is equivalent to convergence of
$L_n$ to a finite limit, the same for every such choice of
$W,\psi$. Otherwise $B_n,L_n\to+\infty$.

For $0<p<1$ each of the following conditions is equivalent
to the others, with $G\sim\mathcal N(0,\gamma^2/(4\mu^3))$.
$$
 \begin{aligned}
 &B_n=o(n^{1-p}), \qquad L_n=o(n^{1-p}),\\
 &n^pP_n\to0,\\
 &\mathbb E\left|\frac{\min(\tau(X_n),6n)-n/\mu}{\sqrt n}
            \right|^{2p}\to\mathbb E |G|^{2p}.
 \end{aligned}                                                     \tag{2}
$$
At $p=1$ the last two conditions are still equivalent and
are implied by boundedness in (1). These are tests on
ordinary launches. In particular any condition of (2) at
$p=1/2$ implies success of every launch, $\tau(x)=o(x^2)$
and every-date convergence of the scaled distinct count
for visits to 1 in [Excess (1)](Excess.md). Boundedness in
(1) implies $\tau(x)=o(x)$.

## 2. Common positive mass

Use the strict upper records of $11t-20Q_t$ from Flux
with cutoff 2, including date zero. Here $Q_t$ counts
odd departures among the first $t$ steps. Let $\mathcal T$
be the terminal values $y>2$ with no further strict
record above 2. A terminal either has no next record,
or its next record lands at or below 2. Write $H(y)$
for the limiting incoming weight, $H_t(y)$ for the
weight at record date $t$. Define
$$
 M(s)=\sum_{y\in\mathcal T} H(y)\min(s,\tau(y)),\qquad
 F(s)=\sum_{y\in\mathcal T,\ \tau(y)>s}H(y).
$$
Then $M(s)=\int_0^s F(v)\,dv$, even with misses.

Parity (2) gives
$$
                c_1 M(n)-C\le B_n\le C M(n)+C                     \tag{3}
$$
for absolute $c_1,C>0$. Indeed for a nonterminal $y$ the
first strict crossing $\sigma_y$ lands above 2 and takes
$O(\log y)$ steps by Flux (5). On Parity's sparse set $E$
this contributes bounded total cost by Parity §4.
Every sufficiently large terminal belongs to $E$ since it
cannot halve down to 2 in $(\log_2 y)/2$ steps. A terminal
has $\tau(y)\le\sigma_y+1$ when the crossing exists, and
$\sigma_y\le 10\tau(y)+O(1)$ on hits by continuing along
the two-cycle. The two times are infinite together. Apply
$H(y)\asymp 1/y$ for units and zero otherwise from Flux.
For the small terminals, recall
$y/2^{\lfloor(\log_2 y)/2\rfloor}>2$ for $y>4$, and
$3\in E$. For $y=4$ the crossing is finite, with bounded
cost.

With $\Delta=5-1/\mu$ we have
$$
      \sum_{k=1}^nP_k
        =\frac{M(\Delta n)}{c\Delta}+o(1+M(n))+O(1).              \tag{4}
$$
In particular the relative error tends to zero if $M$
diverges. To see this, for any fixed $0<\epsilon<\Delta$
and $A>0$,
$$
 \frac{1-o(1)}c F((\Delta+\epsilon)k)-O_A(k^{-A})
 \le P_k\le
 \frac{1+o(1)}c F((\Delta-\epsilon)k)+O_A(k^{-A}).
                                                                    \tag{5}
$$
Indeed the terminal $Y$ of $X_k$ and its record date $J$
satisfy Spikes (3)–(4) also for misses, since those
incoming estimates use only strict records. Remove
$y>2^{\sqrt k}$ and $|J-k/\mu|>k^{3/4}$ at the stated
error by those estimates. A nonunit terminal among the
remaining states requires at least $k-\sqrt k$ initial
even steps and costs exponentially little. Each remaining
unit has probability $(1+o(1))H(y)/c$ before the date
restriction, uniformly. Now $\tau(X_k)=J+\tau(Y)$.
This proves (5). Summing, use the integral test on the
decreasing $F$ and
$M((1\pm\delta)s)=(1+O(\delta))M(s)$ by concavity.
Send $\epsilon$ down to zero for (4) in the divergent
case. In the bounded case both sides are bounded.

From (5) and monotonicity,
$n^pP_n\to0$ iff $F(s)=o(s^{-p})$, for every $p>0$.
For $p<1$ this last condition is equivalent to
$M(n)=o(n^{1-p})$ by integration and $sF(s)\le M(s)$.
Bounded $M$ implies $sF(s)\to0$ by integration on
$[s/2,s]$.

If $P_n\to0$ then all launches hit, by Flux (2) and
the positive weight of a unit terminal forced by any miss.
The same holds if the moment in (2) converges, since on
the event defining $P_n$ the absolute normalized clock
is at least $\Delta\sqrt n$. With all hits the capped
clock has the Gaussian limit in distribution by Spikes
and its inputs. Convergence of its $2p$ moment then
implies uniform integrability of this power and hence
$n^pP_n\to0$. Conversely this decay gives the same
moment limit by Spikes (2), adding back the terms with
$\tau>6n$ at cost $O(n^pP_n)$. These arguments work
at every $p>0$. The individual and distinct-count
conclusions in §1 now follow from Spikes (1), (2), §6
together with Excess (1) for $p=1/2$, and from Parity (3)
in the bounded case.

## 3. A second term for the centered mean

We prove the more precise formula
$$
  \boxed{\quad
 L_n=\frac1c\sum_{y\in\mathcal T} H(y)\psi_n(\tau(y))
                     +C_*+o(1).
 \quad}                                                            \tag{6}
$$
The constant $C_*$ is finite and independent of $W,\psi$.
Since $\psi_n(t)\asymp\min(n,t)$ for $t\ge0$, this will
complete (1)–(2). When $M$ is bounded, dominated convergence
gives the same finite limit for all choices. Otherwise the
two real tests in (1) tend to positive infinity.

For a record ending at $y>2$ at date $t$, denote integration
against its incoming weights $1/x$ by $\langle\cdot
\rangle_{t,y}$. This includes all launches reaching $y$
at that strict record. Put
$$
 d=t-a(x),\qquad Z=Q_t(x)-t/2,\qquad
 r=\log_2\left(\frac{2^t y}{3^{Q_t(x)}x}\right).
$$
Flux (6) gives $0\le r\ll 1/y$. In particular
$\mu d=\gamma Z-\log_2 y+r$. We claim
$$
 \begin{aligned}
 \langle d\rangle_{t,y}&\longrightarrow D_y,&
 |\langle d\rangle_{t,y}|&\ll (1+\log y)/y,\\
 \langle d^2\rangle_{t,y}/t&\longrightarrow V_y,&
 V_y&=\gamma^2 H(y)/(4\mu^2),\\
 \langle |d|^j\rangle_{t,y}
 &\ll_j ((1+\log y)^j+t^{j/2})/y
 &&(j=2,3,4).
 \end{aligned}                                                     \tag{7}
$$

For $Z$ use Flux (7). At each step the grade law changes
by convolution with a fair bit plus a signed error with
total variation $O_A((1+t)^{-A}/y)$, for every $A>0$.
After centering this is a fair increment $\pm1/2$, with
errors supported on $[-(t+1),t+1]$. Hence the first
moment converges with bound $O(1/y)$, while the second
increases by $H_t(y)/4$ plus summable error and has
limit $H(y)/4$ after division by $t$. The fixed-order
absolute bounds follow by unrolling the convolution.
Each error introduced at time $i$ contributes at most
$O_{j,A}((1+i)^{-A}(i^j+t^{j/2})/y)$, using the ordinary
binomial moment bound. This proves all the claims about
$d$ except for convergence of $\langle r\rangle_{t,y}$.

For this last assertion cut at the $k$ most recent
complete record segments. A fixed chain
$y\leftarrow x_1\leftarrow\cdots\leftarrow x_k$
of successive strict crossings has weight
$H_{t-s}(x_k)$, where $s$ is its total length, with
zero weight if $s>t$. Its limiting weight is $H(x_k)$.
Summing these limits gives $H(y)$ by iterating Flux (8).
Thus the chain measures converge in total variation and
the remaining mass with fewer than $k$ segments tends
to zero, by finite truncation. The correction $r$ adds
under concatenation. Its part earlier than these segments
is $O(1/x_k)=O(\kappa^k/y)$ by Flux (5)–(6) for some
fixed $\kappa<1$. First let $t\to\infty$, then let
$k\to\infty$ to obtain convergence. This proves (7).

## 4. Removing the launch fluctuations

For each $y\in\mathcal T$ set $s=\mu t/n$ inside the sums
$$
 A_{n,y}=\sum_{t\ge0}\langle W(s-\mu d/n)\rangle_{t,y},
 \qquad
 R_{n,y}=\sum_{t\ge0}\langle d W(s-\mu d/n)\rangle_{t,y}.
$$
We need the two estimates
$$
             A_{n,y}=n H(y)/\mu+o_y(1),
 \qquad     R_{n,y}/n\longrightarrow (D_y+V_y)/\mu .             \tag{8}
$$
Each error is dominated by $O((1+\log y)^4/y)$.

All terms, including Taylor expansions at $s$, vanish
for $t>Cn$ with $C$ a sufficiently large fixed constant
by Flux (5). Expand the weight in $A$ to second order.
The constant term sums to $n H(y)/\mu+o_y(1)$ by the
summable errors in $H_t-H$ and $W(0)=0$. Here
$\sum W(\mu t/n)=n/\mu+O(1/n)$ by the trapezoidal rule.
The linear and quadratic terms tend respectively to
$$
           -D_y\int W'(s)\,ds,\qquad
        \frac{V_y}{2}\int s W''(s)\,ds ,
$$
both zero. This follows by Riemann sums and (7). The
cubic errors sum to $O(n^{-1/2}(1+\log y)^3/y)$.
For $R/n$ expand through the linear term only. The
same estimates give the limit
$$
       \frac1\mu\left(D_y\int W(s)\,ds
                     -V_y\int s W'(s)\,ds\right)
                     =(D_y+V_y)/\mu .
$$
The stated domination follows directly from (7) and
the uniform errors in $H_t$.

Every $x>2$ occurs exactly once among the contributing
records with $y\in\mathcal T$. On that record
$\tau(x)-a(x)=\tau(y)+d$. Expand
$$
 \psi_n(\tau(y)+d)=\psi_n(\tau(y))
         +\psi'(\tau(y)/n)d+O(d^2/n)
$$
with zero derivative and zero error on misses. After
the launch weighting and normalization by $n\ln2$, the
error per $y$ is $O((1+\log y)^2/y)$ by (7). For fixed
finite $\tau(y)$ it tends to zero, since for large $n$
the expansion is exact on $|d|\le n/2$ and one may use
the fourth moment on the complement. The majorants here
and in (8) are summable over $\mathcal T$ by Flux (3).
The initial $x\le2$ cost $o(1)$. Apply (8) to both
terms and sum by dominated convergence, using the
uniform bound on $\psi_n(\tau(y))/n$. This gives (6) with
$$
                C_*=\frac1c
                  \sum_{y\in\mathcal T,\ \tau(y)<\infty}
                                    (D_y+V_y).
$$
In particular the absolute error statement in (6) does
not presume boundedness of $M$ or exclude even one
exceptionally delayed launch.

[flux]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
