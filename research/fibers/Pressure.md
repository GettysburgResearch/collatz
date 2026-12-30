# All moment orders at each fixed number of odd steps

**Explore · PROPOSED.** Use the shortcut $n\mapsto n/2$ on evens,
$n\mapsto(an+1)/2$ on odds, with a fixed odd integer $a\ge3$.
Logs are natural. We continue [Composite](../adversarial/Composite.md)
and [Multiplicity](../adversarial/Multiplicity.md) at their
[PR 266 revision][base]. We use Composite (6)–(8), including its
proposed composite-radix argument. The counting question comes from
[Silva, *Growth constants for Collatz iteration*, v1, §§4,8][si].

Group the $k$-bit inputs $r$ by the entire affine map of the
remaining input $w$ after $k$ shortcuts from $2^k w+r$. At fixed
number $h$ of odd departures, the grade, that map is
$w\mapsto a^h w+z$. Write $m=m_{k,h}(z)$ for the number of such
inputs giving each map. The sum below is over occupied maps only.
In particular order zero counts the maps.

## 1. Answer

Let $L=\log a$, $H(x)=-x\log x-(1-x)\log(1-x)$, and
$s(x)=\min(H(x),xL)$ with the continuous endpoint conventions.
For every sequence $h/k\to x\in[0,1]$ and real $q\ge0$, define

$$
 P_x(q)=\lim_{k\to\infty}k^{-1}\log\sum_z m_{k,h}(z)^q .
$$

All limits exist. For $0\le q\le1$ we have
$P_x(q)=qH(x)+(1-q)s(x)$ by [Multiplicity §1](../adversarial/Multiplicity.md).
For $q>1$ take the unique interior root $u$ and the second threshold
$v$ given by

$$
 (1-u)^q+a^{q-1}u^q=1,\qquad v=1-(1-u)^q .
$$

Then $0<u<v<1$, and

$$
 \boxed{
 P_x(q)=
 \begin{cases}
  qH(x)-(q-1)xL & x\le u,\\
  -x\log v-(1-x)\log(1-v)&u\le x\le v,\\
  H(x)&x\ge v .
 \end{cases}}                                                     \tag{1}
$$

For fixed $q$ the middle part is the common tangent of the other
two functions of $x$. The all-grade pressure at 3, maximum and
tail were previously obtained for ordinary endpoint counts with
or without the grade in [the December 20 multiplicity note][dec20].
See also the all-multiplier formulation in PR 266. Here the
grade can be arbitrarily far from any saddle grade in those sums.
At 3 the analogous fixed-grade maximum for histories starting odd
already appears in [Sharp excess][dec16], in the variables
$(n,k_{\rm excess})=(h,k-h)$. The new calculation gives the finite
orders and their interpolation at a prescribed grade.

The largest fiber grows at rate
$$
 U(x):=\lim_k k^{-1}\log\max_z m_{k,h}(z)=
 \begin{cases}
 H(x)-xL & x\le 1/a,\\
 (1-x)\log(a/(a-1)) & x\ge 1/a .
 \end{cases}                                                     \tag{2}
$$

For every $0<t<U(x)$ we also have
$$
 \lim_k k^{-1}\log\#\{z:m_{k,h}(z)\ge e^{tk}\}
       =\inf_{q\ge0}(P_x(q)-qt).                                \tag{3}
$$
The exact threshold $t=U(x)$ is excluded.

## 2. Two parameter choices and a common tangent

The endpoints $x=0,1$ have subexponential total word count and are
immediate. For $x$ interior, write
$K(x,p)=-x\log p-(1-x)\log(1-p)$.
By Composite (6)–(7), for each $p\in(0,1)$ the limsup in (1)
is bounded by
$$
 q K(x,p)+x\max\{-(q-1)L,\ q\log p-\log(1-(1-p)^q)\}.
$$
Indeed any one word, read backwards, fixes a cylinder of probability
$p^h(1-p)^{k-h}$ inside its address class modulo $a^h$.
The maximum switches exactly at $p=u$ by strict convexity of
$(1-p)^q+a^{q-1}p^q$, its negative derivative at zero and value
above one at 1. On the left use $p=x$ if $x\le u$, giving the
first bound in (1). On the right the estimate becomes
$K(x,1-(1-p)^q)$, so use $p=1-(1-x)^{1/q}$ for $x\ge v$.
In between choose $p=u$. Since $q>1$, $v>u$.

At the left, Jensen on $a^h$ classes gives the matching lower bound
$\binom{k}{h}^q a^{(1-q)h}$. At the right,
$\sum m^q\ge\sum m=\binom{k}{h}$ gives the matching lower bound.
Comparing these inequalities at the two thresholds gives
$H(u)\ge uL$ and $H(v)\le vL$.

For $x$ strictly between them, split each length into two portions
in proportions $(v-x)/(v-u)$ and $(x-u)/(v-u)$, rounding to
integers. Use chronological prefixes with limiting grade fraction
$u$ and suffixes with limiting fraction $v$. Round the prefix grade
and use the remaining required grade for the suffix. All grades are
admissible for sufficiently large lengths. Append just **one**
representative of each occupied suffix class. This preserves each
prefix multiplicity and separates all pairs of classes, since

$$
 B_{rs}=a^{h(s)} B_r+2^{|r|} B_s
$$

in the notation of Composite. Reducing modulo $a^{h(s)}$ recovers
the chosen suffix and then its integer $B_s$, after which one
recovers the prefix class. The suffix count has rate $H(v)$ by
Composite (8). Thus the interpolated lower bound is exactly the
line in (1), proving the formula. Notice that the construction
uses low grade first, high grade last.

## 3. Maximum and upper tail

As $q\to\infty$, $u\to 1/a$ and $v\to1$. Indeed the defining
equation has left side below one at $1/a$ for all sufficiently
large $q$ and above it at every fixed larger point for large $q$.
Divide (1) by $q$ and use $1-v=(1-u)^q$. Because the log maximum
per step differs from the normalized log $q$-norm by at most
$(\log 2)/q$, this proves (2), including the joining point by
continuity of the formulas there.

For fixed $x$ the function $P_x$ is convex by Hölder. For $q>1$
the two thresholds vary smoothly by the implicit function theorem.
At either join the adjacent expressions agree to first order in
$x$, by the minimizing choices in §2. Differentiating their equality
at the moving join gives equality of their partial derivatives in
$q$ as well. Equivalently, writing $d(w)=H(w)-wL$,
$$
 P'_x(q)=
 \begin{cases}
 d(x)&x\le u,\\
 \dfrac{v-x}{v-u}d(u)&u\le x\le v,\\
 0&x\ge v .
 \end{cases}
$$
The middle derivative interpolates its endpoint values because
the middle expression is affine in $x$.

As $q\downarrow1$ both thresholds tend to the unique interior root
$\alpha$ of $H(\alpha)=\alpha L$. For fixed $p$ on either side,
differentiate the defining left side at $q=1$ to get $-d(p)$,
which changes sign there. Consequently the two one-sided derivatives
at 1 agree and equal $H(x)-s(x)$. The derivative at infinity tends
to $U(x)$ by convexity and (2).

For (3) Markov gives the upper bound. At any $q>0$ with derivative
$w>t$, weight the classes proportionally to $m^q$. The mass outside
$w-\epsilon<k^{-1}\log m<w+\epsilon$ is exponentially small by using
the two moments $q\pm\delta$ with sufficiently small $\delta>0$
and differentiability. For $\epsilon<w-t$ this gives the lower
rate $P_x(q)-q(w+\epsilon)$. Take $\epsilon$ down to zero. If $t$
is below $H(x)-s(x)$, take any $0<q<1$ to get $s(x)$.
Otherwise let $q$ decrease to the rightmost minimizer of
$P_x(q)-qt$, through derivatives strictly above $t$. This minimizer
exists and is finite since $t<U(x)$. Continuity of the derivative
gives the claim.

The same rates hold for every fixed positive odd additive constant
in place of 1 by the bounded incidence argument of Composite §4
at the same grade. For (3) this uses continuity of the finite
concave rate on the indicated open interval.

## 4. Boundary for ordinary trajectories

For the ordinary critical grade $x=\log_3 2$ the maximum has
positive rate $(1-x)\log(3/2)$. Even the number of maps with
exponentially large fibers is exponentially large at interior
thresholds. This permits an individual fiber to be a singleton.
In particular the order of the blocks in §2 leaves the hardest
prefix restriction unsolved. Requiring every chronological
prefix to have **at least** the final grade fraction rules out
the construction supplying the common tangent.

[base]: https://github.com/GettysburgResearch/collatz/tree/6b9e38d5092406737c7c5af83363c7b00fed3756/research/adversarial
[si]: https://hexagonmath.org/pdf/2612.10637v1
[dec20]: https://github.com/GettysburgResearch/collatz/blob/93ba3c5b1803b115e5d0465ba640a408cf9afe76/research/complexity-20261220/opposed/MULTIPLICITY.md
[dec16]: https://github.com/GettysburgResearch/collatz/blob/d5fe7921ca4e168151f123fcb754c5295c669633/research/adelic-synthesis-20261216/sustain/audit/SHARP_EXCESS.md
