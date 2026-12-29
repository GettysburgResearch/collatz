# The ordinary mean from one trit comparison

**Explore · PROPOSED.** This gives a short version of the
density input for [Arc](Arc.md), [Flux](Flux.md) and
[Sparse](Sparse.md). It needs only [Renewal (14)][ren] for the
mean, and the same paper's positive-record argument in §7 for
strict positivity on each component. It gives no rate or deadline.
For those stronger results see Renewal §§3–6.

[ren]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md

Let $T(2v)=v,\ T(2v+1)=3v+2$. Use **all** positive integers,
including 1 and 2. For $|f|\le1$ with $f(Tx)=f(x)$ above a fixed
cutoff $K$, set $g=\log 2-\frac12\log 3$ and
$$
 d(y)=\sum_{Tx=y}\frac1x-\frac1y
        =\frac{3{\bf1}_{y\equiv2\ (3)}}{2y-1}-\frac1{2y}.
$$
Then the natural average of $f$ tends uniformly at fixed $K$ to
$$
 \boxed{
  p_f=\frac1g\left(
      \lim_{R\to\infty}\sum_{y<R} f(y)d(y)
            -\sum_{x\le K}\frac{f(Tx)-f(x)}x
          \right).
 }                                                               \tag{1}
$$

Indeed, in octave $k$ the label can be evaluated after
$\lfloor k/16\rfloor$ steps once $2^{k-\lfloor k/16\rfloor}>K$.
Exactly as in [Arc (4)](Arc.md), split into intervals of length
$2^{\lfloor k/3\rfloor}$, freezing $1/(2y)$ on each, and apply
[Renewal (14)][ren]. The sum of $f(y)d(y)$ over **any initial
part** of that octave is $O_B((1+k)^{-B})$ for every $B$, since
one incomplete block costs $O(2^{-2k/3})$.

Write $S(t)=\sum_{x<e^t} f(x)/x$, $a=\log(3/2), b=\log3$.
Changing variables in (1), the odd preimages obey
$x<(2e^t-1)/3$ and even ones obey $x<2e^t$. The sum on even
numbers below $e^v$ equals $\frac12 S(v-\log 2)$ plus a fixed
correction for all large $v$, because $f(2x)=f(x)$ eventually.
The two copies of the correction cancel. Hence uniformly
$$
            2 S(t-a)-S(t-b)-S(t)=2g p_f+o(1).                  \tag{2}
$$

For any sequence $t_j\to\infty$ and allowed labels $f_j$, pass to
a subsequence on which $p_{f_j}\to p$ and
$S_j(t_j+s)-S_j(t_j)\to F(s)$ locally uniformly. This compactness
follows by diagonal extraction on rational points and the bound
$|S_j(v)-S_j(u)|\le v-u+O(e^{-u})$ for $v>u$. The limit is
Lipschitz, $F(0)=0$, and satisfies (2) exactly with $p$ at every
translate $s$.

For each $r>0$ let $h(s)=F(s+r)-F(s)$. It is bounded, continuous
and
$$
                2 h(s)= h(s+a)+ h(s-\log 2).
$$
Thus $h(s)=\mathbb E h(s+na-bJ)$ with $J$ binomial $(n,1/2)$.
The total variation distance between $J$ and $J+1$ tends to
zero by unimodality and the central binomial bound. Comparing at
$s$ and $s+b$ proves periodicity with period $b$. The equation
now gives period $a$, too. Since $a/b$ is irrational by unique
factorization, $h$ is constant. Thus $F$ is linear, with slope
$p$ by (2) since $b-2a=2g$.

Partial summation on $[e^{t_j-M},e^{t_j})$ now gives a sum of
$f_j$, normalized by $e^{t_j}$, tending to $p(1-e^{-M})$ for
each fixed $M>0$. The omitted terms cost at most $e^{-M}$.
Letting $M\to\infty$ and using the subsequence argument proves
uniform convergence to (1). In particular the distribution on
the countable set of components converges in total variation
by taking arbitrary bounded functions of the component in (1)
and applying completeness. No mass disappears among components.

For each individual component, take a unit $y\ge3$ in it, for
example a large enough power-of-two multiple of the unit output
after an odd departure. The argument of [Renewal §7][ren]
after (14) gives lower logarithmic density $\gg1/y$ for the
starts visiting $y$. This is a lower bound for the component's
natural density by (1) and partial summation. This last step
requires the positive-record argument, beyond the identity
of means itself.
