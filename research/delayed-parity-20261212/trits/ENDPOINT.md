# The inverse-power tail of tilted trit densities

**PROPOSED written theorem.** We use [BARRIER](BARRIER.md)
including its pressure and entropy inputs. We assume
$$
 \frac12<p<1,\qquad 1<v<2,\qquad
 (1-p)^v+3^{v-1}p^v=1,\qquad
           \theta=3^{v-1}p^v>\alpha_0=\log_3 2 .                 \tag{1}
$$
Examples include $p=0.51,0.55,0.58$. The condition on
$\theta$ is substantive. It provides positive real growth
for a changed measure and separates the high phase codes
in [MASKS](MASKS.md) from the low ones.
At $p=1/2,\ v=2$, see [TAIL](../harmonic/TAIL.md), which
motivates the argument and uses different inputs.

## 1. Results

Use ternary Haar probability m and the densities $D_p,W_{p,k}$
of [TILTED](TILTED.md), writing D and $W_k$ here. Put
$$
    \alpha_g=3p(1-p)^{g-1},\qquad
    B_s=\sum_{g\ge1}\alpha_g^s/3
       =3^{s-1}p^s/(1-(1-p)^s),\qquad
    d=B'_v=\sum_g(\alpha_g^v/3)\log\alpha_g>0 .
$$
In fact $B_1=B_v=1$ and $B_s$ is strictly convex. Recall
$C_g f(y)=\alpha_g\mathbf1_{2^g y=1\bmod3}
 f((2^g y-1)/3)$. Take the constant
$$
        K=\int \left[D^v-\sum_{g\ge1}(C_g D)^v\right]dm
$$
with the difference taken before integration at almost
every address.

**Theorem.** We have $0<K<\infty$ and
$$
 \boxed{\displaystyle
        m\{D>x\}\asymp x^{-v}\quad(x\ge1),\qquad
                        \int W_k^v\,dm\sim K k.}                 \tag{2}
$$
If $\log(3p)/\log(1-p)$ is irrational there is the exact
equivalent
$$
                \lim_{x\to\infty}x^v m\{D>x\}=\frac K{v d}.       \tag{3}
$$
At every bias in (1), including arithmetic cases, the left
side of (3) averaged over $\log x\in[0,T]$ tends to the same
constant as $T\to\infty$. For all s slightly above v,
$$
           1\le B_s^{-k}\int W_k^s\,dm\uparrow L_s<\infty .      \tag{4}
$$
The upper bound in (2) for D holds uniformly on every trit
cylinder with its normalized Haar measure after dividing D
by its average, provided this average is positive. As with
[TAIL](../harmonic/TAIL.md), these results give no upper
bound at an individual moving integer.

## 2. The root decomposition

Use chronological gaps, each a one followed by zeros. For
a j-gap word w write $\alpha_w=\prod_{g\in w}\alpha_g$,
$B_w$ for its legal cylinder and $I_w$ for its inverse affine
map. Thus $m(B_w)=3^{-j}$ and $I_w$ takes normalized Haar
there to Haar. We distinguish weights $\alpha_w$ from
actual real slopes $a_w=3^j/2^{|w|}$. The tilted gap law
$\alpha_g^v/3=\theta(1-\theta)^{g-1}$ has positive mean
log weight d and positive mean log slope.

Choose $p<\beta<\alpha_0$ sufficiently close to $\alpha_0$
as specified below. A root has at least $\beta t$ ones in
every chronological prefix of t bits. For a full gap this
test is strongest at its end. Set
$$
 R_j=\sum_{w\ {\rm root},\ j\ {\rm gaps}}
                     \alpha_w\mathbf1_{B_w},\qquad
 S_k=\sum_{j=0}^k R_j,\qquad R_0=1 .
$$
Here $R_j$ denotes the root sum, distinct from the raw row
of TAIL. With $\mathcal F_j$ the first j trits, we have
$$
 \mathbb E(R_{j+h}\mid\mathcal F_j)\ll e^{-c h} W_j
                                                \quad(h\ge1).    \tag{5}
$$
Indeed split the first h chronological gaps, themselves
a root, and allow any remaining j gaps. Integration over
their cylinders gives $W_j\int R_h$. The latter integral
is the probability for h Bernoulli-p gaps to be a root.
Already the clock must be at most $h/\beta$, exponentially
unlikely by a binomial bound.

Let $G_i$ be the restricted densities of BARRIER with $G_0=1$.
Every k-gap word has a decomposition into an inner word
satisfying the restriction of $G_{k-j}$ and an outer root
of j gaps. In outer-first order maximize $i-\beta T_i$ on
$0\le i\le k$, using the cumulative bit lengths $T_i$.
At a maximum j the differences with earlier values give
the root condition for the reversed first j gaps. The
differences with later values give the restriction on what
remains. In outer-first order the ones come last within
gaps. Ties can be counted more than once, giving
$$
  W_k\le\sum_{j=0}^k R_j H_{j,k},\qquad
  R_j H_{j,k}=\sum_{w\ {\rm root},\ j\ {\rm gaps}}
      \alpha_w\mathbf1_{B_w}\,G_{k-j}(I_w y).
$$
Set $H_{j,k}=0$ if $R_j=0$. On each j-trit cylinder the
normalized coefficients are fixed convex weights whenever
positive. By BARRIER, for some $v<u<2$,
$$
              \mathbb E(H_{j,k}^u\mid\mathcal F_j)\ll1 .         \tag{6}
$$
We need this conditional moment in place of a uniform
pointwise bound on the restricted contribution.

## 3. Summable tails for individual grades

Number the chronological gaps $g_i$ and write
$t_i=\sum_{a=1}^i g_a$, $t_0=0$.
The normalized real intercept is
$$
                   V_w=\sum_{i=1}^j 2^{t_{i-1}}3^{-i} .
$$
At fixed j and $t_j$ the weights form one class and the
$V_w$ of words legal at any y are spaced at least one.
Indeed invert any integer representative to obtain distinct
integer preimages $y/a_w-V_w$. The affine inverses force
the indicated parities, so distinct words cannot give the
same integer. The different weights at fixed j have geometric
ratio $1-p$.

Under the tilted law, for w the first j chronological gaps,
$$
 \sup_{b\in\mathbb R}\sum_{j\ge0}
       \mathbb E_\theta[(1+V_w)^2
           \mathbf1_{w\ {\rm root},\ b\le\log\alpha_w<b+1}]
                                                         <\infty. \tag{7}
$$
First, the expected occupation of any unit interval by
$\log\alpha_w$ is bounded uniformly in its location. From
any point in an interval there is a fixed positive chance
to make a prescribed long run of maximal increments
$\log(3p)>0$ and then stay above that interval forever,
using the strong law for the future walk with positive
drift. Thus the number of visits is bounded in tail by
a geometric law in fixed-size batches, by restarting at
successive visits separated by at least that run length.

By weighted Cauchy–Schwarz,
$(1+V_w)^2\ll\sum_{i=0}^j (1+i)^2(2^{t_i}/3^i)^2$.
In the i-th summand keep only the root test $t_i\le i/\beta$
and apply the occupation bound after these i gaps. For
$\alpha_0<\gamma<\theta$ the probability of
$t_i>i/\gamma$ is exponentially small. Below this threshold
the ratio $2^{t_i}/3^i$ is exponentially small, and up to
$i/\beta$ its possible exponential growth rate tends to zero
as $\beta\uparrow\alpha_0$. This proves (7) by first fixing
$\gamma$, then choosing $\beta$ close enough. The same
expectation of $(1+V_w)^2$ on roots is uniformly bounded
at each j under any geometric bias at least $\theta$,
by the same computation and stochastic domination of clocks.

We obtain
$$
                 \sum_{j\ge0}m\{R_j>x\}\ll x^{-v}.               \tag{8}
$$
Group words by $2^l\le1+V_w<2^{l+1}$. At fixed j contributions
in this group from $\alpha_w<b_l$ sum pointwise to at most
$C 2^l b_l$ by spacing and the geometric ratio.
Take $c_l>0$ proportional to $(1+l)^{-2}$, summing to one,
and $b_l=c_l x/(2C2^l)$. For a crossing, some group must
supply more than $c_l x/2$ from the remaining words.
Markov's inequality bounds the sum on the left of (8) by
$$
 \sum_l\frac{2}{c_l x}
       \sum_{w\ {\rm root},\,1+V_w\ge2^l,\ \alpha_w\ge b_l}
                 \Pr_\theta(w)\,\alpha_w^{1-v}.
$$
By unit intervals above $\log b_l$ and (7), the inner sum
is at most $C' b_l^{1-v}2^{-2l}$. Since $v-1<2$ this gives
(8).

For $v<s\le u$ we also have $\|R_j\|_s^s\ll_s B_s^j$.
On one V-group, at fixed y, the sum of weights raised to s
is bounded by $O_s(2^{l(s-1)})$ times the sum of the s-th
powers of individual weights. To see this, if the total is A
discard the weights below $A/(2C2^l)$ as in the preceding
spacing bound. The remaining weights still carry at least
$A/2$. On integration the individual s-th powers give
$B_s^j$ times the probability of the root group under bias
$1-(1-p)^s\ge\theta$. This probability is $O(2^{-2l})$
by the remark after (7). Sum the group norms by Minkowski.
With (6) and $B_s>1$ we obtain $\int W_k^s\ll_s B_s^k$.
Keeping the s-th powers separately in $W_{k+1}=\sum C_g W_k$
gives monotonicity in (4).
## 4. Summing the grades at the endpoint

Let $M_k=\sup_{x>0} x^v m\{S_k>x\}$. This is finite for
each fixed k, since each root sum is bounded by $W_j$.
We first show
$$
                  m\{W_k>x\}\ll M_k x^{-v}.                      \tag{9}
$$
Group the terms $R_j H_{j,k}$ by $2^l\le S_j<2^{l+1}$.
In a group the sum of the $R_j$ is at most $2^{l+1}$
pointwise. Thus by weighted Hölder and (6) the integral
of the u-th power of the group is at most
$$
  2^{(l+1)(u-1)}\sum_{j=0}^k
       \int_{\{2^l\le S_j<2^{l+1}\}} R_j H_{j,k}^u\,dm
           \ll 2^{lu}m\{S_k\ge 2^l\}\ll M_k 2^{l(u-v)} .
$$
Groups with $2^l>x$ are supported on $S_k>x$. For the
rest, sum the u-norms geometrically and apply Markov,
proving (9).

For $x>1$ stop at the first $j\le k$ with $S_j>x$, denoting
this time by $\sigma$ and using infinity if absent.
At a finite crossing (5) gives
$$
 \begin{aligned}
 \int_{\sigma\le k}\sum_{j>\sigma+N}^{k} R_j\,dm
      &\ll e^{-cN}\int_{\sigma\le k} W_\sigma\,dm
       = e^{-cN}O\left(\int_{\sigma\le k}W_k\,dm\right)\\
      &\ll e^{-cN} M_k^{1/v}m\{\sigma\le k\}^{1-1/v}
       \le C e^{-cN}M_k x^{1-v}.
 \end{aligned}
$$
Use the martingale identity for $W_j$ and integrate (9).
If all $R_j\le x/(2N+2)$, the sum through $\sigma+N$ is at
most $3x/2$. Hence
$$
     m\{S_k>2x\}\le C_N x^{-v}+2C e^{-cN} M_k x^{-v}
$$
by (8). Fix N large enough to absorb the second term in
the supremum defining $M_k$, using the trivial estimate
for $2x\le2$. This bounds $M_k$ uniformly. By (9) and
almost everywhere convergence the upper estimate in (2)
holds for D. On a trit cylinder of depth j with positive
average, D normalized by $W_j$ is a convex combination
of copies $D(I_w y)$ under normalized Haar there, by the
j-gap identity for D. Since $v>1$, integrating the global
tail on arbitrary sets gives the same weak bound for any
such combination. This proves the stated relative estimate.

For the lower bound, stop in outer-first order when the
weight product first exceeds $2x$. Under the tilted law this
happens almost surely and the product is at most $6px$.
For any finite horizon retain the contributions of these
stopped paths through that horizon in the positive recursion
for D. By superadditivity of $(a-x)_+$ on nonnegative inputs
and Jensen on each cylinder,
$$
       \int (D-x)_+\,dm\ge
         \sum_{\rm stopped} m(B_w)(\alpha_w-x)\gg x^{1-v}
$$
after sending the horizon to infinity, since
$m(B_w)\alpha_w^v$ is tilted probability. Subtract the
upper bound for $\int(D-Cx)_+$ with fixed C large to get
$m\{D>x\}\gg x^{-v}$.

## 5. Constants and precision

Write $J_k=\int W_k^v$. Since $W_k\le3^k$, (9) gives
$J_k\ll 1+k$. By [TILTED §3](TILTED.md) and Fatou,
$$
               0<K\le\liminf_k (J_{k+1}-J_k)<\infty .
$$
For Fatou one may keep any finite number of branches before
passing to the limit, then increase that number. We derive the
tail constant as in [TAIL §8](../harmonic/TAIL.md).
Set $F(t)=e^{vt}m\{D>e^t\}$ and
$$
 G(t)=e^{vt}\int\left[\mathbf1_{D>e^t}
                         -\sum_g\mathbf1_{C_gD>e^t}\right]dm .
$$
Then $F$ is bounded, decays exponentially at $-\infty$ and
$$
       F(t)=\sum_g (\alpha_g^v/3)F(t-\log\alpha_g)+G(t),
       \qquad \int_{\mathbb R}G=K/v,\qquad G\in L^1(\mathbb R).
$$
For absolute integrability, at a fixed point write $A_g=C_gD$
and separate a largest term M. The negative part inside
the integral, with the exponential factor, integrates in
t to at most $\sum_{g\ne g_{\max}} A_g^v/v$.
By convexity,
$D^v-\sum A_g^v\ge(v-1)\sum_{g\ne g_{\max}} A_g^v$,
using $M^{v-1}A_g\ge A_g^v$. This proves absolute
integrability and justifies the stated integral.

For $h>0$ average F and G on $[t,t+h]$ to give $F_h,G_h$.
The latter tends to zero at infinity. Every locally uniform
subsequential limit f of translates of the bounded Lipschitz
$F_h$ to $+\infty$ satisfies the homogeneous equation.
It has period $b=-\log(1-p)$. Indeed iterate n times and
compare at t and $t+b$. The sum norm of the first difference
of the n-fold geometric sum law tends to zero. This follows
for example by exposing which gaps are 1 or 2 and revealing
all the other gaps. The remaining count of twos is binomial
with a number of trials tending to infinity in probability,
and the binomial first difference tends to zero in sum norm.
The homogeneous equation then also gives period $\log(3p)$.

Integrating the smoothed recurrence from $-\infty$ to each
translating point and passing to the limit gives
$$
       \frac K v=\sum_g (\alpha_g^v/3)
                                \int_{-\log\alpha_g}^0 f(s)\,ds .
$$
Domination uses $\sum_g\alpha_g^v|\log\alpha_g|<\infty$.
If the ratio of the two periods is irrational f is constant
and equals $K/(v d)$. In the rational case let a be their
greatest common real divisor, so both are integer multiples
of a and f has period a. Each integral then equals
$\log\alpha_g$ times the mean of f on a period. This gives
that same mean. By compactness of translates, in the first
case $F_h(t)\to K/(v d)$. In the second case averages of
$F_h$ over intervals of length a tend to the same constant.
Replacing $F_h$ by F in those averages costs $O(h/a)$ by
boundedness, so send h to zero.
In the irrational case monotonicity of the original tail
gives (3) by sending h to zero as in TAIL. Both cases give
$$
       \int_{D\le e^T} D^v\,dm \sim (K/d) T
$$
by integration and boundedness of F.

Finally fix $\varepsilon>0$ and put $T=(d+\varepsilon)k$.
By (4) the part of $J_k$ above $e^T$ is exponentially small,
using s sufficiently close to v that
$\log B_s<(d+\varepsilon)(s-v)$. On a cylinder where
$W_k\le e^T$, Jensen applied to the convex function equal
to $x^v$ up to $e^T$ and continued by its tangent line
there bounds this part of $J_k$ in sum by
$$
      \int_{D\le e^T} D^v\,dm+
                 v e^{(v-1)T}\int_{D>e^T}D\,dm
                      \le (K/d+o(1))T+O(1).
$$
Thus $\limsup J_k/k\le K$ by decreasing $\varepsilon$.
The opposite inequality follows from the lower limit of
the differences. This proves (2).
