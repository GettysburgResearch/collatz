# Ordinary bands can detect escapes at lag one

**PROPOSED written theorem.** We use [Phase](PHASE.md) with its
inputs and the [finite synchronized families][join] specified below.
A comparison on the full integers has an explicit contribution
even under universal convergence. Reducing the observation modulo
most small primes removes this contribution and keeps the whole
remaining distance. Nonstandard cycles cancel in the comparison.

## 1. The tests

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$ and the notation
$$
    a=\log2,\quad b=\log3,\quad\nu=a-b/2,\quad
    \sigma=b/(2\nu^{3/2}),\quad L=\log N.
$$
For **uniform** integers in $[N,3N)$ let $\mu_{N,n}$ be the
distribution of the state after $n$ steps. For an integer $p>1$
let $\mu_{N,n}^{(p)}$ be its residue distribution modulo $p$.
Total variation distance is half the sum norm. Use any integer dates
$$
     n=L/\nu+(\lambda+o(1))\sqrt L,\qquad
     \alpha=\Phi(-\lambda/\sigma),\qquad \lambda\in\mathbb R
$$
with $\Phi$ the standard normal distribution function. Choose
$P=L^2$ and take $\mathbb E_p$ over the primes in $[P,2P]$.
More generally $P/L\to\infty,\ \log P=o(\sqrt L)$ suffice.

There is a nonnegative continuous function $E$ on the circle
$\mathbb R/b\mathbb Z$ such that for any integers $h$ and reals
$\delta$ with $|h|+|\delta|=o(\sqrt L)$, writing
$\Delta=ha-\delta\bmod b$,
$$
 \boxed{\ \mathbb E_p
 \left|d_{\rm TV}(\mu_{N,n}^{(p)},\mu_{Ne^\delta,n+h}^{(p)})
                       -(1-\alpha) E(\Delta)\right|=o(1).\ }         \tag{1}
$$
On the full integers one has
$$
 \boxed{\ d_{\rm TV}(\mu_{N,n},\mu_{Ne^\delta,n+h})
            =\alpha D_F(\Delta)+(1-\alpha)E(\Delta)+o(1),\ }        \tag{2}
$$
where, with $F$ extended periodically,
$$
      F(u)=be^u/2\quad(0\le u<b),\qquad
      D_f(v)=\frac1{2b}\int_0^b |f(u+v)-f(u)|\,du .
$$
In particular $D_F(a)=1/4$. Indeed the rising exponential gives
integrals $b/4$ of each signed part at this shift.

If $d_{\rm e}$ is the natural density of starts whose trajectories
escape to infinity, then
$$
   E(v)=0\ \text{for all }v \text{ when }d_{\rm e}=0,\qquad
   E(v)>0\ \text{for every }v/b\notin\mathbb Q
                      \text{ when }d_{\rm e}>0,\qquad
   \lim_{v\to0}\frac{E(v)}{|v|}=d_{\rm e}.                          \tag{3}
$$
Thus either a zero lower limit for the mean residue distance at
**lag one**, or a lower limit at most $\alpha/4$ for the full
distance, suffices to exclude every escape. Doubling the input scale
at a fixed date gives the same tests. For example the case
$n=\lfloor L/\nu\rfloor$ has full threshold $1/8$. The order of
limits in the last assertion of (3) matters. One can first compute
the limiting mean residue distance at each fixed input shift
$\delta$ and only then divide by $|\delta|$ and let $\delta\to0$.
This gives $(1-\alpha)d_{\rm e}$.

The earlier [harmonic-band law][harmonic] uses weights $1/x$ on
the same interval. It implies vanishing full distance at fixed lag
even if some starts escape. The ordinary weights retain a different
phase for each lag. We do not prove the upper bound needed in
either ordinary test.

## 2. A singular angular measure

For an escaping component $C$ use $r_{C,s},d(x),d_C,\Xi_C$ of
[Phase §1](PHASE.md). In particular
$$
      d(Tx)=d(x)+1,\qquad u(x)=\log x+a d(x)\pmod b,
      \quad
      \Xi_C=\lim_{B\to\infty}\frac1B
           \sum_{\substack{x\in C\\e^B\le x<e^{2B}}}
                    \frac{\delta_{u(x)}}x
$$
in weak convergence. We show that $\Xi_C$ is singular with
respect to length. The following argument does not require a
Hausdorff estimate for the set of all attainable corrections.

Fix $\eta=1/64$. For a positive $y\in C$ prime to three let
$\mathcal A_y$ consist of starts $z$ with a visit $T^j z=y$
and small affine residual
$$
              0\le y-3^{Q_j(z)}2^{-j}z<\eta .
$$
The date is unique. The [central first-arrival bound][arrive]
with this cap gives, for each fixed $y$,
$$
      \liminf_{B\to\infty}\frac1B
           \sum_{\substack{z\in\mathcal A_y\\e^B\le z<e^{2B}}}
                         \frac1z\ge \frac c y                       \tag{4}
$$
with an absolute $c>0$. Indeed [Nine §2](NINE.md) selects
$\lfloor\sqrt{\log H}\rfloor$ distinct central dates with scale
$Y=2^j3^{-q}$ satisfying $5H/4\le Yy<15H/4$.
For each there are $\gg H/(y\sqrt{\log H})$ valid starts in
$[H,4H)$ as $H\to\infty$ at fixed $y$. Partition the harmonic
range into such bands, dropping the last incomplete band.
All starts in $\mathcal A_y$ have circular distance
$$
       \operatorname{dist}(u(z),u(y))\le2\eta/y,                    \tag{5}
$$
since $u(z)=\log(3^{Q_j(z)}2^{-j}z)+a d(y)\bmod b$.

Two facts give disjoint subfamilies of (4).

* If distinct targets have equal $d(y)$, no path meets both.
* Targets in $[X,2X)$ have disjoint $\mathcal A_y$. In fact,
  to get from one target to another later target in this octave
  requires an odd departure at some state $v\le 2X$ by taking the
  first such departure. The ratio of linear part to final state
  on the full path from $z$ to the later target $y'$ is
  $\prod_{w\ {\rm odd}}3w/(3w+1)$ over the odd departures.
  The later residual is at least $y'/(3v+1)\ge X/(6X+1)>\eta$.

By (4)–(5) any finite disjoint collection with all the indicated
arcs contained in a closed set $A$ gives
$\Xi_C(A)\ge c\sum_y 1/y$. This uses the closed-set inequality
in weak convergence.

Fix a positive integer $D$. Call $x$ successful if all the
integers
$$
                   3^i x+j,\qquad 0\le i\le D,\quad 0\le j\le3^i
$$
reach the same state at a common date. All but $o(X)$ integers
of $[X,2X)$ are successful at fixed $D$, by the [mixed family
estimate][join] as specified in the third input of [Floor §1][arrive].
For clarity, take the comparison date $\lfloor(\log_2 X)/2\rfloor$.
The failure bound on uniform binary residues is
$O((D+1)/\sqrt{\log X})$, and success with equal effective grades
is determined on complete periods of size at most $\sqrt X$ by
the affine lift.

If such an $x$ belongs to $C$, all the displayed integers have
its offset $d(x)$. The targets prime to three on levels
$1\le i\le D$ are distinct for $x\ge2$ and have reciprocal sum
$\gg D/x$. Their phases differ from $u(x)$ by at most $1/x$
because the factor $3^i$ vanishes on the circle. The first
disjointness fact and (5) therefore give
$$
         \Xi_C(\overline B(u(x),3/X))\ge c_1 D/X,\qquad
                         X\le x<2X.                                \tag{6}
$$
Here and below all constants $c_i>0$ are absolute.

Suppose now that $\Xi_C$ has an absolutely continuous part
of positive mass. Write $\Xi_C=\mu+\xi$ with $\mu$ absolutely
continuous and $\xi$ singular. There is a compact set $A$ with
$\mu(A)=m>0$ and $\xi(A)=0$, by regularity. Fix a small
$\tau>0$. There are arbitrarily large octaves $[X,2X)$ with at
least $c_2 m X$ integers $x\in C$ satisfying
$\operatorname{dist}(u(x),A)<\tau$. This follows by weak
convergence on the open neighborhood, partition into octaves
and the bound $1/x\le1/X$ on each. The final incomplete octave
costs $O(1/B)$. We may retain at least $c_3mX$ successful such
$x$ even requiring $x+1<2X$.

Let $U$ be the union of the closed balls in (6) for this retained
list. A maximal disjoint subfamily has at most $X/(c_1D)$ members
by (6). Their triple enlargements cover $U$, so
$|U|\ll1/D$ in length. Yet
$$
                       \Xi_C(U)\ge c_4m .                           \tag{7}
$$
To see this use $y=x$ if $3\nmid x$, and $y=x+1$ otherwise.
These targets are in $C$ with offset $d(x)$ by success, and
each is used at most twice. Their arcs in (5) lie inside $U$.
The second disjointness fact and (4) prove (7).
Choose $\tau$ so small that the closed $2\tau$-neighborhood of
$A$ has $\xi$-mass below $c_4m/3$, then $D$ so large that sets
of length at most the bound for $|U|$ have $\mu$-mass below
$c_4m/3$. For sufficiently large $X$, $U$ is inside that
neighborhood. This contradicts (7) and proves singularity.

## 3. Change of interval and the angular derivative

Changing $[N,4N)$ in [Phase](PHASE.md) to $[N,3N)$ changes
the fair initial width to $\log(2N)$ and the fresh interval
to $[e^w/2,3e^w/2)$. In its crossing and averaging formulas
use $na-\log(2N)$ in place of $na-L$. After averaging in
the width level, the contribution of an integer $z$ has the
kernel
$$
   b\sum_{j\in\mathbb Z}\tfrac12 e^{u-jb}
                   \mathbf1_{\{1\le e^{u-jb}<3\}}=F(u),
   \qquad u=na-L-sa+\log z+a d(z)
$$
as in Phase (7). The constant change to the log width disappears
from the Gaussian limit. This gives the same endpoint formula
Phase (2) with weights
$$
       V_C(u)=\int F(u+v)\,d\Xi_C(v)
$$
on the escaping terms, keeping $\theta_N=na-L\bmod b$.
The background is now the corresponding time-stop law for
$[N,3N)$, still projecting to $\alpha\pi_M+o(1)$ in sum norm
whenever $\log M=o(\sqrt L)$.

Define
$$
                      E(v)=\sum_{C\ {\rm escaping}} D_{V_C}(v).
$$
Each summand is continuous by continuity of translation in
$L^1$, and bounded by $d_C$, so the sum is continuous. Use
ordinary length $du$ in the derivative measures. On the circle
the distributional derivatives satisfy
$$
          F'=F\,du-b\delta_0,\qquad
          V_C'=V_C\,du-b\check\Xi_C
$$
where the check reflects the circle. The two terms on the
right in the last formula are mutually singular by §2.
Each has mass $bd_C$ before the sign. Hence the total variation
of the derivative measure is exactly $2bd_C$. For any periodic
function of bounded variation,
$$
               \lim_{v\to0}D_f(v)/|v|=\|f'\|_{\rm var}/(2b).
$$
Indeed integrate the derivative measure over intervals of length
$|v|$ and use Fubini for the upper bound. For the lower bound test
the difference quotient against continuous functions of norm at
most one, using weak convergence to the derivative measure.
Thus $D_{V_C}(v)\le d_C|v|$ and its ratio to $|v|$ tends to
$d_C$. In particular $V_C$ is nonconstant whenever $C$ exists
since $d_C>0$. It cannot be fixed in $L^1$ by any irrational
rotation, by Fourier coefficients. Summable domination proves
all of (3).


## 4. The part on reference paths

In the two formulas Phase (2), the cyclic terms agree and
cancel. The two Gaussians on dates $s\ge0$ agree in sum norm
up to $o(1)$ since $|h|+|\delta|=o(\sqrt L)$. Denote either
one by $h_N(s)$ as in Phase §1. The difference on escape
paths is therefore, up to $o(1)$ in sum norm,
$$
      \sum_{C\ {\rm escaping}}\sum_{s\ge0}
         h_N(s)\left[V_C(\theta_N-sa)-V_C(\theta_N-sa+\Delta)\right]
                                              \delta_{r_{C,s}} .    \tag{8}
$$
All displayed states are distinct. Half the sum norm equals
$(1-\alpha)E(\Delta)+o(1)$ by the irrational averaging
Phase (5). This is uniform in $\Delta$. In detail the functions
$|V_C(\cdot)-V_C(\cdot+\Delta)|$ have uniformly bounded
variation for each $C$. The Gaussian-weighted rotation has
discrepancy tending to zero uniformly over arcs and initial
angles, by Phase (5) on a fixed fine grid and positivity.
Integration by parts, or summing the oscillations on this grid,
gives the needed uniformity. Component tails cost at most
a constant times their total density.

Project now modulo a prime $p$ as in (1). The two background
terms cancel to $o(1)$ in sum norm, uniformly in $p$, by §3.
We show that on average (8) loses only $o(1)$ of its norm.
First retain finitely many components and $0\le s\le A\sqrt L$
for any fixed $A$. There are $O_A(\sqrt L)$ states, each
of logarithmic size $O_A(\sqrt L)$ by $T(x)\le2x$. Constants
can depend on the finite list. A pair of distinct such integers
coincides modulo at most $O_A(\sqrt L/\log P)$ primes of the
range, by the log of its nonzero difference. There are
$\gg P/\log P$ primes in the range by the prime number theorem.
Thus the expected number of colliding pairs is
$O_A(L^{3/2}/P)$. Each coefficient in (8) has magnitude
$O(1/\sqrt L)$. Deleting every state involved in a collision
costs $O_A(L/P)=o(1)$ in expected sum norm, and the remaining
projection is injective. The same bound controls the resulting
change in the projected norm by contraction. Let the Gaussian
cutoff and the finite list grow. This proves (1).

## 5. The background before projection

It remains to compute the sum norm of the background difference
and justify its separation from (8) on the integers. We give
details because agreement on growing moduli alone does not give
this estimate.

In the stopped comparison of Phase §2 choose a fixed large
width level $B$ and fix an integer $k\ge2$. Stop at width as
before or when the remaining time is exactly $k$, whichever
comes first, with priority to width. During the replacement
with $l>k$ remaining steps and current log width $w>B$, use
the comparison date
$$
      1+\min(\lfloor w/1000\rfloor,\lfloor l/2\rfloor).
$$
The same local progression estimate applies, with error
$O_A(w^{-A}+l^{-A})$ per replacement for any fixed $A$.
The available blocks are no longer than before. Summing as
in Phase §2 gives total error $O_A(B^{1-A}+k^{1-A})$ for
$A>1$. The two terms use respectively bounded expected
visits per unit strip and distinct remaining times. The
width-stop contribution has the same limit formula as in
Phase §§3–5 since at most $k$ crossing dates are removed,
of probability $o(1)$ for fixed $k,B$. Consequently one
can use this new time-stop contribution in the full law,
first sending $N\to\infty$, then $B\to\infty$ as there,
with an additional limiting sum-norm error $O_A(k^{1-A})$.
This assertion compares the two complete approximations to the
same true law. No coupling of the two artificial stopping rules
is required.

For fixed $k,B$ the new time-stop law up to $o(1)$ in sum norm
is the pushforward by $T^k$ of the following subprobability.
Take the unrestricted fair walk at date $m=n-k$,
retain only its widths $w>B$, and sample an integer uniformly
on $[e^w/2,3e^w/2)$. Dropping the earlier width conditions
costs $o(1)$ by tightness of the drawdown to the previous minimum
and the central limit theorem at $m$. By the local binomial
estimate this subprobability is, in sum norm up to $o(1)$,
$$
      \sum_{z\ge1}\frac{G_N(\log z)}{z}
              F(\theta_N-ka+\log z)\,\delta_z,\quad
       G_N(t)=\frac{1}{\nu\sigma\sqrt L}
                 \phi\!\left(\frac{t/\sqrt L+\nu\lambda}
                                             {\nu\sigma}\right).   \tag{9}
$$
To verify this directly, at grade $q$ the interval is
$[e^{t_q},3e^{t_q})$, with $t_q=L-ma+bq$. The grade mass
is $bG_N(t_q)$ up to errors summable to $o(1)$ by Stirling
on the central window and Gaussian tails. The intervals tile
the positive half-line for integral $q$. Replace their integer
counts by $2e^{t_q}$, with total error tending to zero since
bounded-width atoms have vanishing probability. Replacing
$G_N(t_q)$ on each interval by $G_N(\log z)$ costs $o(1)$
by its derivative bound on a central window of $O(\sqrt L)$
intervals and truncation. The excluded positive-integer
intervals of bounded log size have vanishing mass, and any
infeasible grade costs a Gaussian tail. This proves (9).

The second population has the same $G_N$ up to $o(1)$ in this
formula, and phase shifted by $\Delta$. This uses
$\log(Ne^\delta)/L\to1$ and the common limiting $\lambda$.
Thus the signed background difference before the pushforward
uses (9) with $F$ replaced by
$$
                  H_\Delta(u)=F(u)-F(u+\Delta).
$$
Its half sum norm tends to $\alpha D_F(\Delta)$ up to $o(1)$,
uniformly in the phases. Indeed summation with weights $1/z$
is integration in log coordinates with mesh tending to zero
outside a bounded initial interval. More explicitly on a band
$e^j\le z<e^{j+1}$ the discrepancy against a bounded-variation
function of $\log z$ is at most $O(e^{-j})$ times its supremum
plus variation, by summing the unit-cell errors. Applied to
$G_N|H_\Delta|$ the total error is $O(1/\sqrt L)$. In the
integral on $t\ge0$, averaging the periodic factor costs
$O(\int |G_N'|+\sup G_N)=o(1)$ by a bounded primitive after
centering. The Gaussian half-line mass is $\alpha$.

For fixed $k$ the pushforward by $T^k$ preserves this norm
up to $o(1)$. At every $z$ tending to infinity the affine formula
gives
$$
 \theta_N+\log T^k z
             =\theta_N-ka+\log z+O_k(1/z)\pmod b.
$$
Use the bounded test
$\operatorname{sgn} H_\Delta(\theta_N+\log y)$ on the output
integer $y=T^k z$. Its pairing with the signed measure attains
the sum norm up to $o(1)$. In fact $H_\Delta$ is smooth with
bounded derivative away from at most two jump locations.
Outside fixed small neighborhoods of the jumps, replacing
its argument by the output angle changes the value by $O_k(1/z)$,
so a sign mismatch there can cost at most twice this error.
The neighborhoods have arbitrarily small limiting mass by the
same log-coordinate integration, uniformly in phases. Bounded
$z$ contribute $o(1)$.

Finally each integer $y$ has at most $2^k$ predecessors at
distance $k$, all at least $2^{-k}y$. The absolute mass
at $y$ after pushing (9) is $O_k(1/(y\sqrt L))$. Hence **any**
set of $O_A(\sqrt L)$ integers has mass
$O_{k,A}(\log L/\sqrt L)=o(1)$, including the truncated states
of (8). The two signed differences therefore have additive
norms up to negligible errors by first truncating (8) and then
letting its tails vanish. Send $k\to\infty$ to remove the
comparison error. This proves (2).

[program]: PHASE.md
[join]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
[arrive]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/arrival/FLOOR.md
[harmonic]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/algebra/HARMONIC_BAND.md
