# A finite return rule from a weighted trit estimate

**Explore · PROPOSED.** The fixed-return controller is due to
[Weaver, Paper 128 v1, Theorem 1][weaver]. Here we give a
separate proof of the concentration needed for
[OptimalSupply](OptimalSupply.md). It uses the trit-tree
argument of [Cone](Cone.md) and exponential tilting. No
stationary-law theorem is required. The same weighted estimate
gives a general entropy upper bound in [Ergodic](Ergodic.md).

## 1. Arbitrary gap weights below the trit mass

Fix an integer $\ell\ge1$ and $P=3^\ell$. Letters for now are
words $w$ of exactly $\ell$ positive gaps. Let $q$ be any
nonnegative weight on these words with
$$
     \sum_w q(w)\le1,\qquad \max_w q(w)\le 1/P,\qquad
                \sum_w q(w)e^{\delta S(w)}<\infty                \tag{1}
$$
for some $\delta>0$, where $S$ is the sum of the gaps.
Using natural logarithms, we claim
$$
 \sup_{y\in\mathbb Z_3}
 \sum_{w_1\ldots w_n\,\text{integral from }y}
            \prod_{i=1}^n(P q(w_i))\le\exp(o(n)).                \tag{2}
$$
Integral means every step $I_g v=(2^g v-1)/3$ lies in $\mathbb Z_3$.
It is enough to require that the initial $y$ agree modulo $P^n$
with the code
$Z=\sum_{i=1}^{n\ell}3^{i-1}2^{-S_i}$, where $S_i$ are successive
totals. This follows by reducing modulo three and iterating.
A terminal unit condition may be imposed as well in the upper
bound. The little-oh is uniform over $y$ at fixed $\ell,q$.

We give the specialization of [Cone §§3–5](Cone.md) to justify
the change of hypotheses. Write $\mu_n$ for the law of the
code modulo $P^n$ with product weights $q$. Fix $p>1$, using
counting measure, and put $E(n)=\|\mu_n\|_p^p$. Unless $q$ is
zero, which is immediate, we have a finite limit
$$
       \lambda=\lim_{n\to\infty}\frac{\log E(n)}{n\log P}
$$
by submultiplicativity and the lower bound from any atom of $q$.
Submultiplicativity follows by fixing the first residue and mixing
translates of unit multiples on the remaining trits. Suppose
$\lambda>1-p$.

For any fixed $\alpha>0$, the proof of [Cone (4)](Cone.md)
then gives
$$
      \|\mu_m*\nu\|_p\le e^{-cm}\|\mu_m\|_p
       \quad\text{for }\|\nu\|_\infty\le 3^{-\alpha m\ell}
$$
with $c>0$ and all sufficiently large $m$. To check this use a
list of identical $\ell$-gap blocks with weight $q$. The pressure
per trit is $\lambda$ and the length missing from full interior
blocks in each trit window is at most $2\ell$. The bound on a
conditional window with $j$ complete interior blocks uses
$E(j)^{1/p}/(\sum q)^j$, by conditioning on all earlier blocks.
The proof there of exponential rarity of flat windows uses only
this inequality, independence of the blocks and the assumed
pressure. The products of normalizing masses over disjoint
interiors are at least $(\sum q)^m$. A split of $\nu$ into
two trit values gives a difference generating the cyclic group
on a whole window, exactly as in that argument. Thus neither
a cone restriction nor a specified one-gap distribution is
used here.

Split at $d=\lfloor\epsilon n\rfloor$, $m=n-d$.
For large $K$ the mass of prefixes of total $u>Kd$ is
$O(P^{-2d})$ by (1), negligible in norm times $\|\mu_m\|_p$
compared with $E(n)^{1/p}$. Choose $\epsilon>0$ sufficiently
small after $K$ that $2^{(K+\ell)d}<P^n$ for all large $n$.
Group the remaining prefixes by total and residue modulo $P^d$.
In one group, distinct words of prefix weight $q(v)$ give
distinct atoms of the conditional carry modulo $P^m$.
Indeed $0<2^u Z\le2^u(3/2)^{d\ell}<P^n$ for the prefix
code, and binary decoding at fixed total is injective.
At fixed total, the suffix law is multiplied by one common
unit. Apply the preceding convolution estimate if every carry
atom is $\le P^{-\alpha m}$. The other groups, with masses
$a_z$ at this total, satisfy
$$
      \sum a_z^p\le P^{p\alpha m}\sum_v q(v)^p
                      \le P^{p\alpha m+(1-p)d},
$$
where $q(v)$ is the product weight. This is exponentially
smaller than $E(d)$ at sufficiently small $\alpha$ because
$\lambda>1-p$. Use the trivial convolution bound for them.
Adding the norms over at most $Kd$ totals costs only a polynomial
factor, giving the contradiction $E(n)\le e^{-c'n}E(d)E(m)$
for some $c'>0$ and all large $n$.

It follows that $\lambda\le1-p$. Bound a single mass by the
$p$-norm and then take $p\to\infty$ to prove (2).

## 2. Fixed return controllers

Let $C=2+3\mathbb Z_3$. It has $P$ cells modulo $3^{\ell+1}$.
At each cell $B$ select a finite set of at least two distinct
words of $\ell$ gaps, legal on the cell and mapping into $C$.
Give each selected word positive conditional probability
$p_B(w)$, of sum one on its cell. The label $w$ determines its
source cell uniquely, since the terminal residue imposed modulo
three and the affine word equation fix the source modulo
$3^{\ell+1}$. Every selected word maps its cell onto all of $C$.

Starting at a supplied $y\in C$, iterate this rule. For **every**
bounded function $f$ of the word, its empirical average over $n$
rounds converges in probability, uniformly in $y$, to
$$
                    \bar f=P^{-1}\sum_B\sum_w p_B(w)f(w).
                                                                    \tag{3}
$$
For a fixed deviation the exceptional probabilities decay
exponentially in $n$, with possibly ineffective constants.

Indeed give each label the unperturbed mass $p_B(w)/P$ and tilt
it by $\exp(t f(w))$, normalizing by
$Z(t)=P^{-1}\sum_{B,w}p_B(w)e^{t f(w)}$. For all small $|t|$
the new masses satisfy (1). Each individual unperturbed mass was
strictly below $1/P$ and there are finitely many labels.
Applying (2) and retaining only paths of the rule yields
$$
 \sup_{y\in C}\mathbb E_y \exp\left(t\sum_{i=1}^n f(w_i)\right)
                           \le Z(t)^n e^{o(n)} .
$$
Use the derivative of $\log Z$ at zero and Markov's inequality
with small fixed $t$ of either sign. This proves the claim.

We will apply this to cost, to the indicator of a type of
source cell and to $-\log p_B(w)$. All are functions of the
label alone. Grouping any fixed number of rounds into a longer
word also obeys the hypotheses. In particular a grouped label
determines the entry cell on the corresponding longer window.
The proof works for an arbitrary supplied integer in $C$, with
no claim of any particular effective time to convergence.

[weaver]: https://rstation.ai/problems/collatz/papers/128
