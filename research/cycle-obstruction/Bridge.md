# The law at prescribed grade, to all orders

**Explore · PROPOSED.** Here we pass the uniform estimates
in [Tree](Tree.md) and [Continuity](Continuity.md) to a bridge
with fixed grade. The expansion is in a weighted total variation
norm. In particular it gives absolute constants in the moment
sums at each grade throughout a neighborhood of zero drift
for orders strictly below the actual moment threshold.
The first correction only uses the second derivative of
the limiting iid law.

## 1. Statement

Use the shortcut multiplier $a\ge3$ odd, notation and open
interval $I$ of Continuity. Choose a compact set $K\subset I$
and $r\ge0$ with $r<b(p)$ for all $p\in K$, where $b(p)$
is the true moment threshold of the limiting multiplicity.
For a signed measure $\mu$ on positive integers use
$$
                   \|\mu\|_r=\sum_{s\ge1}s^r|\mu(\{s\})|.
$$
Write $\mu_p$ for the law of $M_\infty$ under the iid bias
$p$ and $\mu_{n,h}$ for the law of $M_n$ under the uniform
measure on length-$n$ words of grade $h$.

There are smooth measure-valued functions $A_i(p)$ near $K$
such that for each fixed integer $d\ge0$ and $p=h/n\in K$,
$$
 \boxed{\displaystyle
   \left\|\mu_{n,h}-\sum_{i=0}^d n^{-i}A_i(p)\right\|_r
                           \ll_{K,r,d} n^{-d-1}.}                  \tag{1}
$$
The first two functions are
$$
              A_0(p)=\mu_p,\qquad
              A_1(p)=-\frac{p(1-p)}2\,\mu_p''.                    \tag{2}
$$
For $d=\lfloor\xi(\log n)^{\lambda-1}\rfloor$, with a sufficiently
small fixed $\xi>0$, we have the uniform bound
$$
   \left\|\mu_{n,h}-\sum_{i=0}^d n^{-i}A_i(p)\right\|_r
                       \ll_{K,r} \exp(-c\log^\lambda n).           \tag{3}
$$
Here $\lambda=2$, or $\lambda=2+1/9$ for $a=3$ with the
additional inputs of [Drift §5](Drift.md).

For example, if $m_{n,h}(z)$ is the multiplicity at map
constant $z$ and grade $h$, and $0\le q\le 1+r$, then
$$
 \frac{\sum_{z:\ m_{n,h}(z)>0}m_{n,h}(z)^q}{\binom nh}
    =f_q(p)-\frac{p(1-p)}{2n}f_q''(p)+O_{K,r}(n^{-2}),\qquad
       f_q(p)=\mathbb E_p M_\infty^{q-1}.                        \tag{4}
$$
Indeed a uniform word samples the maps proportionally to their
multiplicities, and $s^{q-1}\le s^r$. At $q=0$ this gives
the normalized count of distinct maps. None of (1)–(4)
requires knowing the numerical threshold $b(p)$.
For $r=0$ the whole argument can use the elementary inputs
of Tree with $\lambda=2$.

## 2. Increments and prefix weights

On the iid tape take the signed measure
$$
             D_j=\delta_{M_j}-\delta_{M_{j-1}}\quad(j\ge1)
$$
with $\delta_s$ the point mass. Uniformly on a neighborhood
of $K$, for $j\ge2$,
$$
                    \mathbb E_p\|D_j\|_r\ll e^{-c\log^\lambda j}.
                                                                    \tag{5}
$$
Indeed there is a common $r'>r$ with a uniform $r'$-moment
bound by (1) of Continuity and a finite cover. Use Hölder,
$\|D_j\|_r\le2M_\infty^r$ and vanishing of $D_j$ unless the
multiplicity changes, then apply Tree (2).

Write $Q_j$ for the prefix grade. For $j\le n$, conditioning
on grade $h=np$ multiplies the probability of each prefix
of grade $s$ by $R_{j,s}(1/n;p)$, where
$$
 R_{j,s}(z;p)=
 \frac{\prod_{i=0}^{s-1}(1-iz/p)
       \prod_{i=0}^{j-s-1}(1-iz/(1-p))}
      {\prod_{i=0}^{j-1}(1-iz)} .
$$
This is sampling without replacement divided by the iid word
probability, with a zero factor on impossible prefixes.
For small enough fixed $c_0>0$, all these functions are
analytic and uniformly bounded for $|z|\le c_0/j^2$.
In fact all factors are within $1/2$ of 1 and the sum of
their deviations from 1 in absolute value is bounded there.
Write $R^{[i]}_{j,s}(p)$ for the coefficient of $z^i$.
Cauchy's estimate and the geometric sum yield
$$
 \begin{split}
    |R^{[i]}_{j,s}(p)|&\ll(j^2/c_0)^i,\\
 \left|R_{j,s}(1/n;p)-\sum_{i=0}^{d}n^{-i}R^{[i]}_{j,s}(p)\right|
             &\ll(j^2/(c_0 n))^{d+1}
                    \qquad(j\le n^{1/3},\ n\text{ large}).
 \end{split}                                                       \tag{6}
$$
For the remaining $j\le n$, the true weight is at most
$O(\sqrt n)$ by the reciprocal of the iid grade probability,
uniformly since $K$ is compact inside $(0,1)$.

## 3. Summing the expansion

Use the functions
$$
 A_i(p)={\bf1}_{i=0}\delta_1+
        \sum_{j\ge1}\mathbb E_p\big[R^{[i]}_{j,Q_j}(p)D_j\big].
                                                                    \tag{7}
$$
For fixed $i$ the series and all its fixed-order derivatives
converge locally uniformly in the stated norm. Indeed (6)
holds also in a small complex neighborhood of $p$ for the
coefficient bounds, by the same product argument. Thus each
fixed derivative on the coefficient costs at most another
constant factor after taking a slightly smaller neighborhood.
Differentiating the length-$j$ probability of a word a fixed
number of times costs a polynomial in $j$ relative to the
real probability. Bound the resulting series using (5).

Telescoping gives $A_0(p)=\mu_p$. For $i=1$, writing
$w=p^s(1-p)^{j-s}$, direct expansion gives
$$
        2 R^{[1]}_{j,s}
           =j(j-1)-s(s-1)/p-(j-s)(j-s-1)/(1-p)
           =-p(1-p)w''/w .
$$
This gives (2) by termwise differentiation of $A_0$.

For the finite bridge, telescope instead to obtain
$$
   \mu_{n,h}
      =\delta_1+\sum_{j=1}^n
                \mathbb E_p\big[R_{j,Q_j}(1/n;p)D_j\big].
$$
For $j\le n^{1/3}$ the total error after replacement by the
first $d+1$ terms is bounded by (5)–(6) by
$$
 n^{-d-1}\,C\sum_{j\ge1}
            (j^2/c_0)^{d+1} e^{-c\log^\lambda j}.
                                                                    \tag{8}
$$
For fixed $d$ this suffices on those terms. For
$j>n^{1/3}$ both the true bridge tail and the tail of (7)
in the weighted sum are $O(\exp(-c'\log^\lambda n))$ by (5)
and the polynomial bounds above. This proves (1).

To allow the growing $d$ of (3), note that (8) is at most
$$
      n^{-d-1}\exp\!\big(C_2(d+1)^{\lambda/(\lambda-1)}\big)
$$
by bounding $(d+1)(2x-\log c_0)-c x^\lambda/2$ on $x\ge0$
and summing the remaining $\exp(-c\log^\lambda j/2)$.
Choosing $\xi$ small enough gives the bound in (3).
In the tail $j>n^{1/3}$ we have
$d(2\log j-\log c_0)\le(c/2)\log^\lambda j$ for small
enough $\xi$ and large $n$. Thus (6) still leaves the tail
of the required size, proving (3).

**Scope.** These expansions concern multiplicities under a
uniform choice at the prescribed grade. The proof gives no
individual bound of this size on exceptional fibers.
