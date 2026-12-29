# The spectrum of optimal inverse slopes on ternary sources

**Explore · PROPOSED.** We use the weighted estimate of
[Returns §1](../exceptions/Returns.md) for the constructions,
including the boundary cases. Only the assertion that there are
no slower optimal speeds anywhere uses the full all-source
theorem of [OptimalSupply](../exceptions/OptimalSupply.md).
This note studies **which source** has a given speed.
[Generic](../exceptions/Generic.md) instead fixes the source
and measures a family of paths over it.

## 1. Slopes and dimensions

Use $U=\mathbb Z_3^\times$ with its ternary metric, whose
depth-$n$ cylinders have diameter $3^{-n}$. From $y\in U$
successively take inverse gap steps $I_g u=(2^g u-1)/3$,
$g\in\{1,2,\ldots\}$, staying in $U$. Write $S_n$ for the sum
of the first $n$ gaps of a path. Let $C_n(y)$ be the least
possible $S_n$ and put
$$
  A(y)=\liminf C_n(y)/n,\qquad B(y)=\limsup C_n(y)/n,\qquad
  R(y)=\inf_{\text{infinite paths}}\limsup S_n/n .
$$
The best lower asymptotic odd fraction of an inverse shortcut
path is $1/R(y)$. Indeed the dates of its odd steps are $S_n$,
and inserting the intermediate doublings gives the same lower
fraction by squeezing between consecutive dates. Infinite tails
of pure doublings have fraction zero.

Write
$$
 D=\log3,\quad H(a)=a\log a-(a-1)\log(a-1),\quad H(1)=0,\quad
 H(a_*)=D,\quad h(a)=H(a)/D.
$$
Then $1\le A\le B\le R\le a_*$, where the last bound uses the
infinite paths in OptimalSupply §5. For **every**
$1\le a\le b\le a_*$ we propose
$$
 \begin{aligned}
 F_{a,b}&=\{y:A(y)=a,\ B(y)=R(y)=b\},\\
       \dim_H F_{a,b}&=h(a),\qquad \dim_P F_{a,b}=h(b).          \tag{1}
 \end{aligned}
$$
Here $\dim_P$ is packing dimension. Both equalities hold even
if one drops the condition on $R$. In particular the level set
$R=b$ alone has both dimensions $h(b)$, using $A\le B\le R$
for its upper bound. These are simultaneous sharpness examples.
We do not assert that $B=R$ for every source.

## 2. Upper bounds and the integer restriction

For a word of $n$ gaps put $Z_n=\sum_{i=1}^n3^{i-1}2^{-S_i}$.
Integrality forces $y\equiv Z_n\bmod3^n$. Thus
$$
       \{y:C_n(y)\le cn\}\ \text{meets at most}\
              \binom{\lfloor cn\rfloor}{n}
                  =\exp(nH(c)+o(n))                             \tag{2}
$$
depth-$n$ cylinders, for fixed $c\ge1$. Count positive
compositions of total at most $\lfloor cn\rfloor$ by their
increasing partial sums. Use a limsup cover with $c>a$ for
the Hausdorff bound on $A\le a$. Use countably many eventual
covers with $c>b$ for the packing bound on $B\le b$, since
each eventual set has upper box dimension at most $h(c)$.

For a fixed positive **integer** $y$, any legally realized
endpoint is the positive integer $2^{S_n}3^{-n}(y-Z_n)$,
with $Z_n$ now taken in the real numbers. Hence
$$
    C_n(y)\ge n\gamma-\log_2 y,\qquad \gamma=\log_2 3.
$$
In particular no level with $a<\gamma$ can contain such a
positive integer. At any fixed $a<a_*$ the dimension bound
alone gives no exclusion of particular positive integers.

## 3. A sparse dictionary

For $1\le c\le a_*$ and arbitrarily small $\epsilon>0$, there
is a finite dictionary of length $l$ with a common total $u$,
such that
$$
       |u/l-c|<\epsilon,\qquad
        H(c)-\epsilon\le l^{-1}\log M\le D,
$$
where $M$ is its size. Indeed take $u$ nearest to $cl$,
use Stirling on $\binom{u-1}{l-1}$ and cap the size at $3^l$.
For $c=1$ take the single word of ones.

In [Returns (1)](../exceptions/Returns.md) give each word
weight $3^{-l}$, zero elsewhere. Thus for any prescribed
ternary residue at depth $kl$ there are at most
$\exp(o(kl))$ compatible strings of $k$ dictionary words,
uniformly in the residue for this fixed dictionary. To see
this choose any lift of the residue and apply Returns (2).
The last state there need only be integral. Consequently the
uniform independent dictionary law gives any such cylinder
probability at most
$$
                      \exp(-k\log M+o(kl)).                     \tag{3}
$$
The estimate remains true conditionally after any fixed
preceding words, at the shifted depth. The code for the whole
string is a translation of the remaining code scaled by a
power of three times a ternary unit. Given an output cylinder
and the preceding words, one therefore knows the required
next residue, or compatibility is already impossible.

## 4. Oscillation and attainment

Take $c_j$ alternating between $a$ and $b$, with dictionaries
as above at errors $\epsilon_j=1/j$. At stage $j$ sample a
large deterministic number of independent uniform dictionary
words, using fresh randomness at every stage. Write $N_j$ for
the cumulative length in gaps, with $N_0=0$. Make
$N_j\ge j N_{j-1}$ and ensure that the length of a next-stage
word and the threshold in gap length for (3) at log error
$\epsilon_{j+1}$ per gap are both at most $N_j/j$. This is
possible by fixing the dictionaries and thresholds first.

Let $\lambda$ be the law on $U$ of the infinite ternary code
and $B_n(y)$ the depth-$n$ cylinder at $y$. Write $c(i)$ for
the designated stage mean at gap $i$. Uniformly in $y$,
$$
     \lambda(B_n(y))\le
         \exp\left(-\sum_{i\le n}H(c(i))+o(n)\right),\qquad
     S_n=\sum_{i\le n}c(i)+o(n)                                  \tag{4}
$$
where the second assertion holds on all sampled strings.
For the first, multiply (3) over completed stages and whole
words of the final stage. This multiplication is valid by
conditioning on the entire previous string at each cut. A
short final piece costs $o(n)$ by choice of thresholds.
The second assertion follows from common totals and the
negligible length and cost of a partial word. The infinite
code is legal with unit tails since every remaining series
has unit leading term.

For any $\delta>0$, (2) and (4) give a summable bound on
$C_n/n<a-\delta$ whenever $a-\delta\ge1$. They also give a
summable bound on $C_{N_j}/N_j<c_j-\delta$ along each
subsequence of stage ends, since the last stage dominates.
Smaller thresholds than one are automatic. Thus almost surely
$A\ge a,\ B\ge b$. On every sampled string (4) gives
$\liminf S_n/n=a,\ \limsup S_n/n=b$, so $A=a,\ B=R=b$
almost surely. In fact the optimizing upper cost is attained
by one path on this set.

The first estimate in (4) gives lower local dimension at
least $h(a)$ and upper local dimension at least $h(b)$, the
latter on the $b$ stage ends. For completeness, the Hausdorff
lower bound follows from the uniform ball bound. For packing,
in any countable cover of the full-measure set one piece has
positive outer $\lambda$-measure. Along the $b$ stage ends
that piece must meet at least $\exp(N_j H(b)-o(N_j))$
cylinders by (4). Its upper box dimension is at least $h(b)$.
The countable-cover characterization of packing dimension
gives the result. These arguments include the endpoint sizes
zero and one and prove (1).
