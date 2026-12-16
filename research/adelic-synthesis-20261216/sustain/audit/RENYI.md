# All Rényi orders of the ternary Syracuse law

**PROPOSED.** With independent identically distributed positive
gaps of law $p$, assume $\sum_a p_a 2^{ca}<\infty$ for some
$c>0$. For $1\le v\le\infty$ write $H_v$ for Rényi entropy,
in bits. Let $A_j$ be the sum of the first j gaps and $\mu_n$
the law of
$$
          Z_n=\sum_{j=1}^n 3^{j-1}2^{-A_j}\pmod{3^n}.
$$
Then for **every** such v
$$
   \boxed{\qquad
   \lim_{n\to\infty}\frac{H_v(\mu_n)}n
       =\min(\log_2 3,H_v(p)).\qquad}                          \tag{1}
$$
The proof uses the integer numerator, its binary orders and
translation on finite ternary groups. The main point is that
at finite $v>1$ one can change the law on whole histories to
study a large moment. A surplus of entropy invisible in the
first n trits must then show up later. The only way it could
cost nothing is for long blocks of tail trits to be uniform.

At order one for geometric gaps, see the result of Leen cited
in [Weaver 135](https://rstation.ai/problems/collatz/papers/135/v1).
For related higher moments see
[Weaver 9](https://rstation.ai/problems/collatz/papers/9)
and [Pressure](../dual/PRESSURE.md). The form of (1) parallels
the real exponential-separation theorem discussed in
[Shmerkin's survey](https://arxiv.org/abs/1907.07121).
We give the whole trit argument below. The result concerns
exponential rates. It does not give a multiplicative constant,
a density, or a bound excluding a single escaping launch.

## 1. Variational formula and the limit

All logs are to base two. Fix $1<v<\infty$, put $b=v/(v-1)$,
write H for Shannon entropy and D for relative entropy. For a
reference probability $P$ define
$$
 \mathcal F_P(Q)=H(Q)+bD(Q\Vert P)
     = H_v(P)+(b-1)D(Q\Vert P^{[v]}),\qquad
 P^{[v]}(x)=\frac{P(x)^v}{\sum_y P(y)^v}.
                                                                    \tag{2}
$$
Here $H_v(P)=(1-v)^{-1}\log\sum_y P(y)^v$. Formula (2)
follows by expansion. In particular $\mathcal F_P$ is convex
in Q, dominates H and has minimum $H_v(P)$. All countable laws
used in (2) below have finite entropy and finite cross entropy
with respect to their indicated reference.

Put $t_j=H_v(\mu_j)$ with $t_0=0$. Conditional on the first r
trits under $\mu_{r+s}$, the next s trits have a law which is
a mixture of permutations of $\mu_s$. Indeed conditioning further
on the r gaps leaves a translate of the remaining independent
sum multiplied by the unit $2^{-A_r}$. Thus each such conditional
law has Rényi entropy at least $t_s$, by convexity of the sum
of v-th powers. Consequently $t_{r+s}\ge t_r+t_s$. Also
$t_j\le j\min(\log 3,H_v(p))$, by the number of trits and by
taking a function of the gaps. Hence $t_j/j$ converges to its
supremum $\tau$.

Suppose for a contradiction that
$$
        \tau<\log 3,\qquad \Delta:=H_v(p)-\tau>0.                \tag{3}
$$
Take $m=An$ for a fixed large integer A to be chosen. All
little-oh terms are for $n\to\infty$ with A fixed.

## 2. The law for a large moment

Under the reference law take a word W of n gaps of law
$P=p^{\otimes n}$, and independently $Y$ of law $\mu_m$. Put
$$
 K=A_n,\quad B(W)=\sum_{j=1}^n3^{j-1}2^{K-A_j},\qquad
 Z=2^{-K}(B(W)+3^nY)\pmod{3^{n+m}},\qquad C=Z\bmod 3^n.
$$
Thus Z has law $\mu_{n+m}$ and C is determined by W.
**Change the law of Z to $\mu_{n+m}^{[v]}$ and keep the conditional
law of $(W,Y)$ given Z unchanged.** In what follows all entropies
and information are taken under the changed law. Write
$D(W\Vert P)$ for the relative entropy of its W marginal, and
$\mathbb E\mathcal F_{\mu_m}(Y\mid W)$ for the mean of (2) over
conditional laws. The change of law uses a bounded likelihood
ratio for each fixed n, so the finiteness assertions in §1
follow from the exponential moment and the finite trit spaces.

The relative entropy of $(W,Y)$ from the reference product is
exactly the relative entropy of Z. Given W, the map from Y to Z
is injective. By the entropy chain rule,
$$
 t_{n+m}
    =H(C)+bD(W\Vert P)
            +\mathbb E\mathcal F_{\mu_m}(Y\mid W)+I(W;Z\mid C).
                                                               \tag{4}
$$
The first two terms together are at least $t_n$ by projecting
W onto C and using (2). The third is at least $t_m$. Their
combined slack and the last term therefore sum to
$t_{n+m}-t_n-t_m=o(n)$. In particular
$$
 \begin{gathered}
 H(C)+bD(W\Vert P)=n\tau+o(n),\\
 \mathbb E\mathcal F_{\mu_m}(Y\mid W)=m\tau+o(n),\\
             I(W;Z\mid C)+I(W;Y)=o(n).
 \end{gathered}                                                  \tag{5}
$$
For the last assertion use also
$\mathbb E\mathcal F_{\mu_m}(Y\mid W)
 =\mathcal F_{\mu_m}(Y)+(b-1)I(W;Y)$.

Applying (2) directly to W and subtracting the first line of
(5) shows that
$$
                        H(W\mid C)\ge \Delta n-o(n).             \tag{6}
$$
This is the surplus from (3).

## 3. Revealing the surplus at finer trits

We have $\mathbb E K\le C_0 n$ for all large n, with $C_0$
independent of A. Indeed
$$
     c\mathbb E K\le D(W\Vert P)+n\log\sum_a p_a2^{ca}
$$
by comparison with the exponentially tilted product, and (5)
bounds D independently of A up to $o(n)$. In particular
$H(K)=O(\log n)$ by comparison to a geometric law of mean
$1+C_0 n$.

Let $L=(C,K)$, taking ordinary least nonnegative representatives
for C and Z. On the group $\mathbb Z/3^m$ put
$$
 U=\frac{B(W)-2^K C}{3^n},\qquad
              V=2^K\frac{Z-C}{3^n}=U+Y .
$$
For $K\le An$, the triple $(C,K,U)$ determines W. In fact it
determines $B(W)\bmod 3^{n+m}$, and $0<B(W)<2^K 3^n<3^{n+m}$.
In the integer numerator, the last term $3^{n-1}$ is known.
Subtract it, read the exact binary order of the next term,
subtract, and continue. These orders are strictly increasing
in the reverse order of the terms and recover all $A_j$.

At any larger K there are at most $\binom{K-1}{n-1}\le(eK/n)^n$
words. Thus
$$
 H(W\mid L,U)\le n\mathbb E[\mathbf1_{K>An}\log(eK/n)]
                     \le C_0 n\,\log(eA)/A,
$$
where e is the base of the natural logarithm. Choose A so this
is at most $\Delta n/4$. Then by (5)–(6), for large n,
$$
 H(U\mid L)\ge \Delta n/2,\qquad
                    I(U;V\mid L)+I(U;Y\mid L)=o(n).            \tag{7}
$$
Indeed U and L are functions of W. The first information is at
most $I(W;Z\mid C)$ since, given L, V is a function of Z, and
the second is at most $I(W;Y)$.

## 4. A block cannot both absorb a translation and be cheap

Fix an integer $d\ge1$. Read the trits of $U,Y,V$ from the
units digit upwards, indexing from zero. At $0\le i\le m-d$
use the subscript i for the **d-trit block** starting at i,
and $<i$ for all earlier digits. Set
$$
                  L_i=(L,U_{<i},Y_{<i}).
$$
Given $L_i$, $V_i=U_i+Y_i$ modulo $3^d$ plus a fixed carry.

For a particular value $l$ of $L_i$ define the following numbers
under the conditional law at l,
$$
 h_i(l)=H(U_i\bmod 3),\qquad
 j_i(l)=I(U_i;Y_i)+I(U_i;V_i),\qquad
 f_i(l)=\mathcal F_{P_{i,l}}(Y_i),
$$
where $P_{i,l}$ is the **reference** law of the block of Y given
the indicated earlier Y trits under $\mu_m$. By §1 and (2),
$f_i(l)\ge t_d$ and $f_i(l)\ge H(Y_i)$ for that conditional law.

We claim, with $\delta=\Delta/(2A)>0$,
$$
 \begin{aligned}
        \sum_i\mathbb E h_i(L_i)&\ge \delta m-o(m),\\
        \sum_i\mathbb E j_i(L_i)&=o(m),\\
        \sum_i\mathbb E(f_i(L_i)-t_d)
             &\le dm(\tau-t_d/d)+o(m).
 \end{aligned}                                                   \tag{8}
$$
For the first line condition each next U digit additionally on
all of Y. The sum is at least $H(U\mid L,Y)-d\log 3$, so use (7).

For the second line group the starts by their residue modulo d.
For each residue these blocks are disjoint. Complete them to a
partition by shorter end pieces. By the chain rule the sum of
$\mathbb E I(U_i;Y_i)$ with the indicated conditioning is at
most $I(U;Y\mid L)$ on that partition. Indeed the i-th summand
in the latter compares the entropy of $Y_i$ given $(L,Y_{<i})$
with its entropy given $(L,Y_{<i},U)$. Inserting first $U_{<i}$
and then $U_i$ gives the needed bound. The same argument works
with V in place of Y since $(U_{<i},V_{<i})$ determines and is
determined by $(U_{<i},Y_{<i})$. Sum over d residues and use (7).

For the third line apply the chain rules for entropy and relative
entropy to $\mathbb E\mathcal F_{\mu_m}(Y\mid W)$ on one such
partition. At each full block the conditioning used is
$(W,Y_{<i})$. By convexity in (2), coarsening this to $L_i$ can
only lower the expected cost. The two end costs are nonnegative.
There are $m/d+O(1)$ full blocks on this partition. Subtract
$t_d$ per block, sum over d residues and use (5).

For any $\epsilon>0$, at fixed d there is $\eta>0$ such that
$$
 h_i(l)\ge\epsilon,\quad j_i(l)\le\eta
       \quad\Longrightarrow\quad
             H(Y_i)\ge d(\log 3+\tau)/2                         \tag{9}
$$
under this conditioning. To prove it first take $j_i(l)=0$.
Then $U_i$ is independent both of $Y_i$ and of their sum.
So translating the law of $Y_i$ by any element of the support
of $U_i$ gives the same law. Two such elements differ by a unit,
which generates the entire cyclic group. Thus $Y_i$ is uniform.
Now use compactness of the set of joint laws on this fixed pair
of finite groups and continuity of entropy and mutual information.
The carry does not change the information.

Take $\epsilon=\delta/2$. The first line of (8) and
$h_i\le\log 3$ give a total weight at least
$\delta m/(3\log 3)$ of blocks meeting the entropy requirement for
large m. For each fixed d the second line loses only $o(m)$ of
this weight to $j_i>\eta$. On every remaining block (9) gives
$$
             f_i-t_d\ge d(\log 3-\tau)/2 .
$$
This contradicts the third line of (8), by first choosing d
so large that $\tau-t_d/d$ is sufficiently small and then
taking n large. This proves (1) for $1<v<\infty$.

For $v=1$ use $H_1\ge H_v$ as $v\downarrow1$ and the two
elementary upper bounds of §1. For $v=\infty$ use
$H_\infty\ge (1-1/v)H_v$ as $v\to\infty$ and the same upper
bounds. Here $H_\infty(P)=-\log\max_x P(x)$.

## 5. Specializations

For $p_a=(1-t)t^{a-1}$, $0<t<1$, (1) reads
$$
 \lim_{n\to\infty}\left(\sum_z\mu_n(z)^v\right)^{1/n}
    =\max\left(3^{1-v},\frac{(1-t)^v}{1-t^v}\right)
                                  \qquad (1<v<\infty).
$$
Under this change of weights every word of n gaps with total
excess k has the same mass $(1-t)^n t^k$. Thus the ordinary
history series of [Excess](EXCESS.md) satisfies
$$
 \boxed{\qquad
 \lim_{n\to\infty}(\sup_z A_n(z,t))^{1/n}
                        =\max\left(1,\frac1{3(1-t)}\right).
 \qquad}                                                       \tag{10}
$$
At $t=2/3$ this gives subexponential growth uniformly over
**all** trit rows. With [Tower (5)](TOWER.md) the quotient law
$(1-t)^n\mathcal L_n(\cdot,t)$ has the same rates in (1), for
all orders. Indeed it is an average of permutations containing
the original with weight $1-t$, which gives constant-factor
comparisons for every order above one. For order one the entropy
of the averaging index itself is bounded independently of n.

[Sharp excess](SHARP_EXCESS.md) derives the count consequences,
including a uniform estimate in which the trit depth is unbounded
relative to the excess.
