# A contraction in the change of coordinates

**Proposed written bounds with a finite rational certificate.** Use the
negative first-visit tree $P_j$ and the operator $\mathcal R$ of
[TRANSFORM](TRANSFORM.md). Write $a_j$ for the number of odd
members of $P_j$. We prove
$$
          0.462<\alpha=\sum_{j\ge1} a_j 2^{-j}<0.488 .              \tag{1}
$$
Thus in the new coordinates the off-diagonal terms of the odd
part of $\mathcal R(G^2)$ together have norm less than one half
for a Hamming density seminorm. We also locate a nonzero signal
on each high dyadic level supported on an exponentially small
fraction of that level. These facts concern the transformation.
There is no contraction claim for the entire Collatz equation.

## 1. A tree estimate

Reverse the path from 1, using doublings and legal steps
$y\mapsto(2y+1)/3$ with $y\equiv1\bmod3$. At the first step
exclude the loop. All subsequent legal odd inverses have
$y\ge4$, so multiply by at most $3/4$. Hence
$$
                m\le 2^j(3/4)^r\qquad(m\in P_j),                  \tag{2}
$$
where r counts odd steps. We have for every j
$$
                     2^{-j}|P_j|\le(9/4)(47/50)^j.                \tag{3}
$$
Indeed for $r\ge j/4$ count all positive integers up to (2).
The smaller r contribute at most
$$
         2^{-j}\sum_{r<j/4}\binom{j+r}r
             \le 2^{-j}5^{j/4}(5/4)^{j+1}.
$$
Use $(5/8)^4\cdot5<(47/50)^4$ and $3/4<(47/50)^4$.

For the sharper (1) the finite calculation
[check_transform.py](check_transform.py) starts at $P_0=\{1\}$.
To generate the next grade double every member, then take every
successive legal reverse odd step from those doubles. At a fixed
grade every output has a unique path by deterministic first visit.
The cumulative mass through grade 30 is $124054817/268435456$.
At grade 30 retain the histogram $c_x$ of members prime to
three with x odd steps so far. There are 64,102 such members.

At $j=30+i$ for $1\le i\le200$ put
$R=21+\lfloor i/3\rfloor$ and $h=\lfloor(i-1)/2\rfloor$.
We use the bound
$$
 2^{-j}a_j\le \tfrac12(3/4)^R+2^{-j}
       \left(1+\sum_{x+1<R} c_x \binom{h+R-1-x}{h+1}\right).       \tag{4}
$$
For total odd count at least R use (2) and count only odd integers.
Otherwise cut the path immediately before its 31st doubling.
The prefix ends at a member counted in $c_x$ because the remainder
must contain at least one odd inverse, and a multiple of three
cannot reach one by doubling. The remainder begins with a doubling
and ends at an odd integer. For k remaining odd inverses there are
k gaps of doublings, the first positive and the others nonnegative,
with total i. Given past choices each gap has prescribed parity
since $2\equiv-1\bmod3$. Write each of the first $k-1$ gaps as
the least allowed number of doublings of that parity plus twice
a nonnegative integer. These integers sum to at most h and the
last gap is forced by the total. This gives at most
$\binom{h+k-1}{k-1}$ choices, also for $k=1$. Summing for
$1\le k\le R-1-x$ gives (4).

The exact rational sum of the upper bounds (4) is below 0.024.
The sum of (3) from grade 231 onwards is below 0.001. Together
with the prefix strictly between 0.462 and 0.463 these prove (1).
The finite calculation uses explicit checks even with Python
optimization enabled.

## 2. Decoding the odd part

Let $G=\sum_{n\ge1} g_n X^n$, $F=\mathcal R(G^2)$, and
$u_n=[X^{2n-1}]F$. We have $u=g+Cg$ over $\mathbb F_2$, where
$$
        (Cg)_n=\sum_{\substack{j\ge1,\ m\in P_j\text{ odd},\ d\ge1\\
                              n=2^j d-(m-1)/2}}g_d .               \tag{5}
$$
All participating d are smaller than n. For binary arrays define
$$
              \|g\|=\limsup_{N\to\infty}N^{-1}\#\{n\le N:g_n=1\}.
$$
This is a seminorm with respect to binary linear combinations.
For any fixed j and m in (5) the output has upper density at most
$2^{-j}\|g\|$. The bound can be summed over j because each
$d\ge1$ gives $n>2^{j-1}$, and if there are any terms through
N the number for one m is at most $N2^{-j}+1\le3N2^{-j}$.
Thus
$$
         \|Cg\|\le\alpha\|g\|,\qquad
         (1-\alpha)\|g\|\le\|u\|\le(1+\alpha)\|g\|.                \tag{6}
$$
The inverse $g=\sum_{i\ge0}C^i u$ is well defined coefficientwise
by strict triangularity. The error after terms through $i=r$
is $C^{r+1}g$, of seminorm at most $\alpha^{r+1}\|g\|$.
For example the image g of the constant-one odd array is
approximable in this seminorm by arrays periodic modulo powers
of two. Indeed truncate (5) at a finite j in each finite
iterate. Each finite operator preserves periodicity with a
possibly larger power of two, and the discarded tail has
vanishing seminorm bound by the same argument.

## 3. A uniform bound on a dyadic level

Let $H=\sum h_d X^d$ be **any** input of order at least two with
$\Pi_2\mathcal R(H)=0$. For all $J\ge1$ and $N\ge1$,
$$
   \#\{a\le N:a\ge1,\ h_{3\cdot2^J a}=1\}
                    \ll N(J+1)(2/3)^J .                           \tag{7}
$$
To prove this, use (4)–(5) of TRANSFORM. At grade $j>J$ only
$m=1+2^J b$ with $1+3^J b\le2^j$ can contribute, so the number
of possible m is at most $\min(|P_j|,2^j/3^J)$. For each of
them the possible a are in one class modulo $2^{j-J}$.
If any occur through N then $3\cdot 2^J N>2^j$, so their number
is at most $4N2^{J-j}$. Sum the $2^j/3^J$ bound through $j=20J$
and use (3) above it, observing $2(47/50)^{20}<2/3$.
This proves (7), without an additive error depending on J.
The same argument with the odd part in (5) here gives
$$
       \#\{1\le a\le N:g_{2^J a}\ne u_{2^J a}\}
                      \ll N(J+1)(2/3)^J .                         \tag{8}
$$
Indeed take $n=2^J a$ in (5), so $m\equiv1\bmod2^{J+1}$
and apply the same calculation with $J+1$ and multiplier one
in place of three.

The nonvanishing part of [TRANSFORM §3](TRANSFORM.md) is
compatible with (7). A bit can be copied to an extremely sparse
set of positions. Inferring vanishing at every position from a
density estimate would miss precisely these copies.
