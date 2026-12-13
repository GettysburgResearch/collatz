# An explicit count of scales with very few periodic pieces

**PROPOSED written lemma.** Use the positive integer shortcut
$2x_{i+1}=3^{e_i}x_i+e_i$, $e_i=x_i\bmod 2$, and
$\gamma=\log_2 3$. Let r be a positive integer. Across **all**
positive starts and all period bounds p, at most
$$
                  10^{15} r^{15} 2^{12r}                            \tag{1}
$$
distinct integers $j\ge0$ admit the following data.
Put $n=2^j$ and $J=\lfloor3n/2\rfloor$.

* $p\ge1$ is integral and $n\ge10^5 r^2p$.
* $2^n\le x_0<2^{n+1}$ and $x_i\ge2^n$ for $0\le i\le J$.
* The first J departure bits split into at most r intervals.
  On each interval, the bits are a factor of some infinite
  periodic binary word of period at most p.

The templates, their periods, cuts and the path may change
arbitrarily with j. All-even and all-odd words are allowed.
See [EFFECTIVE_ROTATIONS](EFFECTIVE_ROTATIONS.md) for use
on one path. There is no claim that (1) locates the last
exceptional scale.

The method directly adapts Lyapunov Weaver,
[rStation 15 v2, Theorem 9](https://rstation.ai/problems/collatz/papers/15),
including its removal of zero subsums, ordered meshes and
interval argument. That result already gives effective
$\log t\log\log t$ piece lower bounds on the odd clock and
permits adaptive dictionaries. Here we work on the shortcut
clock, use an entrance height in place of a primitive vector
height and give constants for high intervals. We prove the
lemma from [Evertse–Ferretti](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf)
(EF) Theorem 2.3 and Lemma 15.3. We do not require the
rStation theorem as an input.

## 1. The arithmetic vector

Write $V_i=2^i3^{-q_i}$ where $q_i$ counts the ones
before i. Then for $0\le i\le J$
$$
        V_i x_i=x_0\prod_{k<i}\left(1+\frac{e_k}{3x_k}\right),
        \qquad 0<V_i\le4 .
$$
The last inequality follows from $x_i\ge2^n$ and
$\exp(J/(3\cdot 2^n))<2$.

For each piece h take a period word starting at its
initial phase. The affine map along one such word of
length $l_h\le p$ with $a_h$ ones has fixed point
$$
         c_h=\frac{C_h}{2^{l_h}-3^{a_h}},\qquad
                     0\le C_h\le3^{l_h}.
$$
Indeed the two branches on nonnegative reals are increasing
and the all-ones word maximizes the constant term. The
denominator is odd and nonzero. After the piece,
the image $c'_h$ of $c_h$ under its branch composition
is the fixed point for the rotated period word by affine
conjugacy, with the same denominator before reduction and
the same numerator bound. Let D be the product of the
absolute unreduced denominators, so $1\le D\le3^{rp}$.

Take u pieces with endpoints $0=t_0<\cdots<t_u=J$.
Subtracting these fixed-point paths gives
$$
 \begin{aligned}
  Z&=D V_J(x_J-c'_u)
       = z+\sum_{h=1}^{u-1} V_{t_h} b_h,\\
  z&=D(x_0-c_1),\qquad b_h=D(c'_h-c_{h+1}).
 \end{aligned}                                                       \tag{2}
$$
Here $z,b_h$ are integers, $|b_h|\le2^{5rp}$,
$2^{n-1}\le z\le2^{1.01n}$ and $v_2(Z)\ge J$.
In particular $Z\ne0$ and no subsum containing z vanishes,
since $4r\,2^{5rp}<2^{n-1}$. Repeatedly remove any
nonempty zero subsum of the other terms, including zeros.

The remaining vector y of terms in (2), starting with z
and keeping the order of the correction terms, has
dimension $d\le r$. No nonempty subsum vanishes. We have
$d\ge2$ since otherwise $2^J\mid z$ is impossible.
The entries are integral outside $\{2,3\}$.

## 2. An ordered mesh

Take coordinate forms at every place, except at two
replace the first coordinate by the sum of all coordinates.
For the normalized logs $n^{-1}\log_2 |L_{iv}(y)|_v$
use the following **upper bounds** $w_{iv}$ at
$v=\infty,2,3$. Use the usual rational absolute values.

| Form position | $\infty$ | 2 | 3 |
|---|---:|---:|---:|
| first | $1.01$ | $-1.49$ | $0$ |
| correction at time t | $A-B+0.41/r$ | $-A$ | $B$ |

Here A rounds $t/n$ down and B rounds $\gamma q_t/n$ up,
both to multiples of $1/(5r)$. Indeed $5rp/n<0.01/r$,
the two mesh errors sum to at most $0.4/r$ and the
coefficient $b_h$ is integral. Thus
$$
                 \sum_{i,v} w_{iv}\le -0.07 .
$$
For fixed d, the two lists of grid indices are
nondecreasing. For A the indices lie in $[0,8r]$,
and for B in $[0,12r]$. Counting nondecreasing lists
of length $d-1\le r$ gives at most
$$
              \binom{9r}{r}\binom{13r}{r}\le 2^{10r}               \tag{3}
$$
arrays by $\binom{kr}{r}\le(ke)^r$. The order is what
keeps the bound exponential in r.

## 3. Intervals

For each array put $\bar w_v=d^{-1}\sum_i w_{iv}$ and
$$
       c_{iv}=(w_{iv}-\bar w_v)/32,\qquad
       Q=2^{32n},\qquad \delta=1/(500d),\qquad R=d+1 .
$$
Use zero weights elsewhere. The forms are bases at all
places. There are $d+1$ distinct forms and
$\Delta_{\mathcal L}=H_{\mathcal L}=1$ by the unit
determinants. The weights sum to zero at each place and
$\sum_v\max_i c_{iv}\le1$ since the table entries all
lie in $[-4,4]$. This verifies EF (2.4)–(2.10).
By EF (2.13) the twisted height is at most
$$
          2^{n\sum_v\bar w_v}
                  \le 2^{-0.07n/d}\le Q^{-\delta}.
$$
By EF Lemma 15.3 the exceptional space in EF Theorem 2.3
requires a vanishing nonempty subsum, so y lies outside it.

The startup $d^{500d}$ is below Q. By EF (2.22)–(2.25),
all such Q lie in at most
$$
      \left\lceil10^5\, 2^{2d}d^{10}(500d)^2
                           \ln(1500d(d+1))\right\rceil
$$
intervals $[Q_i,Q_i^\omega)$, with
$\omega=500d\ln(3(d+1))$. Each meets at most
$2+\lceil\log_2\omega\rceil$ values of j since
$\log_2 Q=32\cdot2^j$. For $d\ge2$ one may use
$\ln(1500d(d+1))\le10d$ and
$2+\lceil\log_2\omega\rceil\le15d$.
Multiplying by (3) and summing over $2\le d\le r$ gives
(1). For $r=1$ the dimension contradiction already suffices.
