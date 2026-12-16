# Simultaneous counted merging across powers of three

**PROPOSED, conditional on a pair estimate.** An ordinary source and
a short list of nearby starts at every one of $O(N^{0.53})$ scales
are driven by a common binary input. With high probability, any
member of this list whose adjusted count difference hits zero in
a specified middle window must merge with the source before the
deadline. This is used in [Phase](PHASE.md) for two inverse paths
with the same terminal phase.

## 1. The input and notation

Use $T(x)=(3^u x+u)/2$, $u=x\bmod2$. Write $K_t(x)$ for the odd
count in the first $t$ steps and
$$
         T^t x=g_t(x)x+C_t(x),\qquad g_t(x)=3^{K_t(x)}2^{-t}.
$$
Both $g_t$ and $C_t$ are determined by the first $t$ bits of $x$.
For any pair $X,Y$ with initial integer level $d$, write
$$
             d_t=d+K_t(Y)-K_t(X).
$$
Counted merging means $T^tY=T^tX$ and $d_t=0$. It persists thereafter.

We assume [Leen, Quantitative synchronization of Collatz trajectories,
§4](https://doi.org/10.5281/zenodo.23268755) in the form quoted in
[Weaver 19 §2, (7)](https://rstation.ai/problems/collatz/papers/19).
For $s=0,1$, $Y=3^s X+D$, $X$ binary Haar and any integer $D$, the
probability of failure of counted merging by time $m$, starting at
level $s$, is
$$
                  \ll_\alpha (1+|D|^\alpha)/\sqrt m,
                       \qquad 0<\alpha<1.                       \tag{1}
$$
This follows from the Laplace bound by setting its parameter to $1/m$.
We use $\alpha=1/100$. The symbolic event is tested on $m$ binary
bits. Indeed on each pair of observed words the slopes agree when
the level is zero, and equality is then equality of the affine
constants after substituting $Y=3^sX+D$. It is a literal equality
over the ordinary integers for integral starts. We do not independently
verify the cited synchronization theorem.

## 2. A family determined after consuming a prefix

Let $W$ be uniform on the odd integers of $[e^N,2e^N)$, with $N$
large. Fix $1\le r\le N/10$ and put $X=T^r W$, $C=C_r(W)$.
Use
$$
 D_0=\lfloor N^{0.53}\rfloor,\qquad R=\lceil N^{0.02}\rceil,
 \qquad m=\lfloor 0.08N\rfloor.
$$
For integers $|d|\le D_0$, $|k|\le R$, set
$$
           Y_{d,k}=\lfloor 3^d(X-C)\rfloor+k .                 \tag{2}
$$
All starts are positive for large $N$ since $X-C\ge2^{-r}W$.
The assigned level against $X$ is $d$.

**Middle window.** Except with probability $O(N^{-0.3})$, every
pair in (2) for which $d_t=0$ at *some* date
$\lfloor 0.01N\rfloor\le t\le\lfloor 0.05N\rfloor$ merges
countedly by $m$.

**Nearby levels.** For fixed $B\ge1$ and $0<\delta\le1$, all
the pairs with $|d|\le\delta\sqrt N$, $|k|\le B$ merge countedly
by $m$, except with probability $O_B(\delta+N^{-1/2})$.

Both estimates are uniform in the deterministic choice of $r$.
The use of $X-C$ in (2) matters. A bound for starts at positive
powers of three times $X$ with a bounded additive error would not
give this conclusion for the application.

## 3. The common binary input

Condition on $W\bmod 2^r 3^{D_0}$. Then $g_r,C$ are fixed and
$$
         3^{-D_0}g_r W=H+\theta,\qquad H\in\mathbb Z,
                   \quad 0\le\theta<1
$$
has fixed fractional part. Along the progression of eligible $W$,
$H$ ranges over an arithmetic progression with odd step $3^{K_r(W)}$.
The law of $H\bmod 2^m$ differs from uniform by $O(e^{-cN})$
in total variation, since the progression has length
$\gg e^N/(2^r3^{D_0})$. Moreover
$$
   Y_{d,k}=3^{d+D_0}H+\lfloor3^{d+D_0}\theta\rfloor+k,
       \qquad X=3^{D_0}H+\text{a fixed integer}.
$$
We can do the following simultaneous tests with uniform low bits of
$H$, at this single total variation cost. After observing any first
$t$ bits, the next $m-t$ bits of any one current state are still
uniform. This is because the state is affine with odd integer slope
in the remaining input. The statement also holds at a stopping time
for these bits. Statements about equality at equal adjusted count
are determined by the bits already read, by cancellation of slopes.

For fixed $k$, successive candidates satisfy
$Y_{d+1,k}=3Y_{d,k}+e$ where $|e|\le2|k|+2$ is fixed under this
conditioning. If two successive candidates merge countedly with
initial relative level one, their adjusted levels against $X$
agree thereafter. At level zero,
$Y_{0,k}=X-\lceil C\rceil+k$. To obtain the nearby-level estimate,
apply (1) at time $m$ to these zero-level pairs and to all the
successive pairs in the specified range, and sum the failure
probabilities. We used $\mathbb E C^\alpha=O(1)$. Under fair bits,
the affine intercept is built by the recursion
$C'=(3^u C+u)/2$ starting at zero. Subadditivity of the $\alpha$
power and $\mathbb E (3^u/2)^\alpha<1$ give the bound, also with
a prescribed first odd bit. On the ordinary interval the parity
word probabilities through $r$ are bounded by twice those in that
model, by the binary bijection.

## 4. Reducing the list before testing crossings

At $t_0=\lfloor0.01N\rfloor$ keep one candidate for each distinct
pair consisting of a current state and its adjusted level against
$X$. This choice is measurable by the first $t_0$ bits. Along any
one $k$ chain the number needed is at most one plus the number of
successive pairs which have failed to merge countedly. Thus by (1)
the expected list size, even conditionally as in §3, is
$$
           \ll R\big(1+D_0(1+R^\alpha)/\sqrt N\big)
                         \ll N^{0.06}.                           \tag{3}
$$

With failure probability $O(N^{-3})$ we have $C\le N^5$ and
$g_t,C_t\le N^5$ for every candidate and for $X$ through $m$.
For the latter estimates, under the uniform model the bits of any
one start are fair, so $\mathbb E g_t=1$, $\mathbb E C_t=t/4$.
Use Markov's inequality and sum over $O(N^{0.55})$ starts and $O(N)$
times. The bound for $C$ follows by the odd first-bit model as above.
These are marginal tests, with no conditioning on a future good event.

For each retained candidate let $\tau$ be the first zero of its
adjusted level after or at $t_0$, discarding it if there is no zero
by $\lfloor0.05N\rfloor$. At that time
$3^d g_\tau(Y)=g_\tau(X)$, hence
$$
 T^\tau Y-T^\tau X=C_\tau(Y)-C_\tau(X)-g_\tau(X)C
                              +O(g_\tau(Y)(R+1)).
$$
The absolute difference is at most $N^{11}$ on the preceding good
event. The difference itself is determined at $\tau$ by cancellation
of slopes. Test only this bound at $\tau$, without conditioning on
the good event. By (1), the conditional probability that a tested
pair still fails at $m$ is $O(N^{-1/2+11\alpha})$. Summation by
(3), plus the probability discarded above, proves the middle-window
estimate. A candidate omitted from the list has exactly the same
subsequent states and levels as a retained one, so the estimate is
simultaneous as claimed.
