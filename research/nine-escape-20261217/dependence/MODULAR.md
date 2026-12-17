# A rank bound in every prime characteristic

**D5, PROPOSED written theorem.** Continue to use the positive
odd map, offsets and binary logarithms of [Digits](DIGITS.md).
Put $\gamma=\log 3$. The claims here are elementary, including
the ones for squares. They concern a sufficiently short interval
of the **halving clock** and full classes modulo powers.
They do not imply the lower bounds on exceptional prime
weight in [Distance][D] or [Path][P].

## 1. A finite product test

Take a set of positive dates with largest date n. Suppose all
their clocks lie in $[9A_n/10,A_n]$, and $A_n\ge200$.
For **any** integer $k\ge2$, choose two distinct subsets S,T
of equal size $l\le k/2$. If
$$
                     \sum_{i\in S}i\equiv\sum_{i\in T}i\pmod k,
$$
then
$$
                \prod_{i\in S} C_i\bigg/\prod_{i\in T} C_i
                       \notin(\mathbb Q^*)^k.                     \tag{1}
$$
No total clock bound or launch size bound is needed.
One may enlarge l by using the numerical criterion below.

Put $d=\sum_S i-\sum_T i$ and take $d\ge0$ by swapping sets.
For their first differing date j, [Digits §1](DIGITS.md)
gives
$$
       P=\frac{\prod_{i\in S}C_i}{3^d\prod_{i\in T}C_i},
       \qquad v_2(P-1)=A_j .                                    \tag{2}
$$
In particular $P\ne1$. Its binary log height is at most
$$
     L=l\left(A_n+(\gamma-1)n\right)\le \gamma l A_n .           \tag{3}
$$
In fact $\log C_i\le A_i-i+\gamma i$ by Digits (5).
The correction $\gamma d$ makes the total date contributions
the same on both sides, and $A_i-i\le A_n-n$.

If $k\mid d$, a collision in (1) implies that $P=W^k$ with
$W=r/s>0$ in lowest terms, r and s odd. Then
$1\le h(W)=h(P)/k\le L/k$.
For odd k, $v_2(W-1)=A_j$ implies $h(W)\ge A_j$.
For even k,
$$
 A_j=v_2(r-s)+v_2(r+s)+v_2(k)-1
                 \le h(W)+1+v_2(k).
$$
The equality follows by repeated squaring, and one of the two
orders is one. This proves the sufficient numerical criterion
$$
         k>L\quad\text{or}\quad
         A_j>L/k+1+v_2(k) .                                     \tag{4}
$$
For odd k one may omit $1+v_2(k)$ in (4).

In the announced range $l\le n\le A_n$. In the only case
needing comparison, $k\le L\le\gamma A_n^2$. Thus
$$
 L/k+1+v_2(k)\le (\gamma/2)A_n+1+\log(\gamma A_n^2)<0.9A_n
$$
for $A_n\ge200$ (check at 200 and compare derivatives).
This proves (1).

**Squares.** With $k=2$, $l=1$, the congruence on d is
automatic for any proposed collision on this clock interval.
Indeed the quotient of two odd squares is one modulo eight,
and (2) gives the raw product ratio congruent to $3^d$ modulo
eight. In particular all individual offset square classes are
different on the selected dates. This argument gives no control
on how many primes violate equality.

## 2. Rank in prime characteristic p

For any m dates meeting the clock conditions, $m\ge2$, let
$$
 l=\min(\lfloor p/2\rfloor,\lfloor m/2\rfloor),
 \qquad r_p=\operatorname{rank}_{\mathbb F_p}\{v(C_i)\}.
$$
The valuation sums of all l-subsets, **together with the
date sums modulo p**, distinguish those subsets by (1).
Here all valuation sums are modulo p. Consequently
$$
                r_p\ge \frac{\log\binom{m}{l}}{\log p}-1 .       \tag{5}
$$
Another bound valid for large p comes by projecting to $r_p$
independent prime rows. Each row can give at most
$1+\gamma m A_n$ different sums even before reduction modulo p,
by (5) of Digits. The integer date sum has at most $1+mn$
possible values. Thus
$$
           r_p\ge \frac{\log\binom{m}{l}-\log(1+mn)}
                           {\log(1+\gamma m A_n)} .              \tag{6}
$$

Now mark at least $\delta N$ dates in $[1,N]$ and suppose
$A_N\le C N$, as holds eventually for each fixed launch.
Discard dates before $\delta N/2$. Cover the clock range
$[\delta N/2,C N]$ by a bounded number of intervals of ratio
$10/9$. One has $m\gg_{C,\delta}N$ marks. Apply (5) there for
$p\le m$ and (6) for $p>m$. With $t=\min(p,N)$ this proves,
for **every** prime p and N large enough in terms of $C,\delta$,
$$
  \boxed{\quad
    \operatorname{rank}_{\mathbb F_p}\{v(C_i):i\text{ marked}\}
             \gg_{C,\delta}
             \frac{t\log(2N/t)}{\log(2t)} .
       \quad}                                                     \tag{7}
$$
Indeed for $p\le m$, $p/3\le l\le p/2$ and
$\binom{m}{l}\ge(m/l)^l$, so $\log\binom{m}{l}\gg
p\log(2m/p)$. The subtraction of one is harmless uniformly
for large N by splitting at $p=\sqrt m$.
For $p>m$ the numerator of (6) is of order m.
Each deleted row costs at most one in this statement.

In particular even the rank modulo two grows on every
positive-density sample. This lower bound is only logarithmic
for fixed p. It does not exclude a relation with many terms.
No argument here forces the opposite bound on an escape.

See [check_digits.py](check_digits.py) for integer checks of
the finite test, including powers of two.

[D]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/offsets/DISTANCE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/words/PATH.md
