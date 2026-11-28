# A Haar upper comparison at the first crossing of a real sign barrier

Sample a Haar binary integer with no parity restriction, solely to choose a
raw shortcut word. The successive parity symbols $b_j$ are independent fair
bits by the parity-word bijection. The same word acts affinely on real
initial values using $f_0(x)=x/2$ and $f_1(x)=(3x+1)/2$. Put

$$
 F_t=f_{b_{t-1}}\circ\cdots\circ f_{b_0},\quad
 q_t=\sum_{j<t}b_j,\quad A_t=3^{q_t}2^{-t},\quad
 K_t=F_t(0)/A_t=\sum_{j<t}\frac{b_j}{3A_j}.                         \tag{1}
$$

For each positive integer $H$ stop at $\tau=\inf\{t:K_t\ge H\}$.
Write $J$ for the least positive integer in the terminal ternary residue
of the word. That residue is determined by the word alone because
$F_t(z)\bmod3^{q_t}$ is independent of the initially integral ternary
seed $z$. With $\delta=(\log(4/3))/2$,

$$
 \mathbb E\frac{3^{q_\tau}}J
 \le (\log2)\mathbb E\tau-\sum_{j=1}^H\frac1j+O(1)
 \le \mathbb E[\log(3^{q_\tau})]+O(1).                              \tag{2}
$$

In particular the limsup ratio to the expected uniform harmonic coefficient
is at most one. The uniform mean over one positive period at any fixed
conductor $q$ is $\sum_{j\le3^q}1/j=q\log3+O(1)$. Here both
the clock and the residue are from the very same word. Equation (2) uses
ordinary sign preservation at negative integer sources and elementary
random walks. It requires no natural-density or conjectural pointwise input.

## The stopping clock and positive output

The word through time $t$ is measurable at the first $t$ input binary
digits. Set $S_t^*=\log(1/A_t)$. Its increments are $\log2$ and
$\log(2/3)$ with equal probabilities and mean $\delta>0$. Its first
crossing $\sigma$ of $\log(3H)$ has finite mean: $\Pr(\sigma>n)$
is at most $\Pr(S_n^*<\log(3H))$, exponentially small for
$n\ge2\log(3H)/\delta$ by a bounded-increment Chernoff bound.
Wald's identity and the upper overshoot $\log 2$ give
$\mathbb E\sigma\le\log(3H)/\delta+O(1)$. From $\sigma$ to the
next odd decision, $1/A_j$ only increases, so that odd decision adds at
least $H$ to $K$. The additional length has mean two. Thus

$$
  \mathbb E\tau\le (\log H)/\delta+O(1),\qquad
  \mathbb E q_\tau=\tfrac12\mathbb E\tau.                             \tag{3}
$$

The lower asymptotic $\mathbb E\tau\sim(\log H)/\delta$ follows
as well. At $n=\lfloor(1-\eta)(\log H)/\delta\rfloor$,
$K_n\le n\exp(\max_{j<n}S_j^*)/3$. The maximal centered walk up
to $n$ exceeds $(\eta/2)\log H$ with probability $o(1)$, by the
$L^2$ maximal inequality. Thus $\Pr(\tau>n)\to1$, and then let
$\eta\downarrow0$.

For an integer $r$, let $V_t(r)$ be the ordinary integer in $(r,r+2^t]$
with the sampled binary residue. At the stop $F_\tau(-H)\in[0,1/2)$:
the crossing occurs at the first nonnegative image of the real point
$-H$, necessarily by an odd decision from a negative value. The
complete source progression at $\tau$ maps to a progression of ordinary
integers of step $3^{q_\tau}$. Its first value above $F_\tau(-H)$
is therefore $J=F_\tau(V_\tau(-H))$. Every ordinary source at most
zero remains at most zero. It follows that $V=V_\tau(-H)$ is positive,
hence $V=V_\tau(0)$ also. We have on each stopped word

$$
 J=A_\tau(V+H)+F_\tau(-H)\ge A_\tau(V+H),\qquad
       \frac{3^{q_\tau}}{J}\le\frac{2^\tau}{V+H}.                     \tag{4}
$$

## The terminal mass carried by signed ordinary sources

Let $X_t(r)=2^t/(V_t(r)-r)$ and $s_t=(V_t(r)-r)/2^t$. The next
high binary input digit either leaves $V_t(r)$ fixed or increments it
by $2^t$, each with probability one half. The expected one-step drift
of $X_t(r)$ is $d(s_t)=1/(1+s_t)$, while $s_t$ evolves by
$x\mapsto (x+\mathrm{Bernoulli}(1/2))/2$.
The [binary prefix calculation](STOPPED_DYADIC_RECIPROCAL.md) supplies
a bounded solution of $h-Ph=d-\log 2$. For every bounded stopping
time $N$ this proves the uniform estimate

$$
                   \mathbb E X_N(r)=(\log2)\mathbb E N+O(1).          \tag{5}
$$

Indeed $X_0(r)=1$ and the endpoint correction is
$\mathbb E[h(s_0)-h(s_N)]$. The constant is independent of $r,N$.

Use $r=-H$ and $N=\tau\wedge M$. Each integer $-H<v\le0$
is an unresolved source at every $M$ large enough to represent it.
For its genuine trajectory $F_t(v)\le0$, so
$F_t(-H)=F_t(v)-A_t(v+H)<0$ at all times. Its exact summand in
$\mathbb E[X_M(-H);\tau>M]$ is $1/(v+H)$ because the corresponding
input class has probability $2^{-M}$. Therefore the unresolved mass is
at least $\sum_{j=1}^{H}1/j$. Use positivity and monotone convergence
on the resolved summands $\mathbb E[X_\tau(-H);\tau\le M]$ and
$\mathbb E(\tau\wedge M)\to\mathbb E\tau$ in (5). This proves
the first inequality of (2) by (4). The second follows from (3) and
$\log2-\tfrac12\log3=\delta$. The possible additional unresolved
positive mass can only strengthen the upper bound.

The adaptive clock matters. For a fixed positive source $v$ whose orbit
escapes, $K_t(v)=v[\prod_{j<t:b_j=1}(1+1/(3T^j v))-1]$ stays
finite by the uniform orbit-sparsity bound. Its parity word therefore
does not cross arbitrarily large barriers. Taking a fixed conductor
before sampling $v$ retains those long trajectories. The fixed-depth
upper comparison is the unresolved step.

## The ordinary odd-gap conductor

The comparison holds with the odd positive representative and the
same geometric gap law as the fixed-conductor ternary moment. Start
instead with odd Haar input. Let $D_k$ be the time at the next odd
arrival after $k$ complete accelerated gaps. Let $\kappa$ be the
ordinal of the crossing odd departure. Its membership $\{\kappa=k\}$
depends only on the first $k-1$ complete gaps, because the additive
increment in (1) is determined at the odd departure. Finish the gap
from this departure and reveal the next odd arrival's parity bit.
At raw input depth $D_\kappa+1$ the endpoint before taking that
arrival's departure is odd. Its affine word is exactly the
$\kappa$-gap composition.

The real trajectory from $-H$ is still in $[0,1/2)$, since only
halvings intervened. The least positive odd representative $J_{\rm o}$
therefore comes from the odd ordinary representative above $-H$ at
depth $D_\kappa+1$. Each of its source classes has relative
probability $2^{-D_\kappa}$ in this odd-input law. Thus (4) reads
$3^\kappa/J_{\rm o}\le X_{D_\kappa+1}(-H)$ with the odd-source
normalization $X_t=2^{t-1}/(V_t+H)$. The drift mean is
$(\log2)/2$ per input bit. The unresolved negative odd sources have
harmonic mass $\frac12\log H+O(1)$ uniformly over the two parities
of $H$. Wald gives $\mathbb E D_\kappa=2\mathbb E\kappa$, since
the gaps are independent with mean two and $\kappa$ has finite mean.
In fact, after the deterministic first odd symbol the bounded raw-walk
proof of (3) still gives $\mathbb E\tau\le(\log H)/\delta+O(1)$,
and $\mathbb E\kappa=(\mathbb E\tau+1)/2$ by centering all
decisions after the first. Consequently

$$
  \mathbb E\frac{3^\kappa}{J_{\rm o}}
    \le (\log2)\mathbb E\kappa-\tfrac12\log H+O(1)
    \le \tfrac12(\log3)\mathbb E\kappa+O(1).                           \tag{6}
$$

The fair-law closeness of $\kappa$ to $(\log H)/\log(4/3)$
does not transfer the singular reciprocal estimate to that fixed odd
depth. At the stopped barrier each of the positive words trapped at
finite $K_\infty$ has been removed once its total correction is too
small to reach $H$.
