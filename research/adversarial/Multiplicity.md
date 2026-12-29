# The multiplicity of an affine Collatz map

**Proposed results.** We answer the exponential-rate part of the
multiplicity questions in [Silva §8](https://hexagonmath.org/pdf/2612.10637v1).
Use [Composite](Composite.md) for notation and its proposed proof
of the affine series estimate. Fix odd $a\ge3$, with additive
constant 1 for now. Sum over occupied maps (grade and constant)
at length $k$, and write $m$ for their individual multiplicities.
All logarithms are natural.

## 1. All moment orders

For $q\ge0$ put $P(q)=\lim_k k^{-1}\log\sum m^q$. Write
$L=\log a$, $H=H_2$ and $s(x)=\min(H(x),xL)$. The limit exists and

$$
 P(q)=
 \begin{cases}
 \max_{0\le x\le1}\{qH(x)+(1-q)s(x)\}, &0\le q\le1,\\
 \max\{\log2,\phi(q)\}, &q>1,
 \end{cases}
 \qquad \phi(q)=q\log(1+a^{1/q-1}). \tag{1}
$$

In particular for the distribution of the map of a uniform word the
Rényi entropy of order $q\ne1$ divided by length tends to
$(P(q)-q\log2)/(1-q)$. At order one the answer is $s(1/2)$ by
the grade chain rule, concentration and Composite (8). Also

$$
 \lim_k k^{-1}\log\max m=\log(1+1/a)=:u_* . \tag{2}
$$

**Proof.** For $0\le q<1$ fix any grades $h/k\to x$. The Rényi entropy
of the map conditional on the grade lies between Shannon and log
support. Both have rate $s(x)$ by Composite (8). Multiplying the
conditional probabilities by $\binom kh$ gives rate
$qH(x)+(1-q)s(x)$ for the grade sum. There are only $k+1$ grades,
so take subsequences of maximizing grades. At $q=1$ the sum is $2^k$.
For $q>1$, integrality gives $\sum m^q\ge 2^k$. Jensen on the
$a^h$ possible constants gives a lower bound
$\binom kh^q a^{(1-q)h}$ for the grade sum. The largest such
bound has rate $\phi(q)$ by the binomial theorem. Put

$$
 B=\max\{2^{1/q},1+a^{1/q-1}\},\qquad p=1-B^{-1}.
$$

Then $\rho_a(q,p)\le B-1$ in Composite (6). For the geometric term
this follows from $B^q-1\ge1$. By Composite (7),

$$
 \|m_{k,h}\|_q
 \le (1-p)^{-k}\left(\frac{1-p}{p}\right)^h
 \|\mu_{h,a}\|_q
 \le B^k e^{o(k)}
$$

uniformly for $0\le h\le k$, since an $o(h)$ error in the exponent
has supremum $o(k)$ over this range. This proves (1). Squeeze
the maximum between $2^{-k/q}\|m\|_q$ and $\|m\|_q$ and send $q$
to infinity to get (2).

## 2. Location of the transition

Let $\alpha$ be the unique interior root $H(\alpha)=\alpha L$,
and write $x_q=(1+a^{1-1/q})^{-1}$ for $q>0$. Then

$$
 \phi(q)=\max_x \{qH(x)+(1-q)xL\},\qquad
 \phi'(q)=H(x_q)-x_q L.
$$

The maximum is unique at $x_q$, which decreases strictly with $q$.
In particular $\phi$ is strictly convex, with limiting slope $u_*$.

* For $a=3$, $\alpha>1/2$. Then $P=\alpha L$ up to
  $q_0=L/\log(a\alpha/(1-\alpha))<1$, and $P=\phi$ thereafter.
  For $q<1$ one maximizes on $[0,\alpha]$ by clipping $x_q$ to
  that interval, and on $[\alpha,1]$ at $\alpha$. The two branches
  join with derivative zero. For $q>1$, $\phi$ is already increasing
  at 1.
* For $a\ge5$, $\alpha<1/2$. Then $P=\log 2$ up to the unique
  $q_c>1$ satisfying $\phi(q_c)=\log 2$, and $P=\phi$ thereafter.
  Indeed $x=1/2$ attains the upper bound $\log2$ for $q\le1$, and
  $\phi'(1)<0$. The right derivative at $q_c$ is
  $t_c=\phi'(q_c)>0$.

## 3. Exact exponential upper tail

For each $0<t<u_*$,

$$
 \lim_{k\to\infty}\frac1k\log\#\{m\ge e^{tk}\}
 =J(t):=\inf_{q\ge0}\{P(q)-qt\}. \tag{3}
$$

Thus for $a=3$ the rate is $x_q L$ at the unique $q>q_0$ with
$\phi'(q)=t$. For $a\ge5$ the same formula holds above $t_c$ on
the increasing branch, and the rate is $\log2-q_c t$ below and at
$t_c$. To sample by uniform map, subtract $P(0)$ from the rate.
No assertion at the exact threshold $u_*$ is needed.

Markov's inequality gives the upper bound. For the lower bound
first take any $q$ inside the increasing branch and put $v=\phi'(q)$.
Under weights proportional to $m^q$ the quantity $k^{-1}\log m$
lies in $(v-\epsilon,v+\epsilon)$ except for exponentially small
mass. Indeed use the moment ratios at $q\pm\delta$ for sufficiently
small fixed $\delta$ and differentiability at $q$.

This gives at least
$\exp(k(P(q)-q(v+\epsilon)+o(1)))$ maps there. One grade retains
this rate. For $t$ within the derivative range, or its positive left
endpoint, use $v>t$, then let $\epsilon\downarrow0$ and $v\downarrow t$.

The gap $0<t<t_c$ requires more than tilting. Choose $v>t_c$,
and use these maps as prefixes of length $\lfloor\lambda k\rfloor$
for $0<\lambda<1$ with $\lambda(v-\epsilon)>t$. At the remaining
length take a grade near half, and append **one** representative
for each of its distinct maps. There are $\exp((1-\lambda)k\log2+o(k))$
such suffixes by Composite (8). Distinct pairs give distinct maps,
and each prefix multiplicity survives. In fact, as in Silva (11),

$$
 B_{uw}=a^{h(w)} B_u+2^{|u|}B_w .
$$

Reducing first modulo $a^{h(w)}$ recovers the chosen suffix $w$,
hence its full integer $B_w$. Subtracting its contribution then
recovers the prefix class. The result is unchanged on varying the
prefix representative. Thus the liminf is at least

$$
 \lambda(P(q)-q(v+\epsilon))+(1-\lambda)\log2 .
$$

Let $\epsilon\downarrow0$, $\lambda\downarrow t/v$ in that order
and finally $v\downarrow t_c$. This proves (3) across the gap.

All exponential statements hold for any fixed positive odd additive
constant by the bounded incidence of the two partitions at the end
of [Composite](Composite.md). For instance each old fiber of size
$M$ meets some new fiber of size at least $M/(1+b)$, and at most $b$
old fibers can choose the same new one. In reverse the bounds
interchange. Use continuity on the interior of (3), or the elementary
comparison of the power of a bounded sum with the sum of powers for
(1).

