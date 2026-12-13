# One trace for the periods and escapes of the ordinary map

**PROPOSED written theorems.** Write $T(2x)=x$, $T(2x+1)=3x+2$
and $Sx=(3x+1)/2^{v_2(3x+1)}$ for the next odd state of an odd
positive integer. Define
$$
 a_y=\log(1+1/(3y)),\quad a=a_1=\log(4/3),\quad \nu=a/2,
 \qquad t_k(x)=\sum_{i=0}^{k-1}a_{S^i x}.
$$
The real variable $t_k$ records negative log correction. All
logarithms are natural. For each periodic component C let $P_C$
be its set of odd cycle states, $p_C=|P_C|$, $n_C$ its least
shortcut period, and
$$
      \sigma_C=\sum_{y\in P_C}a_y=n_C\log 2-p_C\log 3>0.
$$
Write $d_C$ for the logarithmic density of all positive starts
eventually reaching the cycle and $d_\infty=1-\sum_C d_C$ for
the density escaping. The component hypotheses here, including
positive density for every nonempty component, are the proposed
consequences of Tao's Proposition 7.3 in
[CURRENT §§2–4](../harmonic/CURRENT.md). See also
[TAO](../harmonic/TAO.md).

## 1. A single finite sum

Use the nonnegative kernel
$$
       b=1/1000,\qquad
       g(t)=\frac{\sin^2(bt)}{\pi b t^2},\quad g(0)=b/\pi.
$$
For **any** real $u_k\to+\infty$, $u_k=o(k)$, for example
$u_k=\sqrt k$, the following limit exists:
$$
 \boxed{\displaystyle
 \lim_{k\to\infty}
    a\!\sum_{\substack{1\le x\le2^{20k}\\x\text{ odd}}}
     \frac{g(u_k-t_k(x))}{x\, S^k x}
    =\nu\sum_C d_C\frac{a}{\sigma_C}\sum_{y\in P_C}\frac1y .
 }                                                               \tag{1}
$$
The standard cycle has multiplier one on the right. Every
other multiplier is at most
$\rho=a/(3\log(10/9))<1$, because $y\log(1+1/(3y))$ is
strictly increasing. A single failure therefore forces a
deficit relative to $\nu$ of at least
$\nu(1-\rho)(1-d_{\{1,2\}})>0$. Replacing $a/S^k x$
in the sum by $a_{S^k x}$ gives exactly $\nu(1-d_\infty)$
in the limit. This is a separate test for escape.

The proof has two expressions for the same measure, one
using all ternary addresses and the other organized by
ordinary periods. The aim is to use one description to bound
the poles and the other to detect their magnitudes as in
[Lichtman's §2][L]. The missing step for (1) is a matching
lower bound from the finite sums. [LATTICES](LATTICES.md)
adds a sharp annulus test and identifies the nonreal poles.
There is no assumption that even the first $k$ odd steps
of a uniformly chosen growing integer are independent.

## 2. The finite measure seen in two ways

Use weights $0\le b_y\le C a_y$ on positive odd y, fixed
throughout. Define a measure on $[0,\infty)$ by
$$
             M_k=\sum_{x\ {\rm odd}>0}
                \frac{b_{S^kx}}x\,\delta_{t_k(x)}.
$$
Take independent gaps with $\Pr(G_i=j)=2^{-j}$ for $j\ge1$,
put $s_i=G_1+\cdots+G_i$ and $R_k=\sum_{i=1}^k3^{i-1}2^{-s_i}$.
Use $Z_k=R_k\bmod3^k$, inverting two. The real and ternary
evaluations use the same gaps. Then
$$
    M_k=3^k\,\mathbb E
       \sum_{\substack{y>0\ {\rm odd}\\y\equiv Z_k\ (3^k)}}
          \frac{b_y}{y-R_k}\,\delta_{-\log(1-R_k/y)}.             \tag{2}
$$
Indeed $x=(y-R_k)2^{s_k}/3^k$ is positive odd by the
successive legal inverse steps of [TRACE §2](../trace/README.md).
The inverse history gives a unique contribution for each x,
with reversed gaps. The factor $2^{-s_k}$ from the gap law
then gives exactly $1/x$ after multiplying by $3^k/(y-R_k)$.
In particular all denominators in (2) are strictly positive.

For $S^k x=y$, one has $t_k(x)\le ka$, hence
$$
                 1/x\le 4^k 2^{-s_k}/y .
$$
The mass for $s_k>10k$ in the x sum is therefore
$O(4^k 3^k (3/2)^{-10k})$, using
$\sum_y b_y/y<\infty$ and $\mathbb E(3/2)^{G_i}=3$.
For $s_k\le10k$ and $x>2^{20k}$ one has $y>2^{10k}$,
so the discarded mass is $O(4^k2^{-10k})$.
Thus the source cutoff in (1) gives exponentially small
absolute error against every bounded test.

## 3. A summable estimate over all target addresses

Write $\lambda_{k,y}$ for the part of
$\sum_{x\ {\rm odd}}x^{-1}\delta_{t_k(x)}$ arriving for
the **first time** at $y$ after k odd steps. Put
$L_{k,y}=\lambda_{k,y}(\mathbb R)$.
By [FIRST (1)–(2)](../trace/FIRST.md), $\lambda_{k,y}$
tends in interval norm, at each fixed y, to the atomless
measure $\lambda_y=(-\log)_* C_y$ there. It has total mass
$\nu d_y$, where $d_y$ is the logarithmic density of starts
visiting y. If y is periodic, $d_y=d_C$.

Define $B_y=a_y$ at nonperiodic y and
$B_y=a_y(1+1/\sigma_C)$ for $y\in P_C$. We claim
$$
      \sum_{y\ {\rm odd}} B_y
          \left(\frac1y+\sum_{k\ge0}|L_{k+1,y}-L_{k,y}|\right)
                       <\infty.                                  \tag{3}
$$
A per-target bound would be insufficient because repeated
laps can bring order $1/\sigma_C$ terms into a short interval.

First, in $[2^l,2^{l+1})$ the number of **all** periodic
states together is at most $4\cdot 2^{.99l}$. Indeed $T^l$
is injective on their union. For inputs with at most
$3l/5$ odd steps the images are at most
$2\cdot3^{3l/5}+(3/2)^l$ by the affine formula. The rest
of the octave has at most $3^l2^{-3l/5}$ inputs by summing
$2^{Q_l}$ over a full binary period, where $Q_l$ counts
odd departures. Use $\log_2 3<1.59$. This is the argument
of [CURRENT §4](../harmonic/CURRENT.md) applied to a
disjoint union. On the distinct segment of any one orbit
up to its first repetition, or on an infinite simple orbit,
the same bound holds with an additional l, by omitting
the last l states before a repetition. Consequently
$$
       \sum_C\sigma_C<1000,\qquad
       \sum_{y\text{ distinct odd along one path}}a_y<1000.     \tag{4}
$$
For instance both are bounded by
$(4/(1-2^{-.01})+2)/3$. In particular the measures
$\lambda_{k,y}$ and $\lambda_y$ all have support in
$[0,1000]$. The corresponding sum of $B_y$ along one path
is at most 1001, since a path enters at most one cycle.

The terms $\sum_y B_y/y$ are summable by the same count
on periodic states, as $a_y/\sigma_C\le1$. For the
differences, [FIRST (3)](../trace/FIRST.md) without marks
gives
$$
 L_{k+1,y}-L_{k,y}
      =\sum_{\substack{x\to y\\ k_y(x)=k}}
        \left(\frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}
                         -\frac{1}{2x}\right)
        -\frac{\mathbf1_{y\in P_C,\ k=p_C-1}}{y}.                \tag{5}
$$
The last term is absent for nonperiodic y. Here $x\to y$
allows all positive integers x, $k_y(x)$ is the odd
count through first arrival, and the sums are in source
order. The one-visit convention is important for (5).

For a finite set of pairs $(k,y)$ choose arbitrary
multipliers $|u(k,y)|\le1$, zero outside that set, and put
$$
       F(x)=\sum_{y:\, x\to y} B_y u(k_y(x),y),
$$
where only odd y occur. This is bounded by 1001. In an
octave $[2^l,2^{l+1})$ put $r=\lfloor l/1000\rfloor$.
The number of starts already on a cycle by date r is
$O(2^{.993 l})$. Indeed $T^r x\le 2^{l+1+r}$, each endpoint
has at most $2^r$ preimages and the periodic count applies.
Off this exception the first r dates see only nonperiodic
states, each at least $2^{l-r}$. Discard those visits at
cost $O(r2^{r-l})$ per x. The remaining test is a bounded
function of $(Q_r(x),T^r x)$, since an earlier state
cannot occur again. Use this latter function, with the
odd count shifted by $Q_r$, on the exceptional inputs too.

Writing $b(x)$ for the parentheses in (5), it follows that
uniformly over subintervals I of the octave and every A,
$$
                   \left|\sum_{x\in I} b(x)F(x)\right|
                             \ll_A(1+l)^{-A}.
$$
Indeed $b(x)=(3\mathbf1_{x\equiv2\ (3)}-1)/(2x)+O(x^{-2})$.
Apply [TAO (1)](../harmonic/TAO.md) on pieces of length
$2^{4r}$, with one remainder and partial summation in $1/x$.
The exceptional set costs exponentially little on this scale.
The constant is independent of the selected pairs and their
multipliers. Summing the octaves, using (5) and taking the
supremum over all finite families of signs proves (3).

## 4. A periodically repeated measure at large correction

Let $D_t$ mean translation by t. For periodic y in C split
off complete laps, giving its contribution to $M_k$ as
$$
                 b_y\sum_{0\le j\le k/p_C}
                     D_{j\sigma_C}\lambda_{k-jp_C,y}.            \tag{6}
$$
Nonperiodic y only have $b_y\lambda_{k,y}$.
The **limit at fixed correction** is the measure M made by
replacing each $\lambda_{l,y}$ in (6) by $\lambda_y$ and
allowing all $j\ge0$, and using $b_y\lambda_y$ at
nonperiodic y. The **limit at growing correction** is the
measure on the line
$$
             \Lambda=\sum_C\sum_{y\in P_C} b_y
                        \sum_{j\in\mathbb Z}
                                 D_{j\sigma_C}\lambda_y.         \tag{7}
$$
All three families have a common bound for the mass of
every unit interval. In fact on a fixed length interval
at most $O(1+1/\sigma_C)$ translations per periodic y can
contribute by (4). Apply (3), using $L_{0,y}=1/y$.
The same reasoning bounds the tails $y>Y$ uniformly by
a quantity tending to zero with Y.

Thus $M_k\to M$ on intervals in every compact subset
of the line, uniformly in the intervals by the fixed-y
convergence in FIRST. Moreover $M=\Lambda$ on $(1000,\infty)$.
For $u_k\to\infty$, $u_k=o(k)$, and every fixed R,
$$
  \sup_{I\subseteq[u_k-R,u_k+R]\ {\rm interval}}
                       |M_k(I)-\Lambda(I)|\to0 .                 \tag{8}
$$
Indeed after a fixed y truncation, all contributing j
in (7) are nonnegative and $k-jp_C\to\infty$, since the
periods are then fixed. At each such y there are boundedly
many indices, and FIRST applies even to moving intervals.
Remove the truncation by the uniform tail bound.

## 5. Finishing the kernel estimate

The unit-interval bound and (8) imply
$$
               (g*M_k)(u_k)=(g*\Lambda)(u_k)+o(1).
$$
First truncate the convolution outside a fixed distance R,
at cost $O(1/R)$ since $g(t)\ll(1+t^2)^{-1}$. Then use (8)
with partial summation on the remaining compact window.
With angular frequencies, $\widehat g(\xi)=(1-|\xi|/(2b))_+$.
By (4) every nonzero harmonic of every periodic summand
in (7) lies outside this support. Its convolution with
g is therefore constant, equal to the total mass in one
period divided by the period. This follows by taking
Fourier coefficients on the circle, using integrability
of g and the uniform convergence of its periodization.
The tails of (7) are uniformly negligible after convolution.
Hence
$$
          (g*\Lambda)(u)=\nu\sum_C d_C
                                    \frac{\sum_{y\in P_C}b_y}{\sigma_C}.
$$
Apply this with $b_y=a/y$ and with $b_y=a_y$ and use the
cutoff of §2. This proves both assertions of §1.

[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf
