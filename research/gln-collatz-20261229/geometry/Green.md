# A single trit with the two exact clocks detects every failure component

**Explore · PROPOSED · written proof for review.** This addresses
the cycle question in [OneTrit §5](../individual/OneTrit.md).
The main argument is an elementary positive renewal bound. It
gives an Abel version without a mixing input. To pass to ordinary
size order we use a summable bound from [Columns](../individual/Columns.md)
or the fixed-trit case of [TritMix](TritMix.md).
The missing upper estimate remains open.

Use positive odd integers, $Sx=(3x+1)/2^{g(x)}$ with $g(x)$
the exact two-adic valuation, and $B_n(x)=\sum_{j<n}g(S^j x)$.
A component $D$ consists of starts whose forward tails meet,
possibly at different times. Within it partition further into
classes by
$$
   x\sim y \iff \exists n\ge0:\quad
   S^n x=S^n y,\qquad B_n(x)=B_n(y).
$$
Once equalities hold they persist. Call a component a failure
component if it does not contain 1. For any such component
let $M=\min D$, and, for $r=1,2$, set
$$
 d_r(C)=\lim_{X\to\infty}
      \sum_{x\in C,\ x\le X}
      \frac{\mathbf1_{x\equiv r\ (3)}-1/3}{x},\qquad C\subseteq D .
$$
Write $[v]_+=\max(v,0)$. We claim
$$
      \boxed{\displaystyle
       \max_{r=1,2}\sum_{C\subseteq D}[d_r(C)]_+
                                 >\frac{1}{100M}.}              \tag{55}
$$
Here $C$ ranges over the equivalence classes, for both cycles
with their entering trees and escaping components. In fact replace
$1/x$ by $x^{-\sigma}$ for $\sigma>1$ and the left hand side
by its lower limit as $\sigma\downarrow1$. Then (55) is elementary,
including the short integer check below.

The distinction from a positive minimum in a corrected height
argument matters on cycles. We never need such a minimum,
nor even finiteness of a class's unweighted cardinality.
Our use of both clocks is essential in the estimate given here.

## 1. The group of labels

In an escaping component choose a reference start $z$. Write
$G=\mathbb Z^2$ and set
$$
 \ell(x)=(j-i,B_j(x)-B_i(z))
                      \quad\text{if }S^j x=S^i z.
$$
This is well defined by absence of repetitions. In a cyclic
component use a point $z$ on the primitive odd cycle, let $K$ be
its odd period and $A=B_K(z)$. Use the same label formula in
$$
                        G=\mathbb Z^2/\langle(K,A)\rangle .
$$
Changing the meeting extends a common tail or changes $i$ by
a multiple of $K$ and its clock by the corresponding multiple of
$A$. Thus the label is well defined also in this case. The
fibres are precisely the classes above. Indeed, given equal
labels, first adjust the cycle indices by whole periods when
needed so the two integer differences match, then extend both
meetings to the same reference date. Conversely a synchronized
meeting can be extended to meet the reference.

Always $\ell(x)=\ell(Sx)+(1,g(x))$. Empty labels carry zero
mass. For any failure component $M\ge10000$, by the direct
check in [check_green.py](check_green.py). On a cycle,
$$
        3^K<2^A=\prod_{i<K}(3+1/S^i z)\le(3+1/10000)^K.
$$
The same script checks with integers that the interval contains
no power of two for $1\le K<128$, by testing the next power
above $3^K$. We also have $\alpha=A/K\le8/5$.

## 2. A uniform bound on a Green kernel

Take $1<\sigma<1.01$ sufficiently close to 1. On $G$ form
the measure and Green kernel
$$
     Q=\sum_{a\ge1}3^{\sigma-1}2^{-\sigma a}\delta_{(1,a)},
             \qquad U=\sum_{n\ge0}Q^{*n}.
$$
Its step mass $3^{\sigma-1}/(2^\sigma-1)$ is below one
since its derivative at 1 is $\log(3/4)<0$.
Use counting norms. For every integer $N\ge1$ we have
$$
 \left\|\sum_{n\ge N}Q^{*n}\right\|_\infty
                \le \frac{12}{\sqrt N}+\frac{128}{K},\qquad
                \|U\|_\infty\le14,                              \tag{56}
$$
with $1/K=0$ on an escape. In particular there is no factor
blowing up as $\sigma\downarrow1$.

For proof normalize the step to probability. Its second
coordinate is geometric on positive integers with success
probability $p=1-2^{-\sigma}\in[.5,.51]$. For the sum of $n$
such coordinates write $P(n,t)$ for the probability of $t$.
For $t\ge n\ge1$ we have
$$
             P(n,t)\le\frac4{\sqrt n}
                         \exp\left(-\frac{(n-pt)^2}{t}\right).   \tag{57}
$$
Indeed put $p'=n/t$. From the probability
$\binom{t-1}{n-1}p^n(1-p)^{t-n}$, changing from $p'$ to $p$
costs the factor $\exp(-t D(p'\Vert p))$ where the binary
relative entropy in natural logs is at least $2(p'-p)^2$
by second derivative. If $p'>.8$, the extra
$\exp(-.29^2 n)$ is at most $4/\sqrt n$.
Otherwise the probability at $p'$ is at most the mass at $n$
of $\operatorname{Bin}(t,p')$, by the binomial formula. The
absolute-value Fourier integral bounds this by
$$
 \frac1{2\pi}\int_{-\pi}^{\pi}
   \exp\big(-t p'(1-p')(1-\cos v)\big)\,dv
     \le \sqrt{\frac{\pi}{8n(1-p')}} < \frac2{\sqrt n}.
$$
Here $1-\cos v\ge2v^2/\pi^2$ on the interval. This proves
(57), with the degenerate endpoint $p'=1$ by continuity.

For an escape only one $n$ contributes to a fixed label.
For a cycle the possible $n$ form one progression modulo $K$,
with $t=\alpha n+b$ for a fixed real $b$. There is a number
$u\ge0$ depending on the label such that
$$
           (n-pt)^2/t\ge(\sqrt n-\sqrt u)^2/64
$$
on all contributing terms. If $b\ge0$ take
$u=pb/(1-p\alpha)$, so $n-pt=(1-p\alpha)(n-u)$,
$1-p\alpha\ge.18$, $t\le2(n+u)$. For $b<0$ take $u=0$
and use $n-pt\ge.18n$, $t\le2n$.

The function $v^{-1/2}\exp(-(\sqrt v-\sqrt u)^2/64)$ on
$[N,\infty)$ has at most three monotonic pieces by differentiating
in $\sqrt v$. Its integral is at most $16\sqrt\pi<32$,
by the same substitution. Sum on the progression by the
integral divided by $K$, plus at most $1/\sqrt N$ on each
monotonic piece. Multiplying by 4 proves the tail bound.
Adding the term $n=0$ gives the other assertion in (56).

## 3. The trit error must pay for the minimum

Use arrays on the labels, with $C_\lambda$ denoting the class at
$\lambda$. Put
$$
 \begin{aligned}
 m(\lambda)&=\sum_{x\in C_\lambda}x^{-\sigma},\\
 f(\lambda)&=\sum_{x\in C_\lambda}
                 (x^{-\sigma}-(x+1/3)^{-\sigma}),\\
 d_{r,\sigma}(\lambda)&=\sum_{x\in C_\lambda}
                  (\mathbf1_{x\equiv r\ (3)}-1/3)x^{-\sigma}.
 \end{aligned}
$$
These arrays are absolutely summable. Write $r_a=2^{-a}\bmod3$.
Every $y\in D$ has the odd predecessor $(2^a y-1)/3$
exactly when $y\equiv r_a\bmod3$. That predecessor belongs
to $D$ and has the label of $y$ increased by $(1,a)$.
Reindex $(x+1/3)^{-\sigma}$ by these predecessors. This gives
the exact identity
$$
 m=Q*m+f+E,\qquad
 E=\sum_{a\ge1}3^\sigma2^{-\sigma a}
                    \delta_{(1,a)}*d_{r_a,\sigma}.
$$
Thus $m=U*(f+E)$. Only the positive part of $E$ is needed,
and
$$
       \|[E]_+\|_1\le3\max_{r=1,2}\|[d_{r,\sigma}]_+\|_1 .
$$
The mean value theorem gives
$$
     0\le f\le\frac{\sigma}{3M}m,\qquad
     \|f\|_1\le\frac{\sigma}{3}
        \left(\frac{1}{M^2}+\frac{1}{2M}\right)<\frac{.18}M
$$
by summing over all odd integers at least $M$. Use the first
estimate for the first $N=M$ terms of $U*f$. Use the second
one with (56) for the tail, whose kernel has supremum at most
$1.12$. Hence
$$
  (1-\sigma/3) M^{-\sigma}
   \le (1-\sigma/3)\|m\|_\infty
   \le \frac{1.12\cdot.18}{M}
             +42\max_{r=1,2}\|[d_{r,\sigma}]_+\|_1 .           \tag{58}
$$
The first inequality just uses $x=M$.
As $1-1.01/3>1.12\cdot.18+42/100$, taking the lower limit
proves the asserted Abel version with room to spare.

## 4. Ordinary order and the finite matrix

The only additional input needed is **summability in the octave
index** of the harmonic trit errors across the labels.
Specifically for every interval $J\subseteq[X,2X)$ it suffices
to have
$$
 \sum_\lambda\left|
      \sum_{x\in C_\lambda\cap J}
          (\mathbf1_{x\equiv r\ (3)}-1/3)/x\right|
                               \ll (\log X)^{-2}.                \tag{59}
$$
The labels are determined by the endpoint and clock on any fixed
number of odd steps. Apply [Columns §2](../individual/Columns.md)
at fixed modulus 3, keeping those two marks and projecting to
the labels. Partial summation handles $1/x$. Equivalently
one can use [TritMix §§1,3](TritMix.md) at depth one. In the
argument for (28) first count with constant weight $1/X$
in place of $c(x)$. No use of (22) is then necessary. Before
summing over $(s,y)$ keep each coordinate separately, which
uses exactly the same sum-norm estimate there. Attach the
label $\ell(y)+(n,s)$ and restrict to endpoints in $D$.
Partial summation again gives (59).

Consequently the ordinary sums converge in $\ell^1$ of labels.
Their Abel versions tend to them in that norm, by summation
by parts with the decreasing weight $x^{1-\sigma}$ on tails.
Taking positive parts is a contraction, proving (55).
All these arguments apply simultaneously on the disjoint union
of the labels over failure components for (59).

In particular the unmodified matrices of [Columns (1)](../individual/Columns.md)
already suffice with **fixed modulus three**. For each $r$ take the
sum of the positive parts down that column. By
[OneTrit §5](../individual/OneTrit.md) the argument for convergence
of the column's counting norm applies verbatim to this statistic:
on bounded starts the row labels eventually give exactly the
partition above after removing successes, and the remaining
tail is small in counting norm uniformly. Here use the odd column
representative 5 for residue 2. If any failure exists, the limit
of the maximum of these two statistics exceeds $1/(100M)$ for
each failure component of minimum $M$. If all starts succeed both
limits vanish. The missing direction is an independent upper
bound forcing that vanishing.
