# A near-square-root disagreement obstruction over every field

**Explore · PROPOSED.** This sharpens [Drift](Drift.md) and avoids
assuming the ordinary pair asymptotic or an angular correlation law.
The positive shortcut is $T(2u)=u$, $T(2u+1)=3u+2$.
Let f be a Boolean label invariant on a tail, with both values
occurring at arbitrarily large inputs coprime to three. In
particular this covers every exactly invariant nonconstant label.

For any fixed finite list of distinct affine inputs $3^{a_i}n+b_i$,
integer $a_i\ge0$, integer $b_i$, any field, coefficients $c_i$
not all zero and any constant C, let
$$
       D(X)=\#\left\{n\le X:
                  \sum_i c_i f(3^{a_i}n+b_i)\ne C\right\}.
$$
Take positive n, ignoring any fixed initial part with nonpositive
arguments. We obtain
$$
 \boxed{\quad \text{For some }A>0,\qquad
    \limsup_{X\to\infty}
        \frac{\sqrt{\log X}\,(\log\log X)^A}{X}\,D(X)=\infty .\quad}  \tag{1}
$$
Here A can depend on the input list. In particular a saving of
any fixed positive power beyond the square-root logarithm is
impossible. For adjacent differences one may take any $A>7$.
The $\limsup$ in (1) is essential to the statement proved here.

The new step for adjacent differences is an approximation of
$u\mapsto f(\lfloor 2^u x\rfloor)$ by itself at a **fixed lattice**
of earlier real scales. This approximation can be iterated with
a summable error on geometric blocks of scales. The argument for
a general list is in §3.

## 1. Replace a random count by a deterministic change of scale

Assume for contradiction that on every large octave
$$
  2^{-N}\#\{2^N\le n<2^{N+1}:f(n)\ne f(n+1)\}
                             \ll\frac1{\sqrt N (\log N)^7}.       \tag{2}
$$
Use $F_v(x)=f(\lfloor2^v x\rfloor)$ for real v, on $x>0$, assigning
any value at zero. Norms are in $L^1$ on an arbitrary fixed compact
interval $I\subset(0,\infty)$ of positive length. Put
$\gamma=\log_2 3$, $\tau=2-\gamma>0$ and
$E(v)=1/(\sqrt v(\log v)^7)$ for large v. By (2),
$$
              \|F_{v+1}-F_v\|_1+\|F_{v+\gamma}-F_v\|_1
                                      \ll_I E(v).                  \tag{3}
$$
Indeed for $m=\lfloor2^v x\rfloor$ the finer numbers are $2m$ or
$2m+1$, and $3m$, $3m+1$ or $3m+2$. We have $f(2m)=f(m)$ and
$f(3m+2)=f(2m+1)$, and the adjacent comparisons cost (2) over a
bounded number of octaves. The same counting gives an exceptional
set of measure $O_I((1+W)E(v))$ where any integral shift by at
most W from $\lfloor 2^v x\rfloor$ changes its label, for
$W\le2^{v/2}$. Take the union over the adjacent edges within that
distance.

For each integer $0\le l\le v/8$ we claim
$$
                       \|F_{v+\tau l}-F_v\|_1
                                    \ll_I (\log v)^{-2}.          \tag{4}
$$
Write $w=v+\tau l$, $n=\lfloor2^w x\rfloor$, $q=Q_{2l}(n)$.
The first $2l$ parities are distributed as fair bits with total
variation error $O_I(2^{2l-w})$, by complete binary periods.
Every intermediate integer is large since $T^i n\ge n/2^i$.
The affine formula gives
$$
                  T^{2l}n = 2^{v+\gamma(q-l)} x + R .
$$
The absolute value of the rounding remainder R is bounded by a
function of the parity word alone. Start a bound at one and update
it via $D'=(3^eD+e)/2$ for each parity e. On fair bits the square
root has bounded expectation, by the contracting coefficient
$(1+\sqrt3)/(2\sqrt2)$ from [Ties (6)](Ties.md).

Consequently outside measure $O_I((\log v)^{-2})$ we have both
$|R|\le W=(\log v)^4$ and $|q-l|\le J=\sqrt v\log v$, by
Markov and the binomial variance. Use (3) over all integer
$|j|\le J$ to compare $F_{v+\gamma j}$ with $F_v$, discarding the
union of **adjacent** translation disagreements between successive j.
Also discard any integral shift disagreement through $W+1$ at
these scales. The total discarded measure in this step is
$$
          O_I\big((1+J)(1+W)E(v)\big)=O_I((\log v)^{-2}).
$$
Now take the actual $j=q-l$. Since $f(n)=f(T^{2l}n)$ this proves
(4), without requiring any independence of the count and the
argument x.

## 2. Uniform approximation along the lattice

In (4), starting at v, repeatedly take $l=\lfloor v/8\rfloor$
with v updated at each step, shortening only the last step to
reach a prescribed $v+k\tau$, k a nonnegative integer. At each
full step v grows by a factor bounded away from one for large v.
Thus
$$
          \sup_{k\ge0}\|F_{v+k\tau}-F_v\|_1
                                    \ll_I 1/\log v.              \tag{5}
$$
Indeed the sum of the bounds is dominated by a constant times
$\sum_{j\ge0}(\log v+cj)^{-2}$ for some fixed $c>0$.

The functions $u\mapsto F_{u+k\tau}$ are continuous into $L^1(I)$
by bounded convergence off the rounding boundaries. They converge
uniformly on bounded u intervals by (5). The continuous limit
$G(u)$ has period $\tau$ by definition and period one by (3).
Since $\tau$ is irrational, it is independent of u. Thus $F_v$
converges in local $L^1$ as real $v\to\infty$ to one Boolean
function F. The identity $F_v(ax)=F_{v+\log_2 a}(x)$ gives
$F(ax)=F(x)$ almost everywhere for each fixed $a>0$. Hence F is
constant almost everywhere, for instance by taking $a=2,3$ and
using Fourier uniqueness on the logarithmic circle. The lower
logarithmic density argument in [Drift §4](Drift.md) contradicts
this conclusion. This proves the impossibility of (2).

## 3. Passing from a sparse affine error to (2)

Suppose (1) fails, so
$$
                  D(X)\ll_A X(\log X)^{-1/2}(\log\log X)^{-A}
                                      \qquad\text{for all } A>0.  \tag{6}
$$
The translation subtraction and binary prefix in
[Isolation §1](Isolation.md) preserve (6). The prefix has fixed
length and an injective argument on the high variable, so its
exception count on $[1,X]$ is bounded by the old one on
$[1,O(X)]$, plus $O(1)$. We therefore have (6) for a pair.
Normalize it as in [Drift §1](Drift.md), obtaining $d>a$ and
$3\nmid c$ there.

Follow exactly the modified pair process in Drift §2 for only
$$
                      k=\lceil B\log\log(N+10)\rceil
$$
blocks from the starting pair $n,n+1$, n uniform in the ordinary
octave $[2^N,2^{N+1})$. Here B is fixed for now. Then disable
all extra rules and continue with just the ordinary tape through
a total of $\lfloor N/2\rfloor$ individual bits. The octave supplies
all these bits with the exact fair distribution. During the first
k blocks every integer used lies between $2^N(\log N)^{-C_1}$ and
$2^N(\log N)^{C_1}$ for some constant $C_1$ depending on B and
the fixed rule. During the rest it remains above the invariant
cutoff for all large N by the lower multiplier $1/2$ per step.

As in Drift §3, at most $2^{kL}$ prefixes per test suffice for
injectivity of the exception argument for each coin string. This
time all losses, including the number of tests and the range
enlargement, are polynomial in $\log N$. Thus (6) bounds the chance
of any actual exception by $O(N^{-1/2}(\log N)^{-7})$, choosing
A after B.

For the probability of surviving the ordinary continuation, let
$\mathcal E$ denote nonfusion at the end of the modified blocks.
At that cut use [Ties (9)](Ties.md) on the remaining fresh bits.
With g and $R_i$ as in Drift §2, this gives an upper bound
$$
  \frac{C}{\sqrt N}\,
   \mathbb E\left[1_{\mathcal E}
          \big(1+g+\sqrt{\log(2+|R_1|+|R_2|)}\big)\right]
                    \ll N^{-1/2}\exp(-c_1 k/2).
$$
Indeed (3) of Drift bounds the second moment of the parenthesis
uniformly, and $\Pr(\mathcal E)\ll\exp(-c_1 k)$. Take B large
enough to make this $O(N^{-1/2}(\log N)^{-7})$. Initial disagreement
requires an exception or nonfusion, proving (2) and the contradiction.

For binary sections of f one can use the same conclusion after
grouping coincident endpoint pairs in [Labels §3](Labels.md).
This proof gives a lower obstruction on a subsequence, with a
logarithmic loss compared to a fixed positive square-root constant.
It supplies no upper bound for a nonconstant exact component label.
