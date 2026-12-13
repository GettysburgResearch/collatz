# How far a ternary potential can reduce the backward cost

**PROPOSED written theorem.** This analyzes the variational
choice in [BUDGET (4)](BUDGET.md), on arbitrary depths and
before finite rounding. Use
$$
   \gamma=\log_2 3,\quad \alpha=1/\gamma,\quad
   p_0=-\log_2(1-\alpha),\qquad
   b(p)=\frac{3^{p-1}}{2^p-1}.
$$
Thus $1<p_0<2$ and b is minimized there, with
$$
         b(p_0)=3^{-(1-H_2(\alpha))},
$$
where $H_2$ is binary entropy in bits. Use Haar probability
$\mu$ on the ternary units. Define
$$
 T_g(z)=\frac{3z+1}{2^g},\quad a_g=\frac3{2^g},\qquad
  (P f)(y)=\max_{\substack{g\ge1\\z=(2^g y-1)/3\ \mathrm{unit}}}
                                               a_g f(z).
$$
Ternary units means $\mathbb Z_3^\times$. These $T_g$ are
affine branches, each a ternary contraction by $1/3$ and
each corresponding to one prescribed gap of the odd map.
For functions of at most l trits, P needs at most $l+1$
trits, taking $l\ge1$. On bounded nonnegative functions
the maximum exists since $a_g\to0$.

For $m\ge2$ and $1\le p<\infty$, set
$$
   C_m(p)=\inf_\lambda
       \int (1-\lambda+P\lambda)_+^p\,d\mu ,
$$
where $\lambda\ge0$ is any real table indexed modulo
$3^{m-1}$ on the units. Then for each fixed $p\ge p_0$,
$$
 \boxed{\displaystyle
       \min(1,b(p))^m e^{-O_p(m^{1/3})}
            \ \le C_m(p)\le\min(1,b(p)^{m-1}).}                  \tag{1}
$$
Moreover, for **every** fixed $1\le p<\infty$,
$$
 \boxed{\displaystyle
          C_m(p)\ge b(p_0)^m e^{-O_p(m^{1/3})}.}                  \tag{2}
$$
These are elementary and particular to this optimization.
In particular the best fixed p at exponential precision already
attains the usual binary entropy cost at $m$ trits, or $\gamma m$
bits. The potential can help finite bounds without giving an
automatic improvement in that exponent. We do not claim a sharp
rate at each fixed $p<p_0$.

With the additional input [TAIL](../harmonic/TAIL.md) and
its dependencies,
$$
         C_m(2)\asymp 1/m,\qquad
                     C_m(p)\asymp_p1\quad(p>2).                  \tag{3}
$$

## 1. The algebra of the two estimates

Let $A_0=1$, $A_j=P^j1$. Each gap word of length j
maps the units into a set of measure $3^{-j}$.
Bounding the maximum by the sum after raising to the
power p gives
$$
                 \int A_j^p\,d\mu\le b(p)^j.                      \tag{4}
$$
Taking $\lambda=\sum_{j=0}^{m-2} A_j$ is allowed.
By subadditivity $1-\lambda+P\lambda\le A_{m-1}$.
This and $\lambda=0$ prove the upper estimate.

For the lower estimate denote the positive part by D.
Consider any finite ternary history indexed from $-K$
through M, with gaps g satisfying
$$
               y_i=T_{g_i}(y_{i+1}),\qquad -K\le i<M.
$$
Use weights $w_0=1,\ w_{i+1}=w_i a_{g_i}$ in both
directions. Then
$$
   \sum_{i=-K}^{M-1}w_i D(y_i)
        \ge \sum_{i=-K}^{M-1}w_i
                  + w_M\lambda(y_M)-w_{-K}\lambda(y_{-K}) .      \tag{5}
$$
The inequality holds for every choice of the table, with
no bound on its magnitude. It follows by multiplying
$D(y_i)\ge1-\lambda(y_i)+a_{g_i}\lambda(y_{i+1})$ by
$w_i$ and telescoping. We construct a random such history
whose last term has smaller expectation in absolute value
than the preceding positive boundary term. We then need
only upper bounds on the $L^{p'}$ norms of the weighted
address distributions seen on m trits, $1/p+1/p'=1$.

## 2. Gaps with a controlled sum

Put $B=\lceil m^{2/3}\rceil$. We use successive positive
integer gaps with mean parameter $1/r$ where r ranges over
a fixed compact subset of $(0,1)$. We need a choice of law
on an arbitrarily long finite list such that on every
consecutive block of $h\le m$ gaps the following hold.

* The total s differs from $h/r$ by $O(\sqrt B)$, and
  the same holds for each subinterval.
* The probability of any given word on this block is
  at most
  $$
                e^{O(m^{1/3})}\,r^h(1-r)^{s-h}.                  \tag{6}
  $$

In fact the bound on the sum will hold on **all** intervals,
including longer ones. Start with independent geometric gaps
of probabilities $r(1-r)^{g-1}$. Draw blocks of B, extending
the final block if necessary. Suppose the accumulated discrepancy
from the mean at the previous boundary is $z$, $|z|\le\sqrt B$.
Condition this next block on ending with accumulated discrepancy
in $[-\sqrt B,\sqrt B]$ and with all its own partial discrepancies
at most $C\sqrt B$ in absolute value. The first event has
probability bounded below uniformly by the central limit theorem,
since $|z|/\sqrt B\le1$ and the geometric laws have variance
bounded above and below and bounded third absolute moment.
The excluded partial-sum event has probability $O(C^{-2})$
by Kolmogorov's inequality. Choose C large and use large m.
Thus each new conditional density relative to the independent
block is bounded by a fixed constant, uniformly in the past.
The discrepancy statement follows by subtraction at two dates.
For (6) take all blocks meeting the specified interval, at
most $2+m/B$. Multiply the density bounds and integrate out
the unused positions. This proves (6) even when the interval
starts inside a conditioned block.

## 3. Counting compatible words at the two drifts

Write $\delta(r)=\gamma-1/r$, measured in bits per gap.
The first part of our history has $r>\alpha$ and the second
has $r=1/2$. For the first part $\delta(r)>0$ may tend to
zero. For the second, $\delta(1/2)=\gamma-2<0$.

Fix a string $g_1,\ldots,g_h$ of gaps in the order seen
from an endpoint, so its affine map is the composition
$T_{g_1}\circ\cdots\circ T_{g_h}$.
A word is legal at a prescribed residue modulo $3^h$ if the
translation part is that residue. We count even when the
predecessor beyond h gaps need not be a unit. Put
$$
   a^{(j)}=\prod_{i=1}^j a_{g_i},\qquad
   A=a^{(h)}=3^h/2^s,\qquad
   T_{g_1}\circ\cdots\circ T_{g_h}(x)
           =Ax+E,\quad E=\tfrac13\sum_{j=1}^h a^{(j)}.
$$
For fixed s and a prescribed endpoint residue, the values
$E/A$ are separated by at least one. Indeed choose a large
positive odd endpoint in the residue. Each legal word gives
an ordinary positive odd starting integer by reversing
the affine steps. At each step integrality follows by the
successive ternary congruences, and the resulting integer
is odd. Distinct words yield distinct starts since the
ordinary odd trajectory uniquely specifies the gaps.
Now the starts have the form $y/A-E/A$.
This is the spacing argument of
[SPECTRUM §2](../harmonic/SPECTRUM.md).

At positive drift $E/A\le h\,2^{O(\sqrt B)}$ by applying
the discrepancy bound to each suffix. Thus for fixed s
there are at most $e^{O(m^{1/3})}$ legal words among the
allowed ones. By (6), the probability of a legal word
at this fixed residue, summing over all words and totals,
is at most
$$
                  e^{O(m^{1/3})}2^{-hH_2(r)/r}.                  \tag{7}
$$
There are only $O(1+\sqrt B)$ totals. The constants are
uniform in r on the indicated compact set up to the boundary
$\alpha$. At $r=1/2$ the prefix discrepancy gives
$E\le h\,2^{O(\sqrt B)}$. The number at fixed s is
at most $e^{O(m^{1/3})}/A$, since $A\le2^{O(\sqrt B)}$.
Each word costs $e^{O(m^{1/3})}2^{-s}$ by (6). Therefore
here the bound on the summed probability is
$$
                        e^{O(m^{1/3})}3^{-h}.                     \tag{8}
$$

## 4. Testing the potential

Use $M=m$ and choose $K=\lceil 5m/\delta(r)\rceil$,
where $r>\alpha$ will either be fixed or be
$\alpha+1/m$ for large m. Use §2 at parameter r on
$[-K,0)$ and independently at parameter $1/2$ on
$[0,M)$. Draw $y_M$ independently with law $\mu$ and
apply the affine relations backwards to obtain all
$y_i$. All these points are units. The weights satisfy
$$
     w_{-h}=2^{-h\delta(r)+O(\sqrt B)}\quad(0\le h\le K),
 \qquad w_i=2^{-i(2-\gamma)+O(\sqrt B)}\quad(0\le i\le M).
$$
Consequently the expected boundary difference in (5)
is nonnegative for all large m. Indeed $\lambda$ is
nonnegative on a uniform grid of fewer than $3^m$ atoms,
so $\mathbb E\lambda(y_{-K})\le3^m\mathbb E\lambda(y_M)$.
The weight at $-K$ is at most $2^{-5m+O(\sqrt B)}$,
whereas $w_M\ge2^{-m(2-\gamma)-O(\sqrt B)}$.
Thus the expected left side of (5) is at least one.

For $i<0$ put $h=\min(-i,m)$. The density of $y_i$
relative to $\mu$ on the first m trits has supremum
at most
$$
                 e^{O(m^{1/3})}2^{h(\gamma-H_2(r)/r)} .          \tag{9}
$$
Indeed its initial h positive-drift gaps must be legal
at the specified residue reduced modulo $3^h$. Apply (7).
If $h<m$, those gaps determine the required next
$m-h$ trits of $y_0$ for the original m-trit condition,
by affine inversion. The independent negative-drift
part supplies the bound (8). Divide by the cylinder
mass, comparable to $3^{-m}$. For $i\ge0$ the analogous
bound has $h=0$. In that case use (8) on all remaining
gaps, and supply the last i trits by the independent
uniform $y_M$, at cost $O(3^{-i})$.

Since each unweighted density has integral one, its
$L^{p'}$ norm is bounded by its supremum to power $1/p$.
Combine (9) with the deterministic weight bounds.
Hölder in (5) gives
$$
   1\le \|D\|_p\,e^{O_p(m^{1/3})}
           \max_{0\le h\le m}
           2^{h((\gamma-H_2(r)/r)/p-\delta(r))}.
$$
Here $K+M$ is polynomial in m and is absorbed into the
error. Therefore
$$
        C_m(p)\ge e^{-O_p(m^{1/3})}
          \min\left(1,2^{m(p\delta(r)+H_2(r)/r-\gamma)}\right).
$$
At $r=\alpha+1/m$ this proves (2), including $p=p_0$
in (1). For $p>p_0$ take $r=1-2^{-p}>\alpha$.
Substitution gives
$p\delta(r)+H_2(r)/r-\gamma=\log_2 b(p)$ and proves (1).


## 5. The second moment

Write $W_j$ for the density of the j-gap law of
[TAIL §1](../harmonic/TAIL.md) relative to Haar on
all ternary integers. Draw m independent gaps with
probabilities $2^{-g}$ and apply them in succession
to an independent Haar input on all ternary integers,
in the composition order in §3. The resulting output
$y_0=T_{g_1}(y_1)$ has density $W_m$. The predecessor
$y_1$ is a unit for $m\ge2$. Its distribution agrees
with that of $y_0$ on the first $m-1$ trits because
only the first $m-1$ gaps in either list are needed.
Also $a_{g_1}$ is independent of $y_1$ with mean one.
Thus
$$
                 \mathbb E D(y_0)\ge1
                    +\mathbb E(a_{g_1}\lambda(y_1)-\lambda(y_0))
                                      =1 .
$$
Hölder bounds the right side by $\|D\|_p$ times the
$L^{p'}$ norm of $W_m$ up to an absolute factor.
Use TAIL (3), which gives $O(\sqrt m)$ at two and
$O_{p'}(1)$ below two.

For the matching upper bound at two take
$$
            \lambda=\sum_{j=0}^{m-2}
                       \left(1-\frac{j+1}m\right)A_j.
$$
Subadditivity gives $D\le m^{-1}\sum_{j=0}^{m-1}A_j$.
Use the root sums $F_i$ and $S_j=\sum_{i\le j} F_i$ of
TAIL §1. A gap word realizing $A_j$, read in chronological
binary order, splits at the first maximum of
$\beta t-q_t$, with $\beta=11/20$, into a strict
prefix and a root. If the root has grade i, the
strict prefix has length at least $j-i$ and slope
at most $(3^\beta/2)^{j-i}$. The root contributes to
$F_i$ at the same endpoint. Thus on units
$$
        A_j\le\sum_{i\le j}(3^\beta/2)^{j-i} F_i,\qquad
        \sum_{j=0}^{m-1}A_j\ll S_m\ll W_m
$$
by TAIL (4). The second moment bound on $W_m$ gives
$C_m(2)\ll1/m$, proving (3).
