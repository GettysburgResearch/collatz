# What would a Laplace contraction actually prove?

**Explore · PROPOSED diagnostic theorem.** Use $T_c(x)=(3^b x+cb)/2$
on positive integers, $b=x\bmod 2$, with $c$ a fixed positive odd
integer. The intended map has $c=1$. A calculation on the inverse
transfer operator seemed to contract. We identify the obligation
imposed by the full norm, which includes the oscillatory terms,
and exhibit an obstruction to making the remaining estimate solely
with bounded-depth congruences.

## 1. Rates in the matched norm

Put $\gamma=\log_2 3$, $Q_k(x)=\sum_{j<k}(T_c^jx\bmod2)$,
$A_k(x)=3^{Q_k(x)}2^{-k}$. Define
$$
 \begin{aligned}
 W_{k,s}(y)&=\sum_{T_c^k x=y} A_k(x)^s,\qquad
 U_{k,s}(z)=\sum_{y\ge1} W_{k,s}(y)\exp(-zy),\quad \Re z>0,\\
 M_{k,s}&=\sup_{t>0} t^s U_{k,s}(t),\qquad
 m_k=\min_{x\ge1}\log_2(T_c^kx/A_k(x)).
 \end{aligned}
$$
The minimum exists since $T_c^kx/A_k(x)\ge x$. For $s>1$
$$
 \boxed{\quad e^{-1}2^{-s m_k}\le M_{k,s}
                  \le C_s2^{-(s-1)m_k}.\quad}                     \tag{1}
$$
Take $t=1/T_c^kx$ at a minimizing launch for the lower bound.
For the upper bound use $\sup_{u>0} u^s e^{-u}<\infty$ and sum
$\max(x,2^{m_k})^{-s}$ over all $x$.

Let $\tau(x)$ be the first time on any cycle, with infinity
on misses. For each primitive cycle $C$ let $p_C$ be its shortcut
period, $q_C$ the number of odd departures in that period, and
$d_C=1-\gamma q_C/p_C$. Define
$$
       d_*=\inf_C d_C,\qquad
       L=\limsup_{x\to\infty}\frac{\tau(x)}{\log_2 x}.
$$
There is at least the cycle $c,2c$, and $d_C>0$ by the affine
identity with a strictly positive correction. With the usual
extended reciprocal conventions,
$$
     \boxed{\displaystyle
     \liminf_{k\to\infty} \frac{m_k}{k}=\min(d_*,1/L).}             \tag{2}
$$

* Mere convergence $M_{k,s}\to0$ along **some subsequence**
  is equivalent to the absence of escaping positive orbits.
  This allows any number of cycles.
* Exponential decay in $k$ is equivalent to **both** finiteness
  of the set of cycles and a bound $\tau(x)=O(\log(2x))$ for
  all positive integers. For $s>\sigma>1$ the stronger demand
  of exponential decay of $\sup_{t>0}t^\sigma U_{k,s}(t)$
  still implies these two conclusions by the lower bound
  argument in (1), since $T_c^kx\ge1$.
* If $b_s=\liminf_k(-\log_2 M_{k,s})/k$ then
  $\lim_{s\to\infty}b_s/s=\min(d_*,1/L)$, by (1).

### Proof

Put $x_i=T_c^i x$. The exact logarithmic correction
$$
 \alpha_k(x)=\log_2(x_k/A_k(x))-\log_2 x
       =\sum_{i<k,\ x_i\ {\rm odd}}\log_2(1+c/(3x_i))
$$
is bounded by a constant $H_c$ on **every** segment with distinct
departures. Indeed in an octave $[2^j,2^{j+1})$ there are at most
$O_c(2^{(1-\epsilon)j})$ states on such a segment. Discard the last
$j$ departures so the $j$-step images of the remainder are distinct.
At most $O(2^{(1-\epsilon)j})$ possible launches have more than
$.55j$ odd departures in the first $j$ steps by the parity bijection.
All others have $j$-step images at most $(2+cj)3^{.55j}$, by the
affine formula. Take $\epsilon$ sufficiently small and sum the
reciprocal bounds over octaves. The same proof with no discarded
end applies to the union of periodic points by injectivity.
In particular $\sum_C p_C d_C<\infty$. Thus $d_*>0$ exactly
when there are only finitely many cycles.

On an escape $\alpha_k$ stays bounded, giving bounded $m_k$ and
$L=\infty$ by taking all dyadic multiples of that start. With
no escape, $\alpha_k(x)\to\infty$ for each fixed $x$. Truncate
the minimization to a finite range for each prescribed bound by
$\log_2 x\le\log_2 x+\alpha_k(x)$. This proves $m_k\to\infty$
and settles the first assertion.

For a launch reaching cycle $C$, split its trajectory into a
simple part, complete laps and a final fragment. Uniformly in
the launch and the cycle,
$$
             \alpha_k(x)=d_C(k-\tau(x))_++O(H_c).
$$
Indeed each complete lap costs $p_C d_C$ and the fragment and
first part each cost at most $H_c$. Every fixed cycle therefore
supplies an upper bound $d_C$ in (2). Taking $k=\tau(x)$ along
a sequence of growing $x$ with $\tau(x)/\log_2 x\to L>0$ gives
the upper bound $1/L$, including when $L=\infty$. For the lower
bound only finite $L$ needs attention. For every $L'>L$ we have
$\log_2 x\ge \tau(x)/L'-O_{L',c}(1)$, also for the finitely
many small starts. Hence
$$
  \log_2 x+\alpha_k(x)
     \ge \tau(x)/L'+d_*(k-\tau(x))_+-O_{L',c}(1)
     \ge k\min(1/L',d_*)-O_{L',c}(1).
$$
Let $L'$ decrease to $L$.

## 2. The oscillatory term

Write $U=U_{k,s}$. Splitting the two parities gives exactly
$$
 \begin{aligned}
  2^{s+1}U_{k+1,s}(t)= {}&
       U(t/2)+3^s e^{-ct/2}U(3t/2)\\
    &+U(t/2+i\pi)-3^s e^{-ct/2}U(3t/2+i\pi).
 \end{aligned}
$$
In the norm $\sup_{t>0}t^\sigma|U(t)|$ with
$1<\sigma<s<\sigma+1$, the first line including its prefactor
has bound $(1+3^{s-\sigma})/2^{1+s-\sigma}<1$ by strict
convexity in the log. This favorable calculation omits the
entire second line. At $\sigma=s$ the first line alone only
gives one.

Suppose a fixed-depth argument using only congruences at 2
and 3, the usual parity bijection and a monotone upper bound on
$e^{-ct/2}$ gave a common exponential decay rate for every odd
$c\equiv1\bmod 2^B3^K$ for **fixed** $B,K$. Even if the implied
constant depends arbitrarily on $c$, that conclusion is false.

In fact take $n$ arbitrarily large, $q=\lfloor n/\gamma\rfloor$,
$D=2^n-3^q$ and a positive integer $u$ with
$uD\equiv1\bmod 2^B3^K$. This is possible since $D$ is prime
to 6. Put $c=uD$. For **every** word $w$ of length $n$ and
weight $q$, let $Z$ be its additive numerator at $c=1$.
The launch $uZ$ is a positive integer and
$$
                         3^q uZ+cZ=2^n uZ .
$$
This affine equality suffices for the word to be legal by
successive parity readings, since $c$ is odd. The launch
therefore lies on a periodic trajectory with log contraction
per date $(n-\gamma q)/n<\gamma/n$. Its contribution alone
prevents a uniform exponential rate as $n\to\infty$, in both
of the above norms. This does not preclude a rate for $c=1$
based on more than the indicated inputs.

## 3. Which contribution needs a new estimate?

For $s>1$ the full Mellin integral can be written as
$$
 \frac1{\Gamma(s)}\int_0^\infty t^{s-1}U_{k,s}(t)\,dt
        =\sum_{x\ge1}x^{-s}2^{-s\alpha_k(x)} .
$$
This follows by termwise integration. The tail above $x=X$
is $O_s(X^{1-s})$ uniformly in $k$. At a single periodic or
preperiodic launch the summand tends to zero. At **every**
escaping launch it stays positive in the limit. By contrast,
averaging the formal inverse operator over a full trit period
(allowing signed preimages, or taking a period sufficiently
far above zero at each fixed $k$)
for $3\nmid c$ gives mean $((1+3^{s-1})/2^s)^k$, strictly
decaying when $1<s<2$. Indeed the all-ones initial function
transforms by the two inverse branches of weights $2^{-s}$
and $(3/2)^s$ with the latter present on one class in three.
Uniform trits are preserved by the inverse branches after
conditioning on legality. Haar decay therefore gives no
estimate at the atoms responsible for the Mellin limit.

The quantitative contraction route is set aside. The weaker
question of ruling out atoms requires an arithmetic estimate
that is sensitive to actual values, not just bounded-depth
residue tests. See [Local](Local.md) for related failure modes.
