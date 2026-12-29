# Integer cells on the right can detect the entire exceptional set

**Explore · PROPOSED, source-qualified.** This is the **stationary**
analogue of [Leakage §§1–2](supply/Leakage.md), keeping the full
array of positive odd sites. We use [PR 229, Density §§1–2][dens]
for the real marginal $f$ of [Maxwell](Maxwell.md), specifically
continuity and positivity at positive integers and
$f(x)\ll(1+x)^{-2}$ for $x>0$. The site and clock identities
are elementary. For comparison [PR 246, Diagonal][diag] first
takes infinite ternary precision at fixed real precision and
studies the **left** side of a specified integer. The order,
side and moving-site issue matter.

[dens]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md

## 1. The cell array

Sample $(X,Z)$ from the same real and ternary fair series as in
Maxwell. At trit depth $m$, width $d>0$, displacement index
$h\ge0$ and positive odd address $y$ put
$$
       R_m(d,h;y)=\frac{3^m}d\Pr\{Z=y\bmod3^m,\
                     y+hd<X<y+(h+1)d\}.
$$
We work with vectors indexed by these $y$. Write $S$ for the
ordinary odd return $v\mapsto(3v+1)/2^{v_2(3v+1)}$, $\mathcal F$
for the odd positive starts not reaching 1, and $\mathcal E$
for those escaping to infinity. Write $\delta_y$ for a unit
coordinate vector.

Take $c_m>0$ with $c_m\to\infty$ and $\log c_m=o(m)$, and put
$d_m=c_m(3/4)^m$. For each $0\le a<2-\log_2 3-\log_2(10/9)$,
$$
  \boxed{
  \sup_{0\le h\le 2^{a m}}
  \left\| R_m(d_m,h;\cdot)-
             \sum_{v\in\mathcal F} f(v)\delta_{S^m v}\right\|_1
                       \longrightarrow0 .}                       \tag{1}
$$
The same holds for $h=0$, $d_m=2^{-\lfloor m/4\rfloor}$,
which gives genuine cells on the mesh of Maxwell. At $h=0$
and $d_m=1$ the assertion holds with $\mathcal E$ replacing
$\mathcal F$.

In particular the sum over $y$ in the first experiment tends
to $\sum_{v\in\mathcal F}f(v)$. **Ordinary Collatz is equivalent
to this sum tending to zero**, or to a subsequence on which the
largest entry tends to zero. A single failure would keep the
largest entry bounded below at some possibly moving address.
The mass actually at any fixed nonperiodic $y$ tends to zero
in every case, since a trajectory can hit it at most once.

For example take $c_m=2^{\lceil\log_2 m\rceil}$, so
$d_m=3^m/2^{2m-\lceil\log_2 m\rceil}$. When $h$ is an integer
with $\log(2+h)=o(m)$ the diagonal shift by $hd_m$ is among
the small total variation translations of
[Translations](supply/Translations.md). Even under failure
the shifted tests in (1) would have the same asymptotic array
to vanishing absolute error after normalization. Small translation
distance alone cannot establish the required upper bound.

## 2. Exact one-sided formula

Let $s_m(v)$ be the sum of the first $m$ forward valuations of
$v$ and set $A_m(v)=3^m2^{-s_m(v)}$. For $t>0$ write
$F_v(h,t)=t^{-1}\int_{v+ht}^{v+(h+1)t}f(u)\,du$. Then
$$
  R_m(d,h;y)=\sum_{v:S^m v=y} F_v(h,d/A_m(v)).                     \tag{2}
$$
In fact a word of $m$ gaps, of total $s$, carries a fresh real
tail to $A X'+B$, $A=3^m2^{-s}$. The trit condition is exactly
$B\equiv y\bmod3^m$, which forces the inverse image $v$ of $y$
to be a positive odd integer. Undo one gap at a time via
$w\mapsto(2^g w-1)/3$. Any ternary denominator introduced
would persist, and each integral result is odd positive.
Since the **final** $y$ is odd, the reversed gaps are exactly
the forward valuations from $v$. Thus every $v$ occurs once
at $y=S^m v$. The factor $3^m/d$ times the prefix probability
$2^{-s}$ equals $1/(d/A)$, giving (2).

For all $h\ge0,t>0$ we have $0\le F_v(h,t)\ll v^{-2}$. For
each successful $v$, $A_m(v)$ is eventually a fixed multiple
of $(3/4)^m$. All widths in §1 give $d_m/A_m(v)\to\infty$
on such a launch. The average is at most the reciprocal of
its width. Conversely
$$
        \frac{S^m v}{A_m(v)}
             =v\prod_{i<m}(1+1/(3S^i v))
             \le v(10/9)^m\qquad (v\in\mathcal F),
$$
since all these states are at least three.

Thus on failures $(h+1)d_m/A_m(v)\to0$ uniformly over the
specified range for either shrinking width. Here
$(10/9)2^{-1/4}<1$. By continuity the averages tend to $f(v)$
on each such fixed launch. Dominated convergence against $v^{-2}$
proves (1) by summing the absolute errors before grouping them
by their moving endpoints.

For constant width, on a cycle the product defining $S^m v/A_m(v)$
grows exponentially by repetition and $S^m v$ is bounded. On
escape that product is bounded by the elementary simple-path
argument of [Leakage §2](supply/Leakage.md), and $S^m v\to\infty$.
The same summation gives the constant-width result.

## 3. The transition at the period of 1

For $v$ reaching 1 let $b(v)=s_m(v)-2m$ once it is there,
using $s_0=0$. This integer is independent of $m$ from then on.
For every fixed $a>0$, $h\ge0$ we have the limit in $\ell^1$
$$
 \begin{split}
   R_m(a(3/4)^m,h;\cdot)
      -\sum_{v\in\mathcal F} f(v)\delta_{S^m v}
       \longrightarrow
          \delta_1\sum_{v\notin\mathcal F}F_v(h,a\,2^{b(v)}).
 \end{split}                                                      \tag{3}
$$
Indeed (2) is eventually constant on each successful summand
at exactly this width. Use the same domination. As $a\uparrow
\infty$ the right side vanishes and as $a\downarrow0$ its mass
tends to $\sum_{v\notin\mathcal F} f(v)$. The unknown mass from
failures remains constant throughout this transition.

## 4. Opposite sides isolate the basin of 1 even at moving widths

Allow $h=-1$ in the definition of $R_m$ and (2), extending $f$
by zero on the negative real axis. Write $P=\log(4/3)$ and
$g_1$ for the continuous $P$-periodic function at the address
1 from [Diagonal (1)–(2)][diag]. Its logarithmic-period mean
is $p_1/2$ where $p_1$ is the natural density of convergence.
This section uses that earlier theorem and its dependencies.

For the widths $d_m=c_m e^{-Pm}$ of (1), so $c_m\to\infty$
and $\log c_m=o(m)$,
$$
 \left\|R_m(d_m,-1;\cdot)-R_m(d_m,0;\cdot)
           -g_1(-\log c_m)\delta_1\right\|_1\longrightarrow0 .    \tag{4}
$$
In particular this difference at the smallest scales of (1)
retains the entire oscillation. The address 1 can detect the
failure of full basin density through its amplitude even if all
other contributions travel away from every fixed site.

To see this, let $n_v$ be the first odd-return date reaching 1,
infinite on failure. On segments through the first arrival in a
cycle, the simple-path product bound in [Leakage §2](supply/Leakage.md)
gives $S^m v/A_m(v)\le C v$. For $n_v>m$ this still applies on
successful starts. On failures the assertion also applies before
a first arrival at another cycle. At a fixed small $d_0>0$ with
$Cd_0<1/2$, every such left average of width $d/A_m(v)$ for
$d\le d_0$ costs $O(v^{-2})$, since $d/A_m(v)\le v/2$.

First restrict to $y=1$, so $n_v\le m$. Define
$$
           L(a)=\sum_{v\notin\mathcal F} F_v(-1,a2^{b(v)}).
$$

At $m=n_v$, the product bound gives
$2^{b(v)}=e^{-P n_v}/A_{n_v}(v)\le C v e^{-P n_v}$.
For $a=d e^{Pm}$, $d\le d_0$, all terms with $n_v>m$ therefore
have width at most $v/2$. Their total is $o(1)$ as $m\to\infty$,
uniformly in such $d$, by summability of $v^{-2}$ on the
successful starts. This also proves $L(a)$ is finite at each
fixed $a>0$. Consequently
$$
                     R_m(d,-1;1)=L(d e^{Pm})+o(1).
$$
On the fixed compact range $e^{-P}d_0\le d\le d_0$, decreasing
$d_0$ if necessary, Diagonal gives convergence of the left side
to $g_1(-\log d)$. The convergence is uniform by monotonicity
after multiplication by $d$ and continuity of the limit. These
intervals for $a$ cover all large positive values. Periodicity
therefore gives $L(a)=g_1(-\log a)+o(1)$ as $a\to\infty$.
This proves the assertion at address 1, even separately whenever
$d_m\le d_0$ and $d_m e^{Pm}\to\infty$ for the left term.

For the other addresses, the total contribution from successes
with $n_v>m$ vanishes by the preceding domination. On any failure,
even one already on another cycle, $d_m/A_m(v)\le
d_m v(10/9)^m/3=o(v)$ uniformly at the widths in (4).
The left averages there approach $f(v)$ for each fixed launch
with summable domination. By (1) both sides cancel to $o(1)$
in the sum of absolute errors, proving (4).
