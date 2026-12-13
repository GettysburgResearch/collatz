# A Gaussian transition with a fold in the odd count

**PROPOSED written theorem.** Use the probability laws, notation
and elementary results of [BRIDGE](BRIDGE.md). The odd count seen
under the conditional probability has two contributions on the same
side of its transition point. Only one contributes to the overlap
with odd Haar probability.

Set
$$
  \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
  \rho=3\gamma/4-1,\quad \theta_n(s)=2^{-\mu n+s\sqrt n}.
$$
Both drift magnitudes $\mu,\rho$ are positive. For every fixed
real s let $P_n(s)$ denote the law $P_{\theta_n(s)}$ from BRIDGE
reduced modulo $2^n$, for n sufficiently large. Write $U_n$
for uniform probability on the odd residues, and
$d_n(s,x)=P_n(s)(x)/U_n(x)$.

**Theorem.** Let $\Phi$ denote the standard normal distribution
function. Then
$$
  \boxed{\displaystyle
    \|P_n(s)-U_n\|_{\rm TV}\longrightarrow \Phi(2s/\gamma).}      \tag{1}
$$
Here total variation is the supremum over sets. There is a coupling
$x_n(s)\sim P_n(s)$ in which, jointly for every finite collection
of s, with a **single** standard normal Z and
$$
           u(s)=\frac{(s-\gamma Z/2)_+}{\mu},
$$
one has
$$
 \boxed{\displaystyle
  \left(\frac{2q_n-n}{\sqrt n},
        \frac{\log_2(1+V_n)}{\sqrt n},
        \frac{\log_2 d_n(s,x_n(s))}{\sqrt n}\right)
     \ \Longrightarrow       \left(Z+\frac{u(s)}2,\rho u(s),\rho u(s)\right).}           \tag{2}
$$
Here $q_n,V_n$ use the cylinder $x_n(s)$. The first expression
on the right equals Z above $2s/\gamma$ and is an affine function
with **negative** slope below that point. Thus both pieces are
supported above $2s/\gamma$. The piece with $u(s)>0$ accounts
exactly for the limiting total variation in (1).

No entropy or count assertion for an individual ordinary trajectory
follows from sampling $P_n(s)$. BRIDGE (6) concerns those individual
cylinders at a different scale.

## 1. Sampling odd Haar

Under $U_n$ the first bit is one and the remaining n minus one
bits are fair independent bits. Hence $Z_n=(2q_n-n)/\sqrt n$
converges to a standard normal. Also $V_n$ is tight. In fact it
is the result of running the n bits from zero, and after the first
step the contracting fair compositions have the distribution of
outermost-first compositions on the fixed input $1/2$.
Now $\tau=\theta_n(s)/A_n$ satisfies
$$
             \frac{\log_2\tau}{\sqrt n}=s-\gamma Z_n/2 .
$$
On the side bounded away from zero and negative, the second line
of BRIDGE (5) gives $d_n\to1$ in probability on that event. On
the opposite side, bounded away from zero, the first line gives
$d_n\to0$. These assertions follow by first restricting to a fixed
bound on $V_n$, where the estimates are uniform, and then removing
the restriction. The intervening strip has arbitrarily small
limiting mass as its width decreases. Therefore
$1-\mathbb E_{U_n}\min(1,d_n)$ tends to $\Phi(2s/\gamma)$.

## 2. Coupling all the crossings

Choose the two-sided path under the probability
$\mathbb P_* = 4\mathcal M|_{E_{1/2}}$ of BRIDGE §3.
Write $\log$ for $\log_2$ below. At the unique crossing of
$\theta_n(s)$ write the time as $-k=-k_n(s)$, so
$$
      r_{-k}\le\theta_n(s)<r_{-k+1}.
$$
For large n this has $k\ge0$. Moving the origin to that crossing
gives exactly the probability $4\mathcal M|_{E_{\theta_n(s)}}$.
This holds for all measurable tests by the same disjoint-shift
partition as in BRIDGE. Use the n future bits from the new cut
for $x_n(s)$.

Write $S_j=\sum_{i=-j}^{-1}(2e_i-1)$ for $j\ge0$.
Under $\mathbb P_*$ the variable $S_n/\sqrt n$ still converges
to a standard normal. Indeed the measure is absolutely continuous
relative to the independent past and future law $\mathbb P$.
Approximate its integrable density in sum mean by bounded functions
of finitely many bits. Each such function leaves the central
limit for the remaining independent bits unchanged. Also every
sequence of events of probability tending to zero under
$\mathbb P$ has probability tending to zero under $\mathbb P_*$.

We have the exact relation
$$
       \log D_{-j}=\log D_0+\mu j-\gamma S_j/2 .
$$
Uniformly for $0\le j\le2n$ we have
$\log R_{-j}=o_{\Pr}(\sqrt n)$ by the two tail bounds in
BRIDGE §3 and a union bound under $\mathbb P$. Thus
$$
        \log r_{-j}=-\mu j+\gamma S_j/2+o_{\Pr}(\sqrt n) .
$$
The maximal inequality for centered sums first gives
$k=n+O_{\Pr}(\sqrt n)$, using monotonicity of the ratios and
testing at $n\pm C\sqrt n$. For each fixed C the variation
$\sup_{|j-n|\le C\sqrt n}|S_j-S_n|$ is $o_{\Pr}(\sqrt n)$
by the same inequality on this shorter interval. The crossing
inequalities give
$$
  \frac{n-k}{\sqrt n}=
      \frac{s-\gamma S_n/(2\sqrt n)}{\mu}+o_{\Pr}(1).              \tag{3}
$$

Write $l=n-k$. If $l\le0$, only fair past bits are used and
their total signed sum is $S_n+o_{\Pr}(\sqrt n)$ by the same
short-interval estimate, also applied near zero. For $l>0$
add the first l future bits, whose signed sum is
$l/2+o_{\Pr}(\sqrt n)$ by the short-interval estimate under the
tilted future. This gives the first coordinate of (2).

For $l\le0$, $0\le V_n\le R_l$ gives $\log(1+V_n)=o_{\Pr}(\sqrt n)$.
For $l>0$ the exact offset identity is
$$
                V_n=D_l(r_l-r_{-k}).
$$
Here $r_l\ge r_0>0$ and $r_{-k}\le\theta_n(s)$, hence the log
of the parenthesis is tight on this event. Also
$\log D_l=\rho l+o_{\Pr}(\sqrt n)$ by the tilted future
increments. This proves the second coordinate. All estimates
hold jointly on any fixed finite list.

## 3. Reading the likelihood

If $l/\sqrt n$ is negative and bounded away from zero, the
estimates just proved give $\log\tau=\mu l+o_{\Pr}(\sqrt n)$.
Since $\log(1+V_n)=o_{\Pr}(\sqrt n)$ there, BRIDGE (5)
gives $d_n\to1$ in probability on this event.

For positive $l/\sqrt n$ bounded away from zero,
$$
             \log\tau=-\rho l+o_{\Pr}(\sqrt n).
$$
The upper estimate $d_n\ll 1/\tau$ follows from BRIDGE (10).
For a lower estimate use
$$
     \tau V_n = \theta_n(s) D_{-k}(r_l-r_{-k}).                    \tag{4}
$$
Under the crossing law at any $\theta\downarrow0$ the random
variable $\theta D$ is tight in $(0,\infty)$. Indeed use
BRIDGE (4) and (8) with $w=W^o$, noting
$w\le D\le w/(1-\theta)$ on a crossing. The variable
$\theta w$ tends to a law of density $2c h(v)/v$ on $v>0$ by
the vague convergence argument of BRIDGE (9), including the two
tail truncations there. Its total mass is one. Thus (4) is also
tight away from zero and infinity on our positive-l event.

On any fixed compact positive range of $\tau V_n$, the estimate
in BRIDGE (10) gives $d_n\gg V_n$ for small $\tau,\theta$.
For this use the event that its independent W input is bounded by
a sufficiently large fixed constant. The continuous function
$h(v)=\Pr(v-1/3<R\le v)$ is strictly positive for all $v>0$
by full support, and $h_\theta\to h$ uniformly on compact
positive intervals. These bounds prove the third coordinate
there. The probability of the untested neighborhood of
$l/\sqrt n=0$ is arbitrarily small as its width decreases
by (3). This proves (2).
