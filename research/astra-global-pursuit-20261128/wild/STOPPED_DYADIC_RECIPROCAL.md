# A stopped binary-prefix formula for the nearest ternary representative

Let the initial real and ternary seeds be any fixed $r\ge0$ and
$z\in\mathbb Z_3$. Select a gap word $w=(e_1,\ldots,e_k)$ with
independent probabilities $\Pr(e=j)=2^{-j}$ for $j\ge1$. Write
$D_k=\sum e_i$, $A_w=3^k2^{-D_k}$, and let $F_w$ compose the
maps $F_e(x)=(3x+1)/2^e$ in chronological order. Put
$R_k=F_w(r)$ and $Z_k=F_w(z)$. Let $J$ be the least odd integer
strictly above $R_k$ that equals $Z_k$ modulo $3^k$. For every real
$\epsilon\ge1$, with $L=\max(1,\lceil\log_2\epsilon\rceil)$,

$$
 \mathbb E\frac{3^k}{J-R_k+\epsilon A_w}
  =\frac{\log2}{2}\,\mathbb E[(D_k+1-L)_+]+O(1).                    \tag{1}
$$

The error is absolute, uniform in $k,r,z,\epsilon$. Independent
random initial seeds may therefore be integrated out. In particular,
stationary joint seeds give the native nearest representative of the
stationary real/ternary coupling at the end, with its own random
slope $A_w$ retained in the same sample. The proof uses the initial
binary side only as an independent device for sampling gaps.

## The ordinary representative before and after a word

Sample a Haar odd binary integer $B$. Let $\mathcal F_t$ reveal its
first $t$ binary digits, $t\ge1$, and let $V_t$ be the unique odd
integer in $(r,r+2^t]$ equal to $B$ modulo $2^t$. Conditional on
$\mathcal F_t$, the next representative is $V_t$ or $V_t+2^t$,
each with probability $1/2$. This remains true across a binary
carry in the initial real shift.

Read the ordinary accelerated Collatz gaps from $B$. Any word with
total grade $d$ has exactly one odd-source residue modulo $2^{d+1}$,
of relative probability $2^{-d}$. This follows inductively from
oddness of the affine word numerator coefficient $3^k$ and exact
oddness of the output. Thus these are the prescribed independent
geometric gaps and $\tau=D_k+1$ is a stopping time. A positive
ordinary source with the word runs over one residue modulo $2^{D_k+1}$.
Under $F_w$ the full signed source progression maps bijectively to an
odd progression with step $2\cdot3^k$. Its ternary class agrees with
$Z_k$ since the initial seeds are integral at 3. Affine monotonicity
and the defining interval for $V_\tau$ now give
$J=F_w(V_\tau)$, so

$$
           \frac{3^k}{J-R_k+\epsilon A_w}
                   =\frac{2^{\tau-1}}{V_\tau-r+\epsilon}.             \tag{2}
$$

## The stopped drift

Define $X_t=2^{t-1}/(V_t-r+\epsilon)$ and $S_t=(V_t-r)/2^t$.
Averaging the two possible continuations gives

$$
 \mathbb E[X_{t+1}-X_t\mid\mathcal F_t]
        =d_t(S_t),\qquad d_t(x)=\frac1{2(1+x+\epsilon2^{-t})}.       \tag{3}
$$

For the unbounded stop $\tau$, first stop at $M\wedge\tau$. The
unresolved terminal mass $\mathbb E[X_M;\tau>M]$ tends to zero at
fixed $k,r,\epsilon$. Indeed it is the sum of
$1/(v-r+\epsilon)$ over unresolved odd integers $v\in(r,r+2^M]$.
Their first $M-1$ raw steps under $T(x)=x/2$ on evens and
$(3x+1)/2$ on odds contain at most $k$ odd departures. The starting
departure is included and each following odd departure occurs after
one complete accelerated gap. A raw parity word fixes one class
modulo $2^{M-1}$, by induction on its length, so there are
$O_k(M^k)$ representatives. From $1\le T^{M-1}(v)$, the factor
$1/2$ at every even step and the bound $T(v)\le2v$ at an odd step,
each has $v\ge2^{M-1-2k}$. This proves the claimed vanishing. The
resolved terminal terms and the nonnegative summed drift pass to the
limit by monotone convergence. Thus
$\mathbb E X_\tau=X_1+\mathbb E\sum_{t<\tau}d_t(S_t)$.

Put $d(x)=1/[2(1+x)]$. Uniformly in the entire sample path,
$\sum_{t\ge1}|d_t(S_t)-\mathbf1_{t\ge L}d(S_t)|=O(1)$.
For $t<L$ sum $2^{t-1}/\epsilon$; for $t\ge L$ sum
$\epsilon2^{-t}/2$. The transition kernel of $S_t$ is
$Pf(x)=[f(x/2)+f((x+1)/2)]/2$. It preserves uniform measure on
$[0,1]$ and halves the Lipschitz seminorm. Hence
$h=\sum_{j\ge0}P^j(d-\bar d)$ converges uniformly, where
$\bar d=\int_0^1d(x)\,dx=(\log2)/2$. It solves
$h-Ph=d-\bar d$. The expected sum of this coboundary over
$L\le t<\tau\vee L$ is $\mathbb E[h(S_L)-h(S_{\tau\vee L})]$.
For justification, truncate the stop, use its integrable length
$\mathbb E\tau=2k+1$, and use boundedness of $h$. Since $X_1\le1$,
(2) proves (1).

## The crossover

For $\epsilon=\exp(\theta k)$, $\theta\ge0$, (1) divided by $k$
converges to $(\log2-\theta/2)_+$. In the transition window
$\log_2\epsilon=2k+s\sqrt{2k}$ at fixed real $s$, the same
expectation divided by $\sqrt k$ tends to

$$
              \frac{\log2}{\sqrt2}\,[\phi(s)-s(1-\Phi(s))].
$$

Here $\phi,\Phi$ describe the standard normal law. Apply the central
limit theorem to $D_k$ (variance $2k$) and use uniform integrability
from the centered second moment. The estimate in (1) also gives
$k\log2+O(1)$ at $\epsilon=1$.

To compare with a cutoff of the form $J\exp(-tk)$, its source-side
value must be $\epsilon=(J/A_w)\exp(-tk)$ on the very same word.
If $V=V_\tau$ and $c(y)=3y/(3y+1)$, this factor is
$J/A_w=V/\prod_{i<k}c(U^i V)$. Such a sample-dependent cutoff
cannot be inserted in (1); the threshold in the drift and in the
stopping argument there is deterministic.
