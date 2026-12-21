# The largest merger class at every deadline

**PROPOSED, source-qualified.** This extends the min-entropy
calculation of [Multiplicity (2)](MULTIPLICITY.md) to arbitrary
dates. It uses [PR 244, Ladder (1)][ladder] for the upper bound
and [PR 230, Supplied (1)][supply] under its block and
supplied-state hypotheses for the lower bound. These analytic
inputs are assumed with their dependencies. No cycle or cutoff
assumption is imposed.

Use $T(2a)=a$, $T(2a+1)=3a+2$, and $Q_t$ counting odd
departures through t steps. At a date t partition
$1\le x\le2^n$ according to the exact answer $T^t x$.
Let $M(n,t)$ be the maximum size of a part. We allow the
stronger test matching the pair $(T^t x,Q_t(x))$ instead.
Both maxima increase weakly with t. Write $M(n,\infty)$
for the respective eventual value on the finite set.

Use base-two logs, $\gamma=\log 3$, $B=2-\gamma$ and
$f(p)=h_2(p)-\gamma p$. With $s=t/n$ put
$$
 F(s)=
 \begin{cases}
   Bs, & 0\le s\le (1-\gamma/4)^{-1},\\
   s f((1-1/s)/\gamma),
         &(1-\gamma/4)^{-1}\le s\le 2/B,\\
   1,    & 2/B\le s\le\infty .
 \end{cases}
$$

**Theorem.** Uniformly at all dates, for either choice of answers,
$$
              \boxed{\log M(n,t)=n F(t/n)+o(n).}                \tag{1}
$$
The first regime reaches about $1.66n$ shortcuts, past the binary
horizon. At $2n/B$ shortcuts the largest class has full exponent
one. This conclusion alone does not even imply positive density.
Indeed at every fixed $s\in(0,2/B]$, the lower exponent in (1)
can be approached at **any** prescribed odd target prime to
three of size $2^{o(n)}$, including moving targets.

## 1. Lower bound

It suffices to prove the theorem along sequences where
$t/n\to s$. Suppose $0<s\le2/B$. Let
$$
       p_0=\max(1/4,(1-1/s)/\gamma).
$$
Take p slightly above $p_0$ but below $\theta$ of
[Images](IMAGES.md), so $p<0.60909$ and
$h_2(p)>\gamma p$. For $q=\lfloor pt\rfloor$ and any
target Y as stated, Supplied gives at least
$$
                         2^{t f(p)-o(n)}
$$
inverse histories into Y with q odd returns in exactly t
steps, since $t/q\to1/p>a_*$ in its notation. They have
distinct positive odd launches by determinism and all satisfy
$x\le Y2^t3^{-q}\le2^n$ for large n. This last step uses
$s(1-\gamma p)<1$. Send p down to $p_0$ to prove the lower
bound. For $s>2/B$ use monotonicity, and for $s=0$ the trivial
bound suffices.

## 2. Cut before repetitions and at the least multiplier

The upper bound needs only unmarked outputs. Take $t=O(n)$
and fix the endpoint Y. For each contributing launch stop at
date $a\le t$, the first repetition if one occurs, and t
otherwise. At each a the endpoint $T^a x$ is uniquely
specified whenever the class is nonempty. For $a<t$ this is
because Y is on a cycle and the map restricted to that cycle
is bijective. The $a$ inputs before this endpoint are distinct.

Write $D_j=j-\gamma Q_j(x)$ and take the maximizing r through a.
Put $q=Q_r(x)$ and $u=Q_a(x)-q$. Then
$$
              0\le D_r\le n+\log(t+1).                          \tag{2}
$$
Indeed $2^{D_r}T^r x=x\prod_{j<r:T^jx\text{ odd}}
(1+1/(3T^j x))$, and by distinctness the product is at most
$\prod_{j=1}^r(1+1/j)=r+1$.

For fixed $a,r,q,u$, there are at most $t+1$ possible
$z=T^r x$. The affine inverse formula reads
$$
 z=2^{a-r-\gamma u}T^a x-
    \tfrac13\sum_{r\le j<a:T^j x\text{ odd}}2^{D_j-D_r}.
$$
The leading term is fixed and the summands are at most one.
Thus it remains to bound the number of histories entering
one fixed z at their least multiplier. For $r>0$, $p=q/r$,
[Ladder (1)][ladder] gives at most
$$
                    2^{r f(p)+o(n)}\qquad(p\le1/2).
$$
The error is uniform for $r=O(n)$, including bounded r.
For $p>1/2$ the same inverse interval argument gives at most
$(r+1)2^{D_r}\le(r+1)2^{rB/2}$. Here every partial drop in
the prefix is at most $D_r$. For $r=0$ there is one possibility.
All the choices cost polynomial factors in n.

## 3. The optimization

Take a subsequence with $t/n\to s\in[0,2/B]$, and pass to
a further subsequence with $r/n\to w$ and $p\to p'$ for
a maximizing positive r. For $p>1/2$ the exponent normalized by
n is at most $sB/2\le F(s)$. Otherwise by (2) we need only
$$
      \max\{w f(p'):0\le w\le s,\quad 0\le p'\le1/2,
                              \quad w(1-\gamma p')\le1\}.
$$
At fixed $w>0$ take $p'=\max(1/4,(1-1/w)/\gamma)$ since
$f$ has its maximum at $1/4$. The result increases with w.
On the second branch this follows because
$f(p)/(1-\gamma p)$ increases up to one half. Its derivative
has numerator $(1-\gamma p)f'(p)+\gamma f(p)$, which is zero
at one half and has negative derivative on the interval.
Thus the maximum is $F(s)$, proving (1). Beyond $2/B$ use
the trivial upper bound. Continuity and the subsequence
argument give the asserted uniformity.

In particular, for fixed $0<s<2/B$, an endpoint with
$2^{nF(s)-o(n)}$ launches must receive all but exponentially
fewer of them with
$$
               Q_t(x)/t\to\max(1/4,(1-1/s)/\gamma).
$$
For each fixed tolerance, strictness in the optimization forces
$r/t\to1$ and $q/r$ to approach that unique optimizer with
an exponential saving for any violation. The suffix then has
$o(t)$ odd departures. This conclusion constrains the merger
class, without determining what the endpoint does next.
The spectrum for other class sizes past the bit horizon remains
open here.

[ladder]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/LADDER.md
[supply]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md
