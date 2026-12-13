# A four-value score at one odd state

**PROPOSED written criterion for positive Collatz.** Take x
uniform in $1,\ldots,X$, let $z_0$ be the odd part of x
and let $z_{j+1}$ be the odd part of $3z_j+1$. Put
$$
          m=\max\{j\ge0:4^j\le 3^j X\},\qquad
                          a=\min(4,v_2(3z_m+1)).
$$
Use just one number from this table.

| a | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|
| $z_m\bmod16$ | 3, 7, 11, 15 | 1, 9 | 13 | 5 |
| f | 5 | 0 | −7 | −13 |

The score is centered on the odd residues modulo 16 and
vanishes on the standard cycle. With $J(X)=\mathbb E f(a)$
and $d_E$ the density of starts missing one,
$$
       \boxed{\displaystyle
       \frac{d_E}{6}\le\liminf_{X\to\infty} J(X)
           \le\limsup_{X\to\infty} J(X)\le \frac52 d_E.}          \tag{1}
$$
Thus **a nonpositive upper bound up to $o(1)$ on one
unbounded subsequence would suffice**. This remains open.

We average a stopping parameter in the proof alone.
The sample, observation date and integer score require
no smoothing or auxiliary randomness. This also gives
an alternative to the finite calculation for the
different score of [SIXTEEN](SIXTEEN.md). We use
[ODD §§2–3](ODD.md) and the density argument of
[CENTERED §1](CENTERED.md), which rely on [TAO (1)–(2)](../harmonic/TAO.md)
with Tao's published Proposition 7.3. In particular any
failure implies $d_E>0$.

## 1. Removing the moving cutoff

Use binary logs, $L=\log X$, $\gamma=\log 3$,
$\kappa=2-\gamma$, $\mu=\kappa/2$ and $t_*=2L/\kappa$.
For an input y write $a_j(y)=v_2(3z_j(y)+1)$
without clipping and $f_j(y)=f(\min(4,a_j(y)))$.
Choose an integer $M\to\infty$ so slowly that
$M=o(\sqrt L)$ and every convergent y through $2^{2M}$
has reached the standard cycle by odd index $o(\sqrt L)$.
Such a choice exists by finiteness as in ODD §4.
Use
$$
       D_j=\frac2{\sqrt{t_*}}\phi(\kappa j/\sqrt{t_*}),\qquad
       \eta_j(y)=\{\log y-L-\gamma m+\gamma j\}.
$$
Here $\phi$ is the standard normal density and braces
denote fractional part. We claim
$$
     J(X)=\frac\mu M
       \sum_{\substack{2^M<y\le2^{2M}\\y\text{ misses one}}}
           \frac1y\sum_{j\ge0}D_j\,2^{\eta_j(y)} f_j(y)+o(1).     \tag{2}
$$
The phases still depend on y and j. The advantage is
that they no longer truncate the y interval.

To prove (2) use the stopped transfer of ODD §§2–3
with log cutoff F ranging from M to $2M$ and
$B=\lfloor F/100\rfloor$. All its errors tend uniformly
to zero in this range. On the branch stopping at grade
$m-B$, the requested exponent is asymptotically geometric
with probabilities $2^{-a}$ for $a\ge1$ by ODD §2.
The score therefore averages to zero in the limit.
On the width branch discard the convergent inputs at
cost $o(1)$ by the choice of M and the clock limit there.
The failing inputs on that branch have mass $d_E/2+o(1)$
by existence of the density, so the upper bound of (1)
already follows.

In the remaining sum let $j=m-q$ where q is the odd
count at width crossing. The overshoot is
$z=\{F-L-\gamma m+\gamma j\}$. For fixed R, on the
window $B<j\le R\sqrt{t_*}$ apply ODD (6) and (8).
The contribution is
$$
     \sum_j D_j\sum_{y\text{ misses one}}
             2^{-F+z}g(z)\mathbf1_{y\le2^{F-z}} f_j(y)+o(1),    \tag{3}
$$
with $g(z)=\Pr(S_l>z\text{ for every }l\ge1)$ from
that note. The floor in the width normalization costs
$O(2^{-M})$. Extending the lower end to zero costs
$O(M/\sqrt L)$ because the score is bounded. The
upper tails in both the actual probability and (3)
are uniformly negligible on letting R grow by the
clock limit and Gaussian tail. Thus we may use (3)
summed over $j\ge0$. We will use
$\int_0^1 g=\mu$ from CENTERED (2) applied to the
constant label, or [trace/CLOCK §3](../trace/CLOCK.md).

Average (3) over $F\in[M,2M]$ with measure $dF/M$.
For a fixed y set $t=F-\log y$, $\eta=\eta_j(y)$,
so $z=\{t+\eta\}$. Outside the factor $1/y$ the
unrestricted integral for $0<\eta<1$ is exactly
$$
   \int_0^\infty 2^{-t+z}g(z)\mathbf1_{z\le t}\,dt
            =\sum_{n\ge1}2^{\eta-n}\int_0^1g(v)\,dv
            =\mu\,2^\eta .                                      \tag{4}
$$
Indeed the allowed intervals are those with
$n=\lfloor t+\eta\rfloor\ge1$. When $\eta=0$ the
extra interval $n=0$ makes the integral $2\mu$.
For each y at most one j can have this phase by
irrationality of $\gamma$, so after the normalized
harmonic sum this exception costs $O(1/\sqrt L)$.

For $y\le2^M$ the part of the actual integral with
$F\ge M$, including the factor $1/y$, is $O(2^{-M})$.
For $2^M<y\le2^{2M}$ the cost of extending its upper
end to infinity, including $1/y$, is $O(2^{-2M})$.
For $y>2^{2M}$ the actual contribution is zero.
These errors cost $O(1/M)$ in total after division
by M, since $\sum D_j$ is bounded. This proves (2).

## 2. A rearrangement with a strict margin

Every positive start below 32 reaches one. This small
check follows, for example, from the first 31 cases
of [check_centered.py](check_centered.py).
Since $97^5<2^{33}$, on a failing trajectory
$3z+1\le(97/32)z<2^{8/5}z$. Thus for
$d_j=\min(a_j(y)-1,3)$,
$$
     0\le d_j\le3,\qquad
     \sum_{j<J}d_j\le\tfrac35 J+\log y,\qquad
                            f_j(y)\ge5-6d_j .                     \tag{5}
$$
The middle inequality telescopes the log heights.
The last is checked on the four values. In particular
for $y\le 2^{2M}$, summation by parts against decreasing
$D_j$ gives
$$
         \sum_j D_j d_j\le \tfrac35\sum_j D_j+O(M/\sqrt L).
$$
Put $w=2^{4/5}$. Pointwise,
$$
           2^{\eta_j}d_j
                     \le w d_j+3(2^{\eta_j}-w)_+ .
$$
The phases $\eta_j$ form an irrational rotation of
step $\gamma$, with arbitrary starting phase. Thus for
each of the Riemann integrable functions $b(u)=2^u$
and $b(u)=(2^u-w)_+$,
$$
      \sum_{j\ge0}D_j b(\eta_j)
                        =\frac1\kappa\int_0^1 b(u)\,du +o(1)
$$
uniformly in y. This is the elementary Gaussian-weighted
equidistribution used in CENTERED §1.
Since $\sum D_j\to 1/\kappa$ and
$$
       \tfrac35 w+3\int_0^1(2^u-w)_+\,du
                       =3\int_{4/5}^1 2^u\,du,
$$
the inner sum in (2) is at least
$$
       \frac{5-36(1-2^{-1/5})}{\kappa\ln 2}+o(1).
$$
The numerator exceeds $1/3$ by the integer inequality
$108^5>2\cdot94^5$. By partial summation using the
ordinary density, the sum of $1/y$ over the indicated
failing y divided by M tends to $(\ln2)d_E$.
Now $\mu/\kappa=1/2$ gives (1).
