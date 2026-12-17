# Distinct products and a nearly linear rank bound from the prime two

**D4, PROPOSED written theorem.** Everything below is elementary.
Use the odd map
$$
  2^{a_i}x_{i+1}=3x_i+1,\quad A_i=\sum_{t<i}a_t,\quad
  C_i=2^{A_i}x_i-3^iX,\qquad x_0=X>0,
$$
where all states are odd and $a_i\ge1$. Logs are binary.
Write $v(C_i)$ for the vector of all prime valuations. The rank
of these columns is taken over the indicated field. This note
requires no abc, Vojta or Subspace Theorem input.

**Rank.** For a fixed X, any $m\ge\delta N$ marked dates in
$[1,N]$ and $N\to\infty$,
$$
     \boxed{\quad
       \operatorname{rank}_{\mathbb Q}\{v(C_i): i\text{ marked}\}
             \ge (1-o(1))\frac{m}{\log N} .\quad}               \tag{1}
$$
In fact the result holds uniformly with $A_N\le C N$ for fixed C.
It improves the exponent in [Scaling][S] and [Minrank](MINRANK.md)
for offsets. Put $\gamma=\log 3$. The same leading term holds in every
prime characteristic with $p/N\to\infty$, by §4.
[Power classes](MODULAR.md) gives a separate bound for all primes.
Each deleted row costs at most one in any of the rank statements.

**Distance on one escape.** On a simple infinite trajectory,
take any two distinct subsets of $[\delta N,N]$ with equal
cardinality. If i is the first date in exactly one of them,
the ratio of their offset products, written in lowest terms, has
numerator or denominator at least $2^{A_i-o_X(N)}$.
The conclusion holds even for sets of size comparable to N.
It concerns full exponents. It is different from a lower bound
on the squarefree part, as in [Distance][D].

## 1. A box of exponents with distinct images

For positive dates put
$$
            D_i=\frac{-C_i}{3^i X}
                = 1 - \frac{2^{A_i}x_i}{3^i X}.
$$
Then $v_2(D_i-1)=A_i$ **exactly**. If $A_i\ge2$, every nonzero
integer e satisfies
$$
                v_2(D_i^e-1)=A_i+v_2(e).                         \tag{2}
$$
Indeed odd powers preserve the order by the geometric sum
and each squaring raises it by one, since the base is one modulo
four. Inversion leaves it unchanged.

Take any sorted dates $2\le i_1<\cdots<i_m\le N$ and choose
positive integers $b_j$ with
$b_j\le A_{i_{j+1}}-A_{i_j}$ for $j<m$.
There is no constraint on $b_m$. Then the map
$$
     (e_j)\longmapsto\prod_{j=1}^m D_{i_j}^{e_j},
                  \qquad 0\le e_j<2^{b_j}                        \tag{3}
$$
is injective. If e and f first differ at position j, the
two-order of the quotient minus one is exactly
$$
                   A_{i_j}+v_2(e_j-f_j),                         \tag{4}
$$
since by (2) the factors at later positions are one modulo a
strictly higher power of two. This is a statement about equality
of rational products, proved by testing one completion.

In particular all $2^m$ subset products are different for these
normalized columns. At binary exponents one may include date one,
since only the orders for powers $1,-1$ are needed.

## 2. Counting with independent prime rows

Here is the simplest version. Of the $2^m$ subsets, at least
$2^m/((N+1)(N^2+1))$ have the same size and the same sum of dates.
Within this family the **original** products of $C_i$ are all
different by §1, since the normalizing factors cancel.
If the valuation matrix has rank r, choose r rows spanning the
row space. Their subset sums determine all other subset sums and
therefore the product. Each integer entry is $O_C(N)$ since
$$
   C_i=\sum_{t<i}3^{i-1-t}2^{A_t}
       \le 2^{A_i-i}(3^i-2^i)<3^{A_i}.                           \tag{5}
$$
The count already gives $r\ge(m-O(\log N))/(2\log N+O_C(1))$.

For (1), at each prime l the **sum** of its row entries is
$O_C(N\log(2N))$. Indeed the common divisor of $C_i,C_j$ with
$i<j$ divides
$$
 F_{ij}=\sum_{i\le t<j}3^{j-1-t}2^{A_t-A_i}<3^{A_j-A_i},
$$
because $C_j=3^{j-i}C_i+2^{A_i}F_{ij}$ and $C_i$ is odd.
Thus dates with $v_l(C_i)\ge h$ have clock spacing at least
$h\log l/\gamma$. Sum the resulting count
$1+\gamma A_N/(h\log l)$ over $1\le h\le\gamma A_N/\log l$.
This proves
$$
        r \ge
      \frac{m-O(\log(2N))}{\log N+\log\log(2N)+O_C(1)}          \tag{6}
$$
for $N\ge2$. A fixed X has $A_N\le 2N+\log X$.

More generally if $1\le b_j\le B$ in (3), group by
$\sum e_j,\sum e_j i_j$ instead. The same proof gives
$$
      r \ge
      \frac{\sum_j b_j-O(B+\log(2N))}
           {\log N+\log\log(2N)+B+O_C(1)}.                       \tag{7}
$$
This can charge the full clock between selected dates if their
clock gaps are uniformly small. By the integer minor argument in
[Minrank §4](MINRANK.md), a factor of two loss in (6) or (7)
suffices in all but $O_C(\log(2N))$ prime characteristics.

## 3. Real height of a signed product

Use $h(P)=\log\max(r,s)$ for a positive rational $P=r/s$ in
lowest terms. Let $R_i=C_i/3^i$. These numbers increase strictly,
since $R_{i+1}-R_i=2^{A_i}/3^{i+1}$. Suppose they have a finite
limit R, as on every escape by the elementary argument of
[Slope rank §1](SLOPERANK.md), using $R_i=X(U_i-1)$ there.

Take any differences $z_j=e_j-f_j$ from (3) with first nonzero
position l, and write
$$
 P=\prod C_{i_j}^{z_j},\quad t=\sum z_j,\quad d=\sum i_j z_j,
 \qquad L=A_{i_l}+v_2(z_l).
$$
Then
$$
 \begin{aligned}
 h(P)\ \ge\ L-1
   &-|t|\big(\log X+|\log(R/X)|\big) \\
   &-\Big(\sum_j|z_j|\Big)\log(R/R_{i_l}).                       \tag{8}
 \end{aligned}
$$
To see this set $W=(-X)^t3^d$. Equation (4) says that
$v_2(P/W-1)=L$. By changing all signs if necessary take $d\ge0$
and write $W=a/b$ in reduced form with $b>0$, so $b\le X^{|t|}$.
All four numerator and denominator integers in P and W are odd.
Thus
$$
  2^L\le |rb-sa|\le 2rb\max(1,|W|/P).
$$
Use $\log(P/|W|)=t\log(R/X)+\sum_j z_j\log(R_{i_j}/R)$.
This gives (8).

For binary exponents with $t=0$, $i_l\ge\delta N$ and N
large this gives the stated distance. There is no restriction
on the overlap of the two sets. More generally the conclusion
$h(P)\ge A_{i_l}-o_X(N)$ holds uniformly for $|t|=o(N)$ and
$\sum |z_j|=O(N)$ with $i_l\ge\delta N$. In particular an
exact equality among the original products in this range is
impossible.

Even without escape, an exact collision with $t=0$ requires
$3^d\ne1$ and $v_2(3^d-1)=L$. This order is one for odd d
and $2+v_2(d)$ for even d, by squaring. Therefore the original
subset products of equal size are all different on dates
$i>2\log N+2$ without a condition on the date sum.

## 4. Large prime characteristics

Here are the precise clock conditions for a version of (1) in
large characteristic. Assume $A_N\le C N$ and $m\ge\delta N$.
If $p\ge 2\gamma C N/\eta$ with fixed $0<\eta<\delta$,
the rank modulo p is at least
$$
                    (1-o(1))\frac{m-\eta N}{\log N}.             \tag{9}
$$
Retain only marks $i\ge\eta N$ and use the same subset family
as in §2. If two distinct products agree modulo p-th powers, their
ratio $P=W^p$ for a positive rational W. By the common size and
date sum, $v_2(P-1)=A_i$ at their first differing date i.
Since p is odd, $v_2(W-1)=A_i$, hence $h(W)\ge A_i\ge\eta N$.
But $h(P)\le\gamma C N^2$ by (5), a contradiction. Thus the
subset sums modulo p of the valuation columns are all distinct
in this family. Count the possibilities on a basis of the rows
modulo p by the same integer ranges as in §2. This gives (9).

For $p/N\to\infty$ one may let $\eta$ tend to zero after
taking the lower limit, obtaining the leading term of (1).
For $p\gg N$ a bound of order $N/\log N$ without an asymptotic
constant follows from [Power classes](MODULAR.md). The arguments
make no assertion of that order modulo two.

## 5. Scope

A high rank and many distinct products are required on every
ordinary trajectory, including the orbit of 1. The increasing
two-orders obstruct forcing a dependence via equal-size signed
products. An unrestricted upper bound for the rank or a different
forced relation on an escaping trajectory remains open.

[Finite checks](check_digits.py) use integer arithmetic for (3),
(4), the row bound and the modular test.

[S]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/states/SCALING.md
[D]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/offsets/DISTANCE.md
