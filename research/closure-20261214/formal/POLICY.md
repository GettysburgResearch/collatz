# Finite inverse policies and one trit of the stationary law

**PROPOSED theorem.** At every tilt strictly in the
absolutely continuous range, the best stationary pressure of
an $r$-trit inverse policy approaches the optimal value faster
than every inverse power of $r$, even with the gap capped at
$C r$. At every finite $r$ there is a strict gap. We give upper
and lower bounds in terms of **one increment** of the trit law.
The comparison itself is elementary. The rapid rate uses
[PR 237, TILTED (2)][T].

The stationarity convention matters. The finite chain has a
fresh uniform top trit after each transition, as in
[PR 230, SUPPLIED §1][S]. A deterministic supplied integer
does not have that property. The last section explains the
remaining distinction in the critical case $p=1/3$ of
[ATOMS](../global/ATOMS.md).

## 1. Model and result

Use natural logs. Put $q_g=p(1-p)^{g-1}$, $g\ge1$, for $0<p<1$.
An inverse gap $g$ at a ternary unit $y$ is legal if
$I_g y=(2^g y-1)/3$ is a ternary unit. Take a window of
$r\ge2$ trits on units. A policy chooses a legal gap using only
this window. The new window has the first $r-1$ trits of $I_g y$
and an independent uniform last trit. Thus it is determined
in law by the previous window and gap. We optimize over
stationary state and action flows of this chain, allowing
randomized policies.

Write $Y,G,Z$ for the old window, gap and new window in such a
flow. Define the loss, the negative of normalized pressure, by
$$
    \mathcal D=-H(G\mid Y)-\mathbb E\log(3q_G).
$$
Write $\delta_r(K)$ for its minimum over policies with
$G\le K$, for $K\ge6$. Write $\delta_r(\infty)$ for the
infimum with finite mean. Finite mean implies finite entropy
by comparison with a geometric law.

Let $\mu_j$ be the $j$-trit distribution of
$\sum_{i\ge1}3^{i-1}2^{-G_1-\cdots-G_i}$ using iid gaps of
law $q$. It is supported on units. Write $\bar\mu_{r-1}$
for $\mu_{r-1}$ extended with a fresh top trit and put
$$
              e_r=\|\mu_r-\bar\mu_{r-1}\|_{\rm TV}.
$$
Total variation is half the $\ell^1$ distance. We have
$$
    \delta_r(\infty)
       \ \ge\ \frac{e_r^2}{2r}
       \ \ge\ \frac{1}{8r}\left(\frac p{2-p}\right)^{2r}.        \tag{1}
$$

For the upper bound assume that the densities $W_j$ of
$\mu_j$ relative to additive Haar have uniformly bounded
$L^v$ norms for some $v>1$. For $K\ge6$ put
$\eta=e_r+(1-p)^K$. Then
$$
      \boxed{\quad \delta_r(K)\ \ll\
           (K+1)r\,\eta^{(v-1)/(2v-1)} .\quad}                   \tag{2}
$$
Constants are uniform on compact subintervals of $0<p<1$
with the indicated uniform norm bound, for fixed $v$. Thus
on any compact interval with binary entropy
$-p\log p-(1-p)\log(1-p)>p\log3$, taking $K=\max(6,r)$ gives
$$
                  \delta_r(K)\ll_A (1+r)^{-A}
                             \qquad(A>0).                        \tag{3}
$$
Indeed TILTED gives the norm bound for some $1<v\le2$
uniformly there, as well as rapid convergence of $e_r$
to zero by $2e_r=\|W_r-W_{r-1}\|_1$.

## 2. Reversing one edge

Since $Y=(3Z+1)/2^G$ modulo $3^r$, the pair $(G,Z)$
recovers $Y$. Entropy balance and stationarity give
$$
 H(G\mid Y)+\log3=H(G\mid Z),\qquad
 \mathcal D=\mathbb E D_{\rm KL}(\mathcal L(G\mid Z)\Vert q).    \tag{4}
$$
Run the stationary flow for $r$ steps using the given policy
and independent choices. Start the reversed chain in the same
window law $\nu$ but replace its conditional gap law by $q$.
The relative entropy of the actual reversed path with respect
to this experiment is $r\mathcal D$ by (4) and the chain rule.
Under the replacement, $r$ independent forward maps
$z\mapsto(3z+1)/2^g$ produce $\mu_r$ from every initial window.
Thus $D_{\rm KL}(\nu\Vert\mu_r)\le r\mathcal D$ by projection.
The window law $\nu$ already has a fresh top trit. Contracting
total variation by dropping and refreshing that trit gives
$e_r\le2\|\mu_r-\nu\|_{\rm TV}$. Pinsker's inequality proves
the first part of (1).

For the second part let $\phi(\xi)$ be the mean character
$e^{2\pi i \xi y}$ for the infinite series, with the usual
interpretation for fractions of ternary denominator. Splitting
off the first binary step gives
$$
       \phi(2\xi)=(1-p)\phi(\xi)+p e^{2\pi i\xi}\phi(3\xi).
$$
Doubling preserves the exact order and tripling reaches every
character of the preceding order. Hence the maximum modulus
at exact order $3^r$ is at least $p/(2-p)$ times the maximum at
order $3^{r-1}$. Start at one for order one. These nontrivial
top characters vanish against $\bar\mu_{r-1}$, so their
moduli are at most $2e_r$.

## 3. A nearly stationary forward kernel

In an ideal edge take $Z\sim\mu_r$, $G\sim q$ independently
and $Y=(3Z+1)/2^G\bmod3^r$. Then $Y\sim\mu_r$. The conditional
law of $G$ given $Y=y$ is a legitimate policy $\pi_y$.
Every unit cylinder has positive mass, since one may invert
to another unit with a gap at most six, repeatedly. This uses
the cycle of two modulo nine. The policy can also be evaluated
from
$$
       \pi_y(g)=
            \frac{3 q_g W_{r-1}(I_g y)}{W_r(y)}
$$
on legal gaps. The actual finite kernel with this policy gives
the identical edge except for refreshing the last trit of $Z$.
Its output law from $\mu_r$ is $\bar\mu_{r-1}$.

The mean loss of $\pi$ from the single input law $\mu_r$
is nonpositive. Indeed on the ideal edge
$$
        H(G\mid Y)=H(q)+H(\mu_{r-1})-H(\mu_r),
$$
since $(Y,G)$ determines and is determined by $(G,Z\bmod3^{r-1})$.
Consequently its loss is $H(\mu_r)-H(\mu_{r-1})-\log3\le0$.

Replace gaps above $K$ by a fixed legal one at most six,
chosen for each window. Call this policy $\pi^K$ and the finite
transition matrix $P$. With $\tau=(1-p)^K$,
$$
     \|\mu_r P-\mu_r\|_{\rm TV}\le\eta,\qquad
     \mathbb E_{\mu_r}\mathcal D_y(\pi^K)\le C(K+1)\tau ,          \tag{5}
$$
where $\mathcal D_y$ denotes the entropy and expected log
weight expression at a fixed input. Indeed the probability
of replacement on the ideal edge equals $\tau$. The loss in
entropy is at most the entropy of the replacement flag plus
$\tau H(q)$, by memorylessness and conditioning. The log
weight can only improve under the replacement. Also
$|\mathcal D_y(\pi^K)|\le C(K+1)$ at every window.

## 4. Closing the flow

There is an exact reset to the uniform law on unit windows in
$r-1$ steps from every initial window. Use gaps at most six
chosen using just the current first two trits. These gaps
can send the first output trit to either desired unit trit.
Use a fixed choice for that trit until the last gap and
then choose a uniform unit trit, independently. To check the
reset, realize the fresh digits by a Haar tail beyond the
original $r$ trits. The decisions up to the last step involve
only the original $r$ trits and coins. The unused original
tail maps to the tail above the first output trit by a unit
multiplication and translation. This gives exactly the
announced law. Equivalently one may expose these digits
one at a time as in the finite transition rule.

Let $u_r$ denote the uniform unit-window law and
$f=d\mu_r/du_r$. For $M$ sufficiently large, rejection from
$u_r$ with acceptance probability $\min(f,M)/M$ has success
probability at least $1/(2M)$ and accepted law $\lambda$ with
$$
                 \|\lambda-\mu_r\|_{\rm TV}\ll M^{1-v}.          \tag{6}
$$
This follows by bounding $\int_{f>M}f\,du_r$ using the norm
assumption.

Start from $u_r$ and perform the test. On acceptance run $N$
steps of $\pi^K$. On rejection omit those steps. Finish with
the same reset in either case. Expected visits and edge counts
up to this stopping rule, divided by expected duration, give a
stationary flow. The start and end laws are equal, and every
transition uses the required fresh digit. Conditioning the
action on the window alone can only increase its average
entropy relative to keeping the phase of the procedure. Thus
the resulting ordinary stationary window policy has loss at
most the mean cost of this procedure per step.

During the accepted part, (5), (6) and total variation
contraction give
$\|\lambda P^i-\mu_r\|_{\rm TV}\ll M^{1-v}+i\eta$.
The reset uses $r-1$ bounded-cost steps and the expected
duration is at least $N/(2M)$. Consequently
$$
       \delta_r(K)\ \ll\
         (K+1)\big(\tau+M^{1-v}+N\eta\big)+ rM/N .               \tag{7}
$$
For small $\eta$ choose $M=\eta^{-1/(2v-1)}$ and
$N=\lceil\eta^{-v/(2v-1)}\rceil$. This proves (2). When $\eta$
is bounded below one can use any stationary policy supported
on gaps through six.

If strict positivity on all legal actions through $K$ is
desired, mix this flow with an arbitrarily small proportion
of a stationary flow using all of them. Such a reference policy
has a stationary law positive throughout. To see this, the
reset paths from every state have positive probability under
the reference policy, so every state can be reached. Convexity
of loss in the flow preserves (3) when the proportion is
sufficiently small.


## 5. What transfers to supplied roots

For each fixed positive policy with these finite parameters,
[Weaver 127 v1, Theorem 5][W] gives uniform Cesàro convergence
from every supplied unit to the stationary law with independent
Haar trits above the window. The one-step expected loss is a
continuous function of that window. Thus for each $A>0$ there
exist positive policies with $K=\max(6,r)$ for which
$$
 \limsup_{n\to\infty}\sup_{y\in U}\frac1n
       \mathbb E_y\sum_{i<n}\log
          \frac{\pi_{Y_i}(G_{i+1})}{3q_{G_{i+1}}}
                     \ \ll_A (1+r)^{-A}.
$$
Here $U=\mathbb Z_3^\times$ and $Y_i$ is the actual trit state
after the first $i$ inversions. In particular Gibbs' inequality
gives the same upper bound on
$$
  \limsup_n\sup_{y\in U}-\frac1n\log
      \sum_{w\ \mathrm{legal\ from}\ y,\ |w|=n,\ w_i\le K}
                                 \prod_{i=1}^n 3q_{w_i}.
$$
All inversions here must end at units. The limit in time is
taken **before** the window grows. No uniform burn-in time is
provided by this argument. At $p=1/3$ this leaves open whether
the uncapped partition sums at $-2$ have divergent sum in $n$.

[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/TILTED.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md
[W]: https://rstation.ai/problems/collatz/papers/127/v1
