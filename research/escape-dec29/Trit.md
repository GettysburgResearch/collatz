# What a single extra trit changes

**Explore · PROPOSED, source-qualified.** We study escape of the ordinary
positive shortcut Collatz map. We use just one analytic estimate from
[PR #246, Transfer §2, (4)][transfer], specified below. An optional
identification of constants uses [Sparse][sparse] from that same commit.
Neither the estimate nor the proposed results here exclude escape.
Every eventually periodic start, including any unknown cycle, drops out.

## 1. A counting law without averaging over depths

Use independent gaps with $\Pr(G_i=g)=2^{-g}$ for $g\ge1$, and let
$$
 A_i=G_1+\cdots+G_i,\quad Z_n=\sum_{i=1}^n 3^{i-1}2^{-A_i},\quad
 h_n(y)=3^n\Pr(Z_n\equiv y\pmod {3^n}),\quad p_n(y)=h_n(y)/y.
$$
Powers of two are inverted modulo the indicated power of three. Set
$h_0=1$. We evaluate at positive odd integers and put
$I_n=\{1,3,\ldots,2\cdot3^n-1\}$. Only the numerator is periodic.
For $t>0$ set
$$
 D_n(t)=\#\{y\in I_{n+1}:p_{n+1}(y)>t\}
       -\#\{y\in I_{n+1}:p_n(y)>t\}.
$$
Both counts use the same three lifts of each old trit class.

There are positive numbers $a_C$, one per escaping component $C$,
with $\sum_C a_C<\infty$, such that
$$
 \boxed{\displaystyle
  \int_0^\infty \left|D_n(t)-\#\{C:a_C>t\}\right|\,dt\longrightarrow0.} \tag{1}
$$
A component consists of all starts whose trajectories eventually meet,
allowing different clocks. Escape means the trajectory visits infinitely
many distinct states, hence tends to infinity. In particular:

* The integrated loss $\int(-D_n)_+$ tends to zero unconditionally
  under the stated analytic input. The number of entries above a
  threshold can decrease, but the range of such thresholds shrinks
  to zero in length. There is no assertion of pointwise convergence
  at every fixed threshold.
* On every compact interval of positive thresholds, the **integer**
  $D_n(t)$ eventually agrees with the indicated count outside a set
  of length $o(1)$ depending on $n$. There one can also count the
  old table only on $I_n$.
* For every Lipschitz $f$ on $[0,\infty)$ with $f(0)=0$, uniformly
  over Lipschitz constant at most one,
  $$
     \sum_{y\in I_{n+1}}[f(p_{n+1}(y))-f(p_n(y))]
                      \longrightarrow \sum_C f(a_C).             \tag{2}
  $$
  If $f(t)=o(t)$ at zero, this also holds for the difference of the
  sums on their respective first periods, for each such $f$.
  One can take $f(t)=\min(t^2,t)$ or $f(t)=(t-u)_+$ for $u>0$.
  The first choice has a strictly positive limit exactly in the
  presence of escape.

[Sparse (3)][sparse] gives a sum-norm approximation at error $o(n)$
for the original table. Differencing such errors would not give (1).
We first localize the signed changes in sum norm to error $o(1)$, then
telescope them after sorting by height. The one-sided sign of (1) is
a property of the counts, not a pointwise inequality for the labels.

## 2. Input and record expansion

Write $T(x)=x/2$ for even $x$ and $(3x+1)/2$ otherwise. Work on
positive odd $x$ with
$$
 Sx=(3x+1)/2^{g(x)},\quad g(x)=v_2(3x+1),\quad
 B_j(x)=\sum_{i<j}g(S^i x),\quad
 w_j(x)=\frac{3^j x}{2^{B_j(x)}S^j x}
       =\prod_{i<j}\frac{3S^i x}{3S^i x+1},\quad w(x)=\lim_j w_j(x).
$$
Here $w$ vanishes on every eventually periodic orbit. It is positive on
escape. For completeness, a simple shortcut path has power-saving
occupancy on each octave $[Y,2Y)$: use $r=\lfloor(\log_2Y)/2\rfloor$
shortcut bits. Starts with at least $0.6r$ odd departures cost
$O(Y^{1-c})$ by the parity permutation and binomial tails. The others
reach distinct states below $2Y(3^{0.6}/2)^r+(3/2)^r$ after $r$ steps,
also a power saving. Indeed the largest intercept comes from the
all-odd path. Summing reciprocal occupancies proves the claim on $w$.
The parity permutation follows by induction since adding $2^r$
preserves the first $r$ parities and changes the next state by an odd
number.

Take $\sigma=7/4$, let $m(x)\in\{0,1,\ldots,\infty\}$ be the maximal
length for which $B_i(x)<\sigma i$ at every positive prefix, and put
$$
 H_j(x)=3^j\Pr(Z_j\equiv x\pmod{3^j},\quad
                     A_i\ge\sigma i\ (1\le i\le j)),\quad
 J_j=H_j-H_{j-1},\quad H_{-1}=0.
$$
Thus $H_0=J_0=1$. Our analytic input is
$$
            \|J_j\|_\infty\ll_L (1+j)^{-L}\qquad(L>0).          \tag{3}
$$
This is [Transfer (4)][transfer] with the full real interval, summed
over the total number of divisions. The convolution there has total
mass one. We import that proposed bound with its dependence on
[Tao, Proposition 7.3][tao]. It gives uniform convergence to a bounded
function $H$ on $\mathbb Z_3$.

In fact $H$ is bounded below on the units. The integrals of $H_j$
against ternary Haar measure tend to a positive value. The independent
walk $A_i-\sigma i$ has positive drift, so its infimum is finite almost
surely, and a sufficiently large first gap can cover the minimum of
the independent remaining walk with positive probability. By continuity
$H\ge\delta>0$ on some residue class modulo $3^b$. For each unit $x$
choose $g\ge2$ with $(2^g x-1)/3$ in that class. This uses that $2$
generates the units modulo $3^{b+1}$, by order two modulo three and
$v_3(4^{3^k}-1)=1+k$ from the binomial expansion. We may take
$g\le 1+2\cdot3^b$. Specifying this first gap and using the barrier
anew gives $H(x)\ge3\cdot 2^{-g}\delta$.

The exact decomposition [Sparse (4)][sparse] is
$$
 p_n(y)=\sum_{d=0}^n\sum_{\substack{S^d x=y\\m(x)\ge d}}
                   \frac{w_d(x)}x H_{n-d}(x).                    \tag{4}
$$
To see it, cut the inverse gaps at the **first** minimum of
$A_i-\sigma i$, including $i=0$. An integral reverse gap
$z\mapsto(2^g z-1)/3$ from an odd positive target lands at a positive
odd integer and prescribes its exact forward valuation. The congruence
of $Z_n$ to the target gives these integrality conditions successively.
Reversing the first $d$ gaps gives exactly the strict prefixes in
$m(x)\ge d$, with weight $3^d 2^{-B_d(x)}/y=w_d(x)/x$.
The remaining independent gaps satisfy the weak barrier at $x$.
Without the cut the same argument gives
$p_n(y)=\sum_{S^nx=y}w_n(x)/x$.

For $j\ge0$ the following estimate, also used in Sparse, will be
convenient:
$$
  \sum_{2^j\le x<2^{j+1},\ m(x)\ge d}\frac1x
                  \ll 2^{-c\min(d,j)}.                          \tag{5}
$$
Indeed the first $s=\min(j,d)$ shortcut bits contain at least
$\lfloor s/\sigma\rfloor$ ones and $1/\sigma>1/2$. Apply the parity
permutation and a binomial tail, enlarging the constant at small $s$.
In particular $\sum_{m(x)=\infty}1/x<\infty$.

## 3. The full profile on each escaping trajectory

Fix a positive odd reference $z_C$ in each escaping component.
Every odd $x\in C$ has a unique offset $k(x)\in\mathbb Z$ such that
$S^j x=S^{j+k(x)}z_C$ for all sufficiently large $j$. Define
$$
 P_C(k)=\sum_{x\in C,\ k(x)=k} w(x)/x.
$$
Here and below the sums over launches use only positive odd integers.
For every fixed $C,k$,
$$
 \begin{split}
 \lim_{n\to\infty}p_n(S^{n+k}z_C)=P_C(k)
    &=\sum_{\substack{x\in C,\ m(x)=\infty\\k(x)\ge k}}
                 \frac{w(x)}x H_{k(x)-k}(x),                       \\
 P_C(+\infty)&=0,\qquad
 P_C(-\infty)=a_C=\sum_{x\in C,\ m(x)=\infty}\frac{w(x)}x H(x)>0 .
 \end{split}\tag{6}
$$
For the first equality multiply the uncut identity by
$w(S^{n+k}z_C)$, which tends to one. The source sets increase to the
specified offset class, so monotone convergence applies even before
finiteness is known.

For the second equality write $y=S^{n+k}z_C$. In (4) the terms
$d\le(\log_2 y)/2$ have sum $O(y^{-1/2})$. Indeed $H_j$ is uniformly
bounded and $h_d\le2^d$ by iterating the one-gap sum
$\sum_{g:\ 2^g y\equiv1\ (3)}3\cdot2^{-g}\le2$.
For larger $d$, $x\le y 2^{\sigma d}/3^d\le 2^{3d}$.
Each $x$ occurs at most once for this $y$ by nonperiodicity. Thus a
summable majorant is a constant times $1/x$ on
$m(x)\ge(\log_2 x)/3$, by (5). For fixed $x\in C$, the only possible
date eventually is $d=n+k-k(x)$, attained for all large $n$ if
$k(x)\ge k$. Taking the limit proves (6), and both end limits follow
by summability.

To check positivity, $B_j(z_C)-\sigma j\to-\infty$ by the product
formula for $w_j$. Every suffix therefore has a last maximizing date
of this quantity. The state there has $m(x)=\infty$, and after the
first odd return is a unit. The preceding lower bound on $H$ applies.
The numbers $a_C$ sum to a finite value by (5). They agree with
[Sparse (7) and §3][sparse] if one takes that paper's additional inputs,
in which case $a_C$ is $\frac12\log(4/3)$ times the natural mean of
$w(x)\mathbf1_C(x)$, with $w$ extended by removing initial powers of two.

## 4. A summable approximation to the signed change

Write $b_C(k)=P_C(k)-P_C(k+1)$ and put
$\Delta_n(y)=p_{n+1}(y)-p_n(y)$. From (6),
$$
 b_C(k)=\sum_{\substack{x\in C,\ m(x)=\infty\\k(x)\ge k}}
                     \frac{w(x)}x J_{k(x)-k}(x),\qquad
                     \sum_{C,k}|b_C(k)|<\infty.                   \tag{7}
$$
Then
$$
 \boxed{\displaystyle
 \sum_{y\in I_{n+1}}\left|\Delta_n(y)-
        \sum_{C,k:\ n+1+k\ge0} b_C(k)
              \mathbf1_{y=S^{n+1+k}z_C}\right|\longrightarrow0.}   \tag{8}
$$
In particular the positive and negative changes at the original
labels have separate sum limits $\sum (b_C(k))_+$ and
$\sum (-b_C(k))_+$. We do not assume the profiles are monotone.

Indeed (4) gives
$$
 \Delta_n(y)=\sum_{j=0}^{n+1}
       \sum_{\substack{S^d x=y,\ m(x)\ge d\\d=n+1-j}}
                  \frac{w_d(x)}x J_j(x).                         \tag{9}
$$
Every contributing $x$ is below $2^{O(n+1)}$. At fixed $j$ each $x$
contributes to only one $y$. For $j>(n+1)/2$ the total absolute cost
over such $j$ is $o(1)$ by (3) times the harmonic bound $O(n+1)$.
For $j\le(n+1)/2$, (5) bounds the cost of $x>K$ by
$$
 O\big(K^{-c}+(n+1)2^{-c(n+1)/2}\big)\sum_j\|J_j\|_\infty
$$
for some $c>0$. For a finite list $x\le K$ the tail in $j$ can be
discarded by (3). Keep fixed $x,j$ and let $n$ tend to infinity.
Terms with finite $m(x)$ vanish and eventually periodic $x$ have
$w_d(x)\to0$. On escape with $m(x)=\infty$ the label is eventually
$S^{n+1+k(x)-j}z_C$ and lies in $I_{n+1}$, since
$S^d x+1\le(3/2)^d(x+1)$. The weight converges to the term in (7)
with $k=k(x)-j$. The same finite truncations approximate (7) in sum
norm, proving (8).

## 5. Sorting

For a single label $y$ write its contribution to $D_n$ as
$\mathbf1_{(0,p_{n+1}(y))}-\mathbf1_{(0,p_n(y))}$.
Its $L^1(dt)$ norm is $|\Delta_n(y)|$. Keep finitely many pairs $C,k$
in (8). The associated labels are distinct and present for all large
$n$. By (6) their contributions converge in $L^1$ to
$$
 \mathbf1_{(0,P_C(k))}-\mathbf1_{(0,P_C(k+1))}.
$$
The other labels cost at most the omitted absolute sum in (7) plus
$o(1)$. The limit series thus converges absolutely in $L^1$. Summing
first over $k$ telescopes to $\mathbf1_{(0,a_C)}$ by (6).
This proves (1). Pair with the almost-everywhere derivative $f'$ to
get (2). For $y\in I_{n+1}\setminus I_n$, we have
$p_n(y)\le(2/3)^n/2$ and the sum of these weights is at most one,
by the two extra full periods. This proves both claims about using
the smaller old table.

The first missing estimate is, for example, a zero lower limit of
the change in the capped quadratic sum in (2). The limiting sign
proved here is the opposite one. Replacing a sorted comparison by
a bound on each fixed trit label would discard the moving terms (8).

## Bounded replay

Run `python -X utf8 -B research/escape-dec29/check_trit.py` from the
repository root. The script uses exact rational arithmetic at new
depths 1 through 6. It computes the unrestricted tables by summing
geometric tails and the barrier by removing first failures, then
checks (4) and (9) using an independent enumeration of strict forward
prefixes. It integrates the signed counting functions at all breakpoints
and checks the sorted distance and capped change. These finite checks
do not verify the imported estimate or any limit. At new depths 1 and
3 the capped changes have opposite signs.

[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[sparse]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/coordinator/SPARSE.md
[tao]: https://arxiv.org/abs/1909.03562
