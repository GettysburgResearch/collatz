# Stability of moment bounds under a change of bias

**Explore · PROPOSED.** Here [Tree](Tree.md) admits an
improvement using only the elementary $\lambda=2$ exclusion of
[Drift](Drift.md). It suffices to control a slightly higher
moment on blocks of **one finite size**. In particular the
true moment threshold is lower semicontinuous and is continuous
at zero drift. For the identification at zero drift we use
[Threshold §1][th] with its pressure dependencies.

## 1. Statements

In the notation of Tree, for the fixed odd multiplier $a\ge3$
and parity bias $p$ let
$$
                 b(p)=\sup\{b>0:\mathbb E_p M_\infty^b<\infty\}.
$$
Write $I$ for an open interval about $\alpha=1/\log_2 a$ as
in Tree. Thus $b$ is positive on $I$, and by shrinking $I$
we may assume $H(p)<p\log a$ there, with $H$ binary entropy
in nats. Throughout $I$ we have
$$
 0<r<b(p_0)
 \quad\Longrightarrow\quad
  \sup_{p\in I:\ |p-p_0|<\eta}\mathbb E_p M_\infty^r<\infty
                         \quad\text{for some }\eta>0.            \tag{1}
$$
In particular $b$ is lower semicontinuous. For these same $r$,
$\mathbb E_p M_\infty^r$ is continuous at $p_0$.

Writing $q(p)>1$ for the unique such solution of
$$
               (ap)^{1/q}/a+(1-p)^{1/q}=1,
$$
we get
$$
             \boxed{\displaystyle
              \lim_{p\to\alpha}b(p)=b(\alpha)=q(\alpha)-1.}      \tag{2}
$$
Indeed the upper bound $b(p)\le q(p)-1$ throughout $I$
is the elementary lower tail argument of [Threshold §2][th].
The strict convexity in $1/q$ there gives a simple root and
local continuity. The matching lower bound at $\alpha$ is
[Threshold §3][th]. Now use (1).

For the continuity of the moment itself take $r<r'<b(p_0)$
and use (1) with $r'$. Truncating the moment to $M_n$ makes
a uniformly vanishing error near $p_0$, by Hölder and
[Tree (2)](Tree.md). At each fixed $n$ it is a polynomial
in the bias.

## 2. A short grade description

Use the dyadic tree of [Tree §3](Tree.md), with the good
sets of Drift chosen for the current bias $p$.
For a local word $W$ of length $m$ let $L(W)$ be the greatest
prefix length at which it fails the Drift §3 good-word condition.
Set $L=0$ if none, and regard all sufficiently short prefixes
as bad where needed. The iid estimates give
$$
      \Pr_p(L(W)\ge t)\ll\exp(-c\log^2 t)\quad(t\ge2).
$$
Consequently $1+L$ has moments of every finite order uniformly
in $m$ and $p\in I$, using the uniform version of Drift.

At a leaf the whole fiber and the letters following the leaf
are already known to the decoder. Among members of this fiber
with this suffix, select a leaf word $W_*$ minimizing $L$, with
a deterministic tie rule. The true leaf $W$ and $W_*$ agree
after $L(W)$ letters. Otherwise truncate at their last differing
letter. These two leaf prefixes are good by minimality and
the definition of $L$. They have equal numerators modulo
$a$ to the lesser grade power by cancellation as in
[Tree §2](Tree.md), contradicting the exclusion in Drift.
In particular
$$
                      |Q_m(W)-Q_m(W_*)|\le L(W).
$$

Assign the grade difference $z=Q_m(W)-Q_m(W_*)$ weight
$c_0(1+|z|)^{-2}$, summing to one over $z\in\mathbb Z$.
With the leaf grade known, its local map is known too.
Indeed all compatible words with that grade have equal
numerators modulo $a^{Q_m(W)}$, by the same suffix
cancellation and projection. The map constant satisfies
$2^m z_W\equiv B(W)\bmod a^{Q_m(W)}$ and
$0\le z_W<a^{Q_m(W)}$ by [Zero drift §2][zero].
Now assign uniform weight to the local map fiber.
This leaf description has negative log weight at most
$$
        A(W)=-\log c_0+2\log(1+L(W))+\log M_m(W).               \tag{3}
$$
Even though $W_*$ depends on the outside data, (3) is
a function of the leaf alone.

## 3. Summing the weighted trees

Choose $r<r_1<r_2<b(p_0)$. Put
$C_0=2\mathbb E_{p_0} M_\infty^{r_2}$. For **any one fixed**
$j=J$ and $m=2^J$, finite continuity gives a neighborhood
of $p_0$ where
$$
                     \mathbb E_p M_m^{r_2}\le C_0.
$$
By Hölder and (3),
$$
                      \mathbb E_p e^{r_1 A(W)}\le C_1           \tag{4}
$$
in that neighborhood, with $C_1$ independent of $J$.
We will choose $J$ first using $C_1$ and then take the
resulting neighborhood.

Use the notation $\mathcal T,\pi,K,Z$ of Tree §§3–4.
For a word of length $n=2^d>2^J$, define
$$
            D=-\log\pi(\mathcal T)
                  +\sum_{\text{leaves }W} A(W).
$$
Then within any one fiber $\sum_w e^{-D(w)}\le1$.
Indeed for each tree the successive conditional leaf
weights sum to at most one, allowing incompatible choices
to be discarded. The known suffix for the next leaf is
determined by previous choices and the tree as in Tree §3.
Finally the tree weights sum to one. By convexity of
$x\mapsto x^{-r}$, conditional uniformity in each fiber gives
$$
                   \mathbb E_p M_n^r\le\mathbb E_p e^{rD}.
                                                                    \tag{5}
$$

For a fixed tree $\mathcal T$, the $K+1$ leaves are prescribed
disjoint intervals. By Hölder, its contribution to the right
of (5) is at most
$$
   \pi(\mathcal T)^{-r}
         \Pr_p(\mathcal T)^{1-r/r_1}
                   C_1^{(K+1)r/r_1}.                            \tag{6}
$$
Here (4) applies independently on the disjoint leaves under
the unconditioned law. As shown in Tree §4, we have
$-\log\pi(\mathcal T)\le C(1+Z)$, $K\ll Z$, and
$\Pr_p(\mathcal T)\le\exp(-C_2 Z)$ for **any** fixed $C_2$
by taking the bottom level $J$ large enough. Choose $C_2$
so that (6) is at most a constant times $\pi(\mathcal T)$.
This is possible since $r/r_1<1$, and the choice uses only
the uniform constants and $C_1$. Summation proves (1) by
monotonicity in $n$.

## 4. Smoothness below the threshold

As another consequence, $(p,r)\mapsto\mathbb E_p M_\infty^r$
is smooth for $p\in I$ and $0<r<b(p)$. Indeed about any such
point use (1) at a strictly larger moment and a small compact
rectangle with $r$ below that moment throughout. Write the
expectation as 1 plus the sum of expected increments of $M_j^r$.
Any fixed number of $p$ derivatives on a length-$j$ cylinder
weight costs $O((1+j)^C)$ relative to that weight, by direct
differentiation away from the endpoints of the bias interval.
Each $r$ derivative adds a log multiplicity factor bounded by
$j\log2$ and preserves vanishing on unchanged words.
By Hölder, (1) and Tree (2), every differentiated term of
any fixed order is bounded uniformly by
$O((1+j)^C\exp(-c\log^2 j))$ for large $j$.
The series and all its derivatives converge locally uniformly.

**Boundary.** The elementary part gives openness of moment
bounds strictly below the actual threshold. Identification of
the threshold at $\alpha$ in (2) uses [Threshold][th].
This does not identify $b(p)$ for all $p\in I$ or prove its
continuity at arbitrary biases.

[th]: ../fibers/Threshold.md
[zero]: ../fibers/ZeroDrift.md
