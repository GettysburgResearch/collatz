# A saving in the sum of prime-power returns

**PROPOSED.** Consider any finite block of consecutive positive
odd states
$$
       2^{e_i}X_{i+1}=3X_i+1,\qquad
    s_i=\sum_{j<i}e_j,\qquad 0\le i<n,\quad D=s_n .
$$
Use natural logarithms. For a prime p let
$w_i=v_p(X_i)\log p$ and $m=\#\{i:w_i>0\}$. Put
$$
          L_1(t)=\log(3+t),\qquad L_{j+1}(t)=\log(3+L_j(t)).
$$

## 1. Bound at one prime and consequence for moving lists

Uniformly in the prime, the launch, the division counts and n,
$$
     \boxed{\quad \sum_{i=0}^n w_i-\max_{0\le i\le n}w_i
                    \ll D\,\frac{L_1(m)}{L_3(m)} .\quad}        \tag{1}
$$
There is no assumption of distinct states. No prime greater than
three occurs in the denominator of the normalized offsets used
below.

For each octave $[2^j,2^{j+1})$ of the **log** height, choose any
list $P_j$ of
$$
                    o\left(2^j\frac{L_3(2^j)}{L_1(2^j)}\right)
$$
primes. On every nonperiodic positive orbit, writing $T_i=\log X_i$,
$$
        \frac1{T_i}\sum_{p\in P_j}v_p(X_i)\log p
            \longrightarrow 0 \quad\text{in natural density},
       \qquad 2^j\le T_i<2^{j+1}.                               \tag{2}
$$
In particular the primes up to $f(T_i)$ have negligible logarithmic
mass in this sense for **every** $f(t)=o(t L_3(t))$.
The lists can be chosen after viewing the orbit.

[Weaver 138](https://rstation.ai/problems/collatz/papers/138)
gives prime-power return bounds, moving-window overlap estimates
and density-one retention of logarithmic height after deleting a
fixed prime pool. The elementary return bound summed over scales
gives (1) without the denominator $L_3(m)$. Here the new input is
[Evertse–Ferretti, Theorem 3.1][EF] with a fourth place p.
We use the exceptional-scale method of [Calendar](../orbit/CALENDAR.md)
and [Drift](../orbit/DRIFT.md), with forms taken on intervals
**between** successive contacts. [Moments](MOMENTS.md) gives a
larger threshold for the existence of at least one surviving prime,
without a mass assertion. None of these conclusions rules out escape.

## 2. The elementary bound and the diagram of forms

It suffices to consider $p>3$, since a positive odd trajectory has
no even state and only the first state may be divisible by three.
For $i<j$ put
$$
 A_{ij}=2^{s_j-s_i}X_j-3^{j-i}X_i
        =\sum_{t=i}^{j-1}2^{s_t-s_i}3^{j-t-1}.
$$
The first and last summands show separately that $A_{ij}$ is
prime to two and three. As $s_t-s_i\le s_j-s_i-(j-t)$,
$$
     \min(w_i,w_j)\le\log A_{ij}<(s_j-s_i)\log3 .                \tag{3}
$$
Indeed the sum is at most
$2^{s_j-s_i-(j-i)}(3^{j-i}-2^{j-i})$. One immediate consequence
is that any layer $\lambda\le w_i<2\lambda$ contributes $O(D)$
after the largest weight is omitted. For $\lambda>D\log3$ no terms
remain, and otherwise the number is at most $1+D\log3/\lambda$.

For an integer $k\ge2$, call a dyadic scale $L=2^b$, $b\ge0$,
exceptional for p if **some** positive odd block and increasing
dates $i_0,\ldots,i_r$ on it have
$$
 \begin{split}
   s_{i_r}-s_{i_0}&\le L,\qquad w_{i_j}\ge L/k\quad(0\le j\le r),\\
       \sum_{j=0}^r w_{i_j}-\max_{0\le j\le r} w_{i_j}&>3L .
 \end{split}                                                     \tag{4}
$$
The word, launch and dates may all vary with L. We claim
$$
      \#\{L:\text{(4) holds}\}\le\exp(C k)                      \tag{5}
$$
with absolute C. The exceptional set may depend on p and k.

Write $a_j=i_j-i_0$, $t_j=s_{i_j}-s_{i_0}$ and
$Z_j=2^{t_j}3^{-a_j}X_{i_j}$. Use as coordinates
$$
          u_j=Z_j-Z_{j-1}
              =2^{t_{j-1}}3^{-a_j} A_{i_{j-1},i_j}
                  \qquad(1\le j\le r).                          \tag{6}
$$
In (4) we have $2\le r\le k\log3$ by (3). The coordinates have
strictly increasing binary orders $t_{j-1}$, with each gap
greater than $L/(k\log3)$. At two, three and infinity use the
coordinate forms. At p choose an index q of the largest weight
and use the r forms
$$
                Z_j-Z_q\qquad(0\le j\le r,\ j\ne q),
$$
written as signed consecutive sums of coordinates (6). This is
a unimodular change of basis, since from the differences to q one
recovers every consecutive difference by subtraction. Their
log magnitudes at p are at most $-w_{i_j}$ for the respective j.

## 3. Uniformity of the exceptional scales

Use $|p|_p=p^{-1}$, the local sup norm and rational projective
height $H=\prod_v\|u\|_v$. We have
$$
       (\log2)L/(k\log3)\le\log H\le L\log3 .                    \tag{7}
$$
For the lower bound compare the first and last binary orders
after clearing denominators and dividing by the common gcd.
For the upper bound, $3^{a_r}u$ has positive integer entries
summing to $A_{i_0,i_r}$.

At $v=2,3,\infty$, take $b_{jv}=\log|u_j|_v$. By (6),
$$
         \sum_{j=1}^r\sum_{v=2,3,\infty} b_{jv}
                     =\sum_{j=1}^r\log A_{i_{j-1},i_j}
                     \le L\log3 .
$$
At p use the negatives of nonnegative weights below the respective
$w_{i_j}$, with total exactly $3L$ by (4). Thus the $b_{jv}$ are
upper bounds for the log magnitudes of the chosen forms.
Put $l_{jv}=\min(0,b_{jv}-\log\|u\|_v)$, which bounds the logs
of their normalized magnitudes since the p-adic forms have
integral coefficients. At all other places the vector has norm
at most one. Therefore
$$
                \sum_{j,v}l_{jv}\le -r\log H-(3-\log3)L .
$$

For each of the four places these r entries have maximum absolute
value and total variation $O(L)$. At two and three this follows
from monotonicity, at p from the fixed sum of the truncated weights,
and at infinity from (6) and $\sum\log A_{i_{j-1},i_j}\le L\log3$.
The local norm logarithms are $O(L)$ too, since each nonzero
coordinate in (6) has numerator and denominator of size $\exp(O(L))$.

Take integers $c_{jv}=\lfloor16r(-l_{jv})/L\rfloor$ and put
$B=\sum c_{jv}$. Then
$$
    LB/(16r)\ge r\log H+(3-\log3-1/4)L\ge(r+1)\log H .
$$
Consequently all normalized form magnitudes are at most
$H^{-(r+1)c_{jv}/B}$. There are only $\exp(O(r))$ possible arrays.
For each place the initial entry and the sum of absolute successive
differences are $O(r)$, so count the signs of the differences and
their nonnegative magnitudes by stars and bars.

Discarding $L\le100k^3$ costs $O(\log(2k))$ powers of two.
By (7) the remaining heights exceed $r^r$. Apply [Evertse–Ferretti
Theorem 3.1][EF] over the rationals with $\epsilon=1$. The
exponents are nonpositive with sum $-r-1$, the determinants have
absolute value one, the form heights and field degrees are one,
and there are at most $2r$ different forms. For each r, q and array
the vectors lie in $\exp(O(r))$ proper subspaces. The count is
independent of which prime p is used.

A single proper subspace cannot contain vectors from r scales
separated by successive ratios greater than $4k\log3$.
In the determinant with these vectors as rows, all binary orders
in the row of scale L lie in $[0,L]$, with gaps larger than
$L/(k\log3)$. In a term of least order the largest scale must
use its column of least order. The sum of the previous row ranges
is smaller than the cost of using a different column. Repeat
on the remaining columns. This gives a unique term of least order,
so the determinant cannot vanish. Partitioning the dyadic exponents
into $O(\log(2k))$ residue classes supplies the required scale ratios.
Each subspace thus accounts for $O(r\log(2k))$ scales. Summing
over r, q and the arrays proves (5).

## 4. Paying together for nearby layers

Assume $m\ge2$ and remove the largest weight. All remaining weights
are below $D\log3$ by (3). Those below $\max(1,D/m)$ together
cost at most D, since a positive weight exceeds one.
Those above the largest dyadic scale $L_0\le D$ cost $O(D)$ by
the elementary layer bound. Use a power of two $k\ge2$ and group
the intermediate weights into ranges
$$
                  [L/k,L),\quad L=L_0,L_0/k,L_0/k^2,\ldots
$$
ending when the lower endpoint is no larger than $\max(1,D/m)$.
Weights equal to $L_0$ can be included in the upper tail.
There are at most $1+\log m/\log k$ ranges.

For each nonexceptional L, split the clock interval $[0,D]$ into
intervals of length at most L. In any one interval, the contacts
in that range have total weight at most $4L$. Otherwise deleting
their largest still leaves more than $3L$, contradicting the
definition. Thus this range costs $O(D)$ in total. An exceptional
range costs $O(D\log k)$ by summing dyadic layers separately.
This proves
$$
      \sum_i w_i-\max_i w_i
           \ll D\left(1+\frac{\log m}{\log k}
                                 +e^{C k}\log k\right).
$$
For large m take the largest power of two $k\le c\log\log m$
with sufficiently small absolute c. Then $\log k\sim\log\log\log m$
and the last term is $O(\sqrt{\log m})$. Bounded m is immediate.
This proves (1).

## 5. Transfer to one trajectory

Take a large fixed $C_0$ and partition the odd dates into consecutive
blocks. At the first state of each block put $T=\log X$ and use
$b=\lfloor T/\sqrt{\log T}\rfloor$ transitions, counting all
states except the right endpoint. Start far enough along the orbit
that this is positive. As in [Moments §5](MOMENTS.md), the final
partial block through N dates has length $o(N)$, and the proportion
of dates in complete blocks with total division count above $C_0 b$
is at most $2/C_0+o(1)$.

In every remaining block all log heights are $T+O_{C_0}(b)$.
At large T at most two log octaves occur. For each prime, (1)
and the one omitted maximum bound its total logarithmic mass on
the block by
$$
             O_{C_0}\left(T+b\,L_1(T)/L_3(T)\right).
$$
The function $L_1(t)/L_3(t)$ is eventually increasing. The union
of both lists has size $o(T L_3(T)/L_1(T))$, so their combined
mass is $o(bT)$. This proves (2) by Markov's inequality, then
letting $C_0$ grow. For the final assertion, the elementary
$\pi(y)=O(y/\log y)$ gives the requisite list size by taking the
largest threshold on each octave, or a common upper bound for it.

[check_layers.py](check_layers.py) tests the local identities,
normalizations, contact bounds and determinant argument on finite
examples. It does not test the asymptotic Subspace Theorem.

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12
