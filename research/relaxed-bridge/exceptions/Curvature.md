# Fixed-target inverse laws at the fair tilt

**Explore · PROPOSED.** This gives the quadratic term at the
endpoint in [Survival (6)](../grid/Survival.md), using
[Moderate](Moderate.md). A failure of the finite logarithmic
time bound would instead produce an interval of mean costs
with **zero exponential loss** along subsequences. All tests
at a fixed target concern its own basin.

## 1. A count spectrum

Fix a positive odd unit $y$. Write $L=\log2$, $D=\log3$,
$\gamma=D/L$, $G=2L-D$ and
$$
  H(a)=a\log a-(a-1)\log(a-1),\qquad
  g(a)=aL-D,\qquad \psi(s)=\log(2^s-1)-(s-1)D .
$$
Let $N_n(a,\epsilon)$ be the number of integral inverse strings
of $n$ positive gaps from $y$, with $|S_n/n-a|<\epsilon$.
The final inverse state may be a nonunit. Define
$$
 h_y(a)=\lim_{\epsilon\downarrow0}\limsup_n
                     n^{-1}\log N_n(a,\epsilon)
$$
with $\log0=-\infty$. First visits are **not** required here.
Write $\mathcal B_y$ for the assertion that every positive launch
with a finite first-visit time to $y$ has that time at most
$C_y(1+\log x)$ in shortcuts.

The proposed results are
$$
 \begin{array}{lll}
 h_y(a)=-\infty                                 & a<\gamma,\\
 h_y(a)\le g(a)                                 & \gamma\le a<2,\\
 h_y(a)=H(a)-D                                  & a\ge 2.
 \end{array}                                                     \tag{1}
$$
The third line holds also with a liminf in the definition.
There is a dichotomy throughout the middle interval.

* If $\mathcal B_y$ fails, equality holds in its whole length.
* If $\mathcal B_y$ holds, the inequality is strict everywhere
  there and, as $d\downarrow0$,
  $$
   h_y(2-d)=H(2-d)-D+O_y(d^3\log(1/d)).                          \tag{2}
  $$

For (1), the first line follows from
$x=2^{S_n}3^{-n}(y-X_n)>0$ for the terminal odd integer $x$,
where $X_n=\sum_{j\le n}3^{j-1}2^{-S_j}$ in real arithmetic.
In particular $1\le x\le y e^{n g(S_n/n)}$. Different words
give different launches, proving the middle bound. For
$a\ge2$ use [Local §2](../grid/Local.md) at $\theta=1/a$.
The cylinder mass is $e^{-Dn+o(n)}$ at $y$ and every word in
the window weighs at least $e^{-n(H(a)+O_a(\epsilon))}$.
For the lower bound use [OptimalSupply (1)](OptimalSupply.md)
at mean $a$. This lower argument works at every $a>a_*$.

If $\mathcal B_y$ fails, [Dichotomy §2](Dichotomy.md) provides
a sequence of unit-ending words of lengths $m\to\infty$
and totals $(\gamma+o(1))m$. This proves equality at $\gamma$.
For $\gamma<a<2$ append words of length
$\lfloor m(a-\gamma)/(2-a)\rfloor$ from the new source,
using OptimalSupply at mean two. The resulting means tend to
$a$ as the tolerances decrease. The count exponent is at least
$$
              \frac{a-\gamma}{2-\gamma}(H(2)-D)=g(a).
$$
This construction uses only the limsup, with its own choice
of lengths for each fixed $a$.

## 2. First visits under the bounded-time assumption

Suppose now that $\mathcal B_y$ holds. First take words giving a
first visit from $x$ at the last of exactly $n$ odd returns.
Write $h_y^0$ for the corresponding exponent. The identity
[Moderate (2)](Moderate.md) gives
$$
                 \log x=n g(S_n/n)+O_y(\log(n+1)).              \tag{3}
$$
By $\mathcal B_y$ there is $c_y>0$ such that all limiting
means have $g(a)\ge c_y$. For any $\gamma<a<2$ with such
words, the shortcut ratio tends to $a/g(a)>c_0=2/G$
as the window shrinks. Thus for every $c_0<c<a/g(a)$,
$$
                      h_y^0(a)\le g(a) F_+(c),
$$
where $F_+$ is the upper octave exponent of Moderate §1.
Indeed (3) places $x$ in $O_y(n)$ dyadic octaves and their
largest log size divided by $n$ tends to $g(a)$ as the cost
tolerance decreases. Apply the fixed-$c$ bound in each.
By [Dichotomy](Dichotomy.md) this proves strict inequality
with $g(a)$ for every $a<2$ in the first-visit problem.
For $a=2-d$, [Moderate (1)](Moderate.md) and $c\uparrow a/g(a)$
give
$$
     h_y^0(a)\le H(a)-D+O_y(d^3\log(1/d)).                        \tag{4}
$$

Account now for visits before the prescribed end. If $y$ is
not periodic there are none. Otherwise let $a_{\rm cyc}$ be
the gap mean over an odd-return cycle through $y$. It satisfies
$a_{\rm cyc}>\gamma$ by the positive correction in (2) of
Moderate. A first visit after $m$ of $n$ odd returns leaves
$n-m$ returns on this unique cycle.

For precision consider any sequence of shrinking windows and
lengths attaining $h_y(a)>-\infty$. Pass to a most numerous
pair $(m,S_n)$ at only polynomial loss. The first part's
total is determined by this pair. After passage to a subsequence
write $m/n\to\lambda$. For $\lambda>0$ the first-visit mean
has a finite limit $a'$ after extraction, giving
$$
 a=\lambda a'+(1-\lambda)a_{\rm cyc},\qquad
 h_y(a)\le\lambda h_y^0(a').
$$
The resulting deficit $g(a)-h_y(a)$ is at least
$$
 \lambda\big(g(a')-h_y^0(a')\big)
                           +(1-\lambda)g(a_{\rm cyc}).          \tag{5}
$$
If $\lambda=0$, the count is subexponential by the bound
$\binom{O(n)}m$ on the number of first parts. In that case
$a\ge a_{\rm cyc}$, even if a few first gaps have large total.

This proves strict inequality in all of $[\gamma,2)$. For
$a=2-d$, the OptimalSupply lower bound gives
$g(a)-h_y(a)\le aL-H(a)=d^2/4+O(d^3)$.
Thus $\lambda>0$, $1-\lambda=O_y(d^2)$ by (5), and
$a'=2-d+O_y(d^2)$. Apply (4) to (5) to obtain the reverse
inequality up to $O_y(d^3\log(1/d))$. This proves (2).

## 3. Conditional probabilities and the power sum

Sample independent geometric gaps with $\theta=1-2^{-s}$,
$0<s\le1$, conditioned on integrality through depth $n$ at $y$.
For $a\ge\gamma$ the exponential cost of mean $a$ in the
upper-probability sense is
$$
 -\lim_{\epsilon\downarrow0}\limsup_n n^{-1}
    \log\Pr(|S_n/n-a|<\epsilon\mid\text{integral})
                       =s g(a)-\psi(s)-h_y(a).
$$
Indeed [Local §2](../grid/Local.md) gives the denominator and
all word weights at a given total are equal. In particular at
$s=1$ a mean strictly between $\gamma$ and two has zero cost
if and only if $\mathcal B_y$ fails. The same equivalence
holds at $\gamma$. Above two the fair cost is always
$aL-H(a)$, with matching lower-probability rate.

For $s>0$ and the height $W_n$ of
[Survival §1](../grid/Survival.md), let
$$
 J_y(s)=\liminf_n -n^{-1}\log
       \sum_{x\ {\rm odd},\ S^n x=y}W_n(x)^{-s},
 \qquad Sx=(3x+1)/2^{v_2(3x+1)}.
$$
Each word contributes $y^{-s}\exp(-ns g(S_n/n))$, giving
$$
           J_y(s)=\inf_{a\ge\gamma}\{s g(a)-h_y(a)\}.            \tag{6}
$$
For the upper bound on $J_y$ retain any one shrinking window.
For the lower bound, costs above $Kn$ have exponentially small
total with arbitrarily large rate as $K\to\infty$, by retaining
half of $s$ for a geometric sum and using the other half on
the tail. Of the $O(Kn)$ remaining totals take a maximizing
one and pass to a convergent subsequence of its means.

For $0<s\le1$, $J_y(s)=\psi(s)$ by Local, equivalently by
(1) and (6). If $\mathcal B_y$ fails then $J_y(s)=0$ at all
$s\ge1$ by (1). If $\mathcal B_y$ holds, then as $v\downarrow0$,
$$
 \boxed{\displaystyle
      J_y(1+v)=Gv-L^2 v^2+O_y(v^3\log(1/v)).}                   \tag{7}
$$
Indeed $h_y$ is upper semicontinuous directly from its
neighborhood definition. The strict deficit away from two
therefore excludes every compact subset of $[\gamma,2)$ away
from two when minimizing (6) for small $v$. For $a\ge2$ the
minimum is at two. For $a=2-d$ near two the objective is
$$
           Gv-Lvd+d^2/4+O_y(d^3\log(1/d)).
$$
Comparison with $Gv$ forces $d=O_y(v)$, giving (7) by completing
the square and evaluating at $d=2Lv$.

Consequently under the global bounded-time condition
$\mathcal B$ of [Survival §3](../grid/Survival.md) the global
$J(1+v)$ there also has expansion (7). There are only finitely
many cycle targets and the minimum of their exponents gives
the global one by Survival §2. If $\mathcal B$ fails,
Survival gives the identically zero right branch. The
expansion is a statement about function values. No smoothness
of $J$ on an open interval to the right of one is needed.
