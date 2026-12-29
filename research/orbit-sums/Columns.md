# Conditioning a low bit on the entire suffix

**Explore · PROPOSED.** Let $x_i$, $0\le i<N$, be consecutive
distinct positive states of $T(x)=x/2$ for $x$ even and
$T(x)=(3x+1)/2$ for $x$ odd. Assume $\max x_i\le N^B$
for fixed $B$. Logs and entropies are binary. Write
$$
 n=\log N,\quad K=\lceil Bn\rceil+1,\quad p=1/\log 3,\quad
 \theta=H_2(p),\quad b_j(x)=\lfloor x/2^j\rfloor\bmod2,
                   \qquad W_i=b_0(x_i).
$$

## 1. A finite conditional entropy bound

Choose a uniform date $i$. Use cyclic indexing for the parity
letters $W$ to avoid end conventions, **without** assuming a
cycle of integers. For $j,t\ge0$ and $m\ge1$ with $j+t+m\le K$,
put $U=(b_j(x_i),\ldots,b_{j+m-1}(x_i))$. Then
$$
 \boxed{\displaystyle
 H\!\left(U\mid x_i\bmod2^j,\ W_{i-t},\ldots,W_{i-1}\right)
   \ge m\,\frac{n-\theta(j+t)}{K-j-t}-o(1).}                    \tag{1}
$$
The error is uniform. This holds also for conditioning on
any function of the preceding $t$ and concurrent $j$ parity
letters. Equivalently one may work on valid windows only,
with the same error. At any $j+t\le(1/\theta-\epsilon)n$
the lower bound is a positive constant times $m$ for large
$N$. For $j+t=o(n)$ the coefficient is $1/B-o(1)$.
In particular no predictor of even one such bit from all
these data can have vanishing error. For a predictor with
mean bit error $e_0$, the error word determines $U$ given
the predictor's data. Thus $mH_2(e_0)$ is at least the
left hand side of (1).

To prove this, let $H_l$ be the entropy of the cyclic length-$l$
parity word at a uniform date. Its increments are nonincreasing
by stationarity and conditioning. The first $l$ shortcut
parities and the low $l$ bits of an integer determine each other.
Indeed if two starts differ by $2^j u$ with $u$ odd, then
their first $j$ parities agree and their values after $j$
steps differ by an odd multiple of $u$, by the common affine
iteration. This proves the bijection. Consequently
$H_K\ge n-o(1)$ by distinctness outside the $O(K)$ boundary
dates. Also $H_l\le \theta l+o(1)$ for $l\le K$ since the
odd proportion is $p+O_B(n/N)$ by telescoping the actual
logarithms as in [Gap §2](Gap.md). Therefore
$$
 H_{t+j+m}-H_{t+j}\ \ge\
       m\,\frac{H_K-H_{t+j}}{K-t-j}
                 \ \ge\ m\,\frac{n-\theta(t+j)}{K-t-j}-o(1).
$$
By the bijection the entropy difference agrees with the left
of (1) up to $o(1)$. More explicitly, replace the integer
residues by the formal residues decoded from the corresponding
cyclic words. This changes a joint variable on at most $O(K/N)$
of dates. Its entropy changes by $O(H_2(K/N)+K^2/N)$, by
giving the mismatch flag and, on a mismatch, the correct
variable in either direction. This proves (1).
The bijection and its use for entropy transport are standard,
see also [rStation 170 §4][170]. The finite bound here does
not give conditional fairness. It uses the actual polynomial
upper height and distinctness.

## 2. Entropy at odd dates

Let $i$ now be uniform on the odd dates. Suppose $l\to\infty$,
$l\le(1/\theta-\epsilon)n$. There is $c=c(B,\epsilon)>0$
such that
$$
                        H(x_i\bmod 2^l)\ge c l .                \tag{2}
$$
If every state is in $[M,FM]$ for fixed $F$, and
$l=o(n)$, one can take coefficient $1/B-o(1)$.

Here are details since conditioning on oddness could in
principle remove a large share of the entropy. Work first
at a uniform unrestricted cyclic location, indexed relatively
by zero. For a word $w$ of length $l$ let
$$
   f(w)=H_2\big(\Pr(W_0=1\mid W_{-l},\ldots,W_{-1}=w)\big),
   \quad V=(W_{-l},\ldots,W_{-1}).
$$
Then $\mathbb E f(V)=H_{l+1}-H_l\ge c_0>0$ by the proof
above, using the same hypotheses with a slightly smaller
$\epsilon$. Indeed $K\ge n/\theta-o(1)$ follows already
from the two bounds for $H_K$. With $p_N=\Pr(W_0=1)$,
the chain rule and additional conditioning give
$$
 \begin{aligned}
 p_N H(W_0,\ldots,W_{l-1}\mid W_0=1)
    &\ge \sum_{t=1}^{l-1}\mathbb E[W_{-t} f(V)]\\
    &\ge \mathbb E\left[f(V)\sum_{t=1}^{l}W_{-t}\right]-1 .
 \end{aligned}                                                  \tag{3}
$$
In fact, at date $t$ of the conditioned word one may expose
all $l$ letters immediately before $t$, and then use stationarity.

For $0<\lambda<1/4$ let $A$ be the event that at most
$\lambda l$ of the preceding $l$ letters are ones. Then
$\Pr(A,W_0=1)\le \lambda+1/l+O(l/N)$.
In each interval of $l$ consecutive dates there are at most
$\lambda l+1$ such ones by considering the last one.
By concavity and monotonicity near zero,
$\mathbb E[1_A f(V)]\le H_2(\Pr(A,W_0=1))$,
using conditional success probability zero off $A$.
Choose $\lambda$ small to make this less than $c_0/2$.
Then the last expression in (3) is at least
$\lambda l c_0/2-1$. The bijection and negligible boundary
loss prove (2).

In a bounded ratio strip $M\gg_F N$ and every internal
length-$l$ word has $p l+O_F(1+l/M)$ ones by telescoping.
The last expression in (3) is then at least
$p l\,\mathbb E f(V)-O_F(1)-O(l^2/N)$.
Here $\mathbb E f(V)\ge1/B-o(1)$ for $l=o(n)$.
This proves the improved coefficient.

## 3. Simultaneously growing bottom windows

We use the two-prime invariance and Rudolph argument of
[tame_orbits, rStation 170][170]. That paper in particular
gives a Haar lower bound in an iterated limit via the
entropy of a limiting parity process. For the finite
polynomial-height segments above, a positive Haar component
follows in a **simultaneous** limit whenever $l\to\infty$
as in §2, with no minimum growth rate. Indeed let
$$
     \mu_{N,l}=\frac1l\sum_{h=1}^l
                    \operatorname{Law}_{i\ {\rm odd}}
                                    (\{x_i/2^h\}).
$$
Every weak limit $\mu$ on the circle has the form
$$
                    \mu=c_*\operatorname{Leb}+(1-c_*)\nu,
                       \qquad c_*\ge c>0,                      \tag{4}
$$
where $\nu$ is jointly invariant under multiplication by
two and three and has zero doubling entropy if $c_*<1$.
The stronger coefficient $c_*\ge 1/B$ holds in the extra
case of §2. This does not prove $c_*=1$.

For clarity, the deterministic invariance is [170, Theorem 1][170]:
its normalized errors tend to zero because $N,l\to\infty$
and $p_N\to p>0$. We spell out the moving-law variant of
the entropy transfer in [170, Lemma 4][170]. Let $r$ be a
fixed positive integer. Choose a partition of the circle
into arcs of length $2^{-r}$ with endpoints avoiding atoms
of the limit. For each $h\ge r$ the entropy of this partition
at $\{x_i/2^h\}$ is at least the entropy of the $r$ binary
digits immediately below height $h$ minus one, since each
shifted cell meets at most two ordinary dyadic cells, using
half-open cells. For each of the $r$ alignments, the
disjoint $r$-blocks partition the $l$ digits except for at
most $2r$ boundary digits. Subadditivity then gives
$$
          H_{\mu_{N,l}}(\text{partition})
                     \ge \frac rl H(x_i\bmod2^l)-1-O(r^2/l)
$$
by summing over alignments and concavity. Take the weak
limit, then shift the partition back to the standard one
at further cost at most one. Divide by $r$ and let $r\to\infty$.
The dyadic generator gives doubling entropy at least $c$
bits. Now the decomposition by Rudolph's theorem as in
[170, Theorem 2, proof of part (3)][170] yields (4).

**Boundary.** This positive component is consistent with
a critical odd proportion. Even complete Lebesgue behavior
of the spatial windows would leave open the dependence on
an entire growing lower suffix. [170, Proposition 5][170]
exhibits the distinction for independent parity measures.
No claim here concerns a single trajectory growing faster
than the polynomial upper bound.

[170]: https://rstation.ai/problems/collatz/papers/170
