# Dense radial singularities from one unbounded trajectory

**PROPOSED elementary written results.** One bounded sequence
from a trit sum and a weighted fixed-point trace has distinct
frequencies for the two kinds of failure. A single escape
forces a natural boundary, as do infinitely many positive
cycles. At the specified irrational frequencies the trit sum
alone recovers a discrete list of real heights of all escaping
odd starts.

We use only elementary parity arithmetic, the simple path
count included below and ordinary power series. There is
**no use of Tao's estimate or of a finite verification**.
The method compares a frequency sum of affine words with a
second expansion by visible singularities, as in the pole
argument of [Lichtman §2][L]. Here the singularities are
detected from *inside* the disk. No meromorphic continuation
across them is assumed and the missing upper bound on them
is open.

## 1. Finite coefficients

Use $T(2u)=u$, $T(2u+1)=3u+2$ and
$Sx=(3x+1)2^{-v_2(3x+1)}$ on positive odd integers. Put
$$
               \omega=2\pi/\log 2,\qquad \lambda=3^{i\omega}.
$$
For $k\ge1$ take all integer sequences $1\le s_1<\cdots<s_k\le10k$.
Set $s=s_k$, and form
$$
            N=\sum_{j=1}^k3^{j-1}2^{s-s_j}.
$$
For each sequence sum over positive odd $y\le2^{20k}$
with $2^s y\equiv N\pmod {3^k}$. Use two terms on the same
summation set:
$$
 \begin{aligned}
    A_k&=\sum v^2\frac{v y^{i\omega}}{2-v y^{i\omega}},
                               \qquad v=3^k/(2^s y),\\
    B_k&=\sum \frac{\mathbf1_{y>1}}{y^2}\,
                     \mathbf1_{N=(2^s-3^k)y}.
 \end{aligned}                                                     \tag{1}
$$
In $A_k$ only the bottom k trits of $N2^{-s}$, the elapsed
time s and the integer y are needed. $B_k$ imposes the
integer equality for a fixed point. Put
$$
             F(z)=\sum_{k\ge1}(A_k+B_k) z^k .
$$
Both sequences are bounded. For every $|\zeta|=1$ write
$$
           r(\zeta)=\lim_{t\uparrow1}(1-t)F(t\zeta).
$$
These radial limits exist everywhere. We prove the following.

* **Rational angles.** For a root of unity $\zeta$ of order q,
  $$
       r(\zeta)=\sum_{P:\ q\mid p_P}
                      \frac{1}{p_P}\sum_{y\in P}\frac1{y^2}.        \tag{2}
  $$
  P ranges over nonstandard odd cycle sets, $p_P=|P|$.
  Thus $r(1)$ detects the existence of any extra cycle.
* **Irrational angles.** Let E denote all odd starts escaping
  to infinity. There is a real height $H(x)\ge x$ at each,
  specified in §2, for which
  $$
      r(\lambda^{-h})=
              2^{-h}\sum_{x\in E} H(x)^{-h-2+i\omega h}
                        \qquad(h=1,2,\ldots).                     \tag{3}
  $$
  If E is nonempty then (3) is nonzero for **every sufficiently
  large h**. All other irrational angles give zero. These
  conclusions at irrational angles use $A_k$ alone.
* **Natural boundary.** An escaping start or infinitely many
  cycles forces dense nonzero radial limits. In either case
  the unit circle is a natural boundary for F. In particular,
  holomorphic continuation across even one open arc would
  exclude escape and prove finiteness of the positive cycles.
  No converse concerning continuation is claimed.

Hence all positive starts reach one if and only if $r(1)=0$
and the values in (3) vanish for infinitely many h. Equivalently
all starts converge if and only if $A_k+B_k\to0$. Another
equivalent criterion is
$$
                 \liminf_{K\to\infty}\frac1K
                         \sum_{k=1}^K |A_k+B_k|^2=0.              \tag{4}
$$
The lower limit in (4) is a limit. None of these statements
bounds it by zero. The rational trace in (1) already asks
for exact cycle equalities. The new analytic obstruction for
escape works without that term.

## 2. Reversal and an elementary height

For odd x put
$$
 H_k(x)=x\prod_{j=0}^{k-1}\left(1+\frac1{3 S^j x}\right).
$$
For a bounded trajectory this tends to infinity by repeated
laps of a positive cycle. An unbounded trajectory has no
repetitions and goes to infinity since its states are
positive integers. In this case $H_k(x)$ tends to a finite
limit $H(x)$.

Here is the elementary estimate justifying finiteness. For
each integer $l\ge0$ there are at most $4\cdot2^{.99l}$
vertices of a simple infinite shortcut trajectory in
$[2^l,2^{l+1})$. On this path $T^l$ is injective. At inputs
with at most $.6l$ odd departures the images are at most
$2\cdot3^{.6l}+(3/2)^l$ by the affine formula. The other
inputs in the entire octave number at most $3^l 2^{-.6l}$
by summing $2^{Q_l}$ over a binary period, with $Q_l$ the odd
count. The parity words on a period run through all binary
words since adding $2^j$ keeps the first j parities and
flips the next. Use $\log_2 3<1.59$ to finish the count.
Summing reciprocal sizes proves the product assertion.

Allow temporarily all $s,y$ with no upper cutoffs. At a grid
point of (1) reversing the k odd steps gives
$$
            x=(2^s y-N)/3^k,\qquad S^k x=y,\qquad
            H_k(x)=2^s y/3^k=1/v .                                \tag{5}
$$
Indeed with outer gap $s_1$, $(2^{s_1}y-1)/3$ is integral,
positive and odd by the first trit. Repeat with the other
gaps $s_j-s_{j-1}$ using the remaining congruence. Conversely
each odd positive x gives exactly one point. The identity for
$H_k$ follows by multiplying its actual step ratios. The
multiplier v therefore satisfies $0<v\le1$. In particular
the uncut sum in $A_k$ is absolutely bounded by
$\sum_{x\ \mathrm{odd}} x^{-2}$.

The cutoff error in $A_k$ is $O((9/1024)^k)$, since the
absolute summand is at most $v^2$ and
$$
  9^k\sum_{s>10k}\binom{s-1}{k-1}4^{-s}
   \le 9^k2^{-10k}\sum_{s\ge k}\binom{s-1}{k-1}2^{-s}
   =(9/1024)^k.
$$
Sum $1/y^2$ over all y here. The omitted $y>2^{20k}$
cost $O(3^k 2^{-20k})$ using
$\sum_s\binom{s-1}{k-1}4^{-s}=3^{-k}$.
By (5) the condition in $B_k$ says $x=y$. For these points
$2^s/3^k\le(4/3)^k$ by the product, so $s\le2k$. Also
$y=N/(2^s-3^k)\le N\le 2^s 3^k<2^{20k}$.
Thus $B_k$ is already exactly
$$
              \sum_{y>1\ \mathrm{odd}} y^{-2}
                                         \mathbf1_{S^k y=y}.
$$

## 3. The frequency expansion

By (5), $y^{i\omega}=\lambda^k H_k(x)^{i\omega}$. Expand
the denominator in (1) by its absolutely convergent geometric
series. The uncut result is
$$
         \sum_{h\ge1}2^{-h}\lambda^{hk}
           \sum_{x\ \mathrm{odd}} H_k(x)^{-h-2+i\omega h}.
$$
Use dominated convergence on the coefficients at all h with
majorant $2^{-h}/x^2$. With $M_h$ denoting the right side of
(3), this proves
$$
       A_k+B_k=
       \sum_{h\ge1}M_h\lambda^{hk}
       +\sum_P \frac{\sum_{y\in P}y^{-2}}{p_P}
                             \sum_{\xi^{p_P}=1}\xi^k
       +o(1).                                                       \tag{6}
$$
Both series are absolutely and uniformly convergent. Since
$\log_2 3$ is irrational, the frequencies $\lambda^h$ are
pairwise distinct and disjoint from all roots of unity.
Multiplication by $\zeta^k$ and averaging extracts the
coefficient of $\zeta^{-1}$, whether using the Cesàro mean
or the displayed radial limit. This proves (2)–(3).
The same calculation on the squared modulus gives
$\lim_K K^{-1}\sum_{k\le K}|A_k+B_k|^2=\sum_\zeta|r(\zeta)|^2$,
where only countably many terms can be nonzero.

For E nonempty let m be the least value among the $H(x)$
on E and j its multiplicity. These exist and j is finite
since $H(x)\ge x$. The sum over the remaining heights is
exponentially smaller after normalization:
$$
              2^h m^{h+2-i\omega h}M_h\longrightarrow j.         \tag{7}
$$
Indeed if there is a next value $m'>m$, bound the error by
$(m/m')^h m^2\sum_{x\ge1}x^{-2}$. This also explains the
powers used in (1). They prevent cancellation among the
unbounded starts at all large h. The tail
$\{\lambda^{-h}:h\ge h_0\}$ is dense by irrational rotation.
Likewise infinitely many cycles would have unbounded periods,
since for each fixed k only finitely many words could give
a fixed point by §2. The union of their roots of unity is
dense. A nonzero radial limit precludes a holomorphic
extension at that point. This proves all the asserted tests.

In fact (7) recovers m by taking
$\lim_h |2^h M_h|^{-1/h}$, then j by the displayed limit.
Subtract the j contributions of height m and repeat.
This recovers the full multiset of finite escaping heights
from irrational-angle radial values alone.

## 4. A marginal interpretation

For $q=h+2$ take independent gaps with probabilities
$(2^q-1)2^{-qg}$ for $g\ge1$. Let $Z_k=N2^{-s}\bmod 3^k$
with the same partial sums as in §1. Formula (3) also says
$$
 2^h M_h=\lim_{k\to\infty}\lambda^{-hk}
         \left(\frac{3^q}{2^q-1}\right)^k
   \mathbb E_q \sum_{y>0\ \mathrm{odd},\ y\equiv Z_k\ (3^k)}
                   y^{-q+i\omega h}.
$$
Indeed expand the probability, then apply (5) and dominated
convergence. At $q=2,h=0$ the same argument gives the
positive limit $\sum_{x\in E}H(x)^{-2}$, related to
[GREEN §7](../trits/GREEN.md). The whole frequency family
has the additional noncancellation property (7) and occurs
within one power series. We have no proof of regularity
on an arc from this trit description.

[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf
