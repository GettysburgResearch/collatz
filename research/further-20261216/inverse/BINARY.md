# How many binary digits can vanish in a positive trit row?

**Proposed written theorem.** We use the rational
[EffectiveSubspace specialization](../words/SIMPLEX.md#1-the-arithmetic-input)
of the [MIT project][mit], with $S=\{\infty,2,3\}$. The
arithmetic test comes from [PR 244, Two Places][T].
We work directly with all positive integral moments, even
when the evaluation point varies with the depth. Logarithms
are binary unless the base is displayed.

Let $u\ge1$ be an integer, $z\in\mathbb Z_3$ and
$$
 h_0(z;u)=1,\qquad
 h_q(z;u)=\sum_{\substack{a\ge1\\2^a z\equiv1\bmod3}}
             (3/2^a)^u h_{q-1}((2^az-1)/3;u).
$$
These are rational functions of the discrete input $z\bmod3^q$
in the sense of rational-valued tables, by summing periodic
geometric series. For $u=2$ the entries are the normalized trit
cell masses of [Mass][M].

For an ordinary positive integer z put
$$
      b=\lceil\log_3(2z+1)\rceil,\qquad N=q-b .
$$
For sufficiently large N, with absolute effective constants,
$$
 \boxed{\displaystyle
 v_2(h_q(z;u))\gg u
       \sqrt{N\,\frac{\log\log N}{\log\log\log N}} .}              \tag{1}
$$
We use $v_2(0)=+\infty$. The bound is valid even before adding
the different histories in the binary expansion. In particular
it applies at **every** endpoint $z=S^q y$ of a fixed positive
odd launch y with N replaced by q, for q sufficiently large
depending on y. Indeed $S(x)+1\le(3/2)(x+1)$, so
$N\ge q\log_3 2-O_y(1)$.

[T]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/TWO_PLACES.md
[M]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/MASS.md
[mit]: https://math.mit.edu/~drew/alpoge-anon-claude/index.html

## 1. A small number of additions cannot buy many divisions

Start with a positive integer $w\le 2^{J+1}$ at binary level J.
Allow two operations on the integer w.

* Add $2^J$ and raise J by one.
* Divide by three if integral, keeping J fixed.

Fix an integer $k\ge2$. For each block with at most k additions
and G divisions, and every sufficiently large real H with
$J+k+4\le H$ at the start, we claim
$$
              (\log 3)G< 3H,\qquad
              H\ge 2^{2^{C k\log(k+1)}} .                       \tag{2}
$$
Here C is a sufficiently large absolute computable constant.
The bound on the growing dimension, including both exponentials,
matters.

Suppose to the contrary that $(\log 3)G\ge3H$. If there are s
additions, clearing the final denominator gives
$$
           3^G\ \Big|\ Z=w+\sum_{i=0}^{s-1}2^{J+i}3^{g_i},
        \qquad 0\le g_0\le\cdots\le g_{s-1}\le G ,
$$
where $g_i$ counts prior divisions. Include w at index zero on
the $g$-axis. There are at most k consecutive gaps. For
$B=2^{20(k+2)}$ some $D=B^j$, $0\le j\le k$, has no gap in
$(D,BD]$. Group adjacent terms across gaps at most D, including
ties, and let $x_1,\ldots,x_r$ be the sums of the resulting
groups in increasing order. All sums are positive. A group with
least index t has
$$
             x_i\le 2^{J+k+2}3^{t+kD}.
$$
Except for the first it is at least $2^J3^t$ and divisible
by this integer. In particular consecutive sums have ratio
at least $2^{-k-2}3^{(B-k)D}$. The first sum is at most
$2^{H+2kD}$, so it cannot be the only sum. There are at
most $k+1$ groups.

Use as linear forms the coordinates at infinity and two,
and at three replace the first coordinate by the sum.
Write $h(x)$ for projective log height. We have
$$
 \begin{split}
  h(x)&\le \log Z\le H+(\log 3)G,\\
  \prod_{v\in S}\prod_i |L_{vi}(x)|_v
   &\le 2^{H+O(k^2D)}3^{-G} \le 2^{-h(x)/4}.
 \end{split}
$$
Indeed for every later coordinate the factor $2^J3^t$ cancels
in its product, and for the first we use the size bound and
$|Z|_3\le3^{-G}$. The choice of C can ensure
$O(k^2 D)\le H/4$ throughout. The projective height is also
large. In fact $\max x_i\ge3^G/(k+1)$ and the common divisor
is at most $x_1$. Hence $h(x)\ge H$. The forms have log height
zero. The threshold in [Simplex §1](../words/SIMPLEX.md)
at dimension at most $k+1$, list size at most $k+2$ and
parameter 4 is bounded by the rightmost expression in (2)
after increasing C.

We obtain a nonzero integral relation on the $x_i$ with
coefficient log sizes at most $2\cdot4^{k+1}(k+2)^2$.
This contradicts the ratio bound by taking the largest index
with nonzero coefficient. This proves (2). It is important that
the first summand need not be a unit. Grouping it with the
first nearby powers costs at most the single initial binary
height plus the small grouping overhead.

## 2. Reading the row in the binary completion

Split the real recursion after its first digit and evaluate at
$z/2$. This gives the rational identity
$$
        h_q(z;u)= 2^u h_q(z/2;u)
               -3^u{\bf1}_{z\equiv1\bmod3}\,h_{q-1}((z-1)/3;u).
$$
Iterate it 2-adically. All functions at fixed q are finite
tables, hence bounded 2-adically. The result is the convergent
sum of $(-3^u)^q 2^{uJ}$ over all histories
$$
       x_0=z,\qquad x_i=(2^{-j_i}x_{i-1}-1)/3\in\mathbb Z_3,
       \quad j_i\ge0,\quad J=\sum_{i=1}^q j_i .
$$
There are finitely many histories at bounded J.
For $d_i=1+2x_i$ we have
$$
      d_i=(2^{-j_i}d_{i-1}+1-2^{-j_i})/3,\qquad
                  0<d_i\le 1+3^{-i}(2z+1).
$$
In particular $d_b\le2$. With the current total number of
halvings denoted by j, the variable $w=2^j d$ is an integer.
Each elementary update $d\mapsto(d+1)/2$ adds $2^j$ to w and
raises j by one. A division of d by three divides w exactly,
since the resulting value is trit integral. Thus at every
place after step b the operations in §1 apply, and $0<d\le2$
persists even at the intermediate updates.

Always $N\le (J+1)(J+1)/\log 3$, by grouping consecutive
divisions between successive additions, since each group starts
at an integer at most $2^{J+1}$. Thus J tends to infinity.
For a small absolute positive c take
$$
       k=\left\lfloor c\,\frac{\log\log J}
                                      {\log\log\log J}\right\rfloor .
$$
Use $H=2J$ in (2), permissible for sufficiently large J by
this choice. Partition all operations after b into at most
$1+J/k$ blocks with at most k additions apiece. It follows that
$N\ll J^2/k$. When $J\le N$, use the elementary square-root
lower bound on J to compare the iterated logs, and when
$J>N$ the desired lower bound is immediate. Taking the
minimum binary order over the histories proves (1).

This concerns simultaneous 2-adic divisibility and a one-sided
condition on the trit input. The outstanding real estimate is
the vanishing of the weighted sum in [Mass (2)][M] at $u=2$.
The odd denominators in the rational tables remain too large
to infer this by the product formula.
