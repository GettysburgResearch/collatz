# The other local limit of the same incoming table

**PROPOSED, elementary written proof.** This continues
[Ternary](Ternary.md). Use exactly the same rational $h_n(y)$
from the ordinary real gap law. This time take their values in
$\mathbb Q_2$. The addresses y still belong to $\mathbb Z_3$.
The result gives a sparse set of nonzero limiting values and a
uniform rate along **every** trajectory of an ordinary positive
launch. Compare the distinct, real-valued limit of the rescaled
tables in [PR 244, Excess §3](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/EXCESS.md).

## 1. A reversed expansion

Write $H_n(y)=(-3)^{-n}h_n(y)$. For $b\ge0$ and
$0\le i_0\le\cdots\le i_{b-1}$ put
$$
                A(i)=\sum_{j=0}^{b-1}2^j3^{i_j}.
$$
Empty tuples are allowed, with $A=0$. Then
$$
 \boxed{\displaystyle
 H_n(y)=\sum_{b\ge0} 2^b\,
       \#\{i: i_j<n,\ A(i)\equiv-2y-1\pmod{3^n}\}
                                   \quad\text{in }\mathbb Z_2 .}  \tag{1}
$$
For $n=0$ only the empty tuple occurs. Each exact integer $A(i)$
determines the tuple uniquely **at fixed b**. Indeed compare at
the largest index j that differs. If the smaller exponent there
is k, the larger term gains at least $2\cdot2^j3^k$. All the
lower-index terms in the tuple with the smaller exponent sum to
at most $(2^j-1)3^k$.

For the formula use $U f(y)=f(2y)$ and
$Jf(y)=\mathbf1_{2y\equiv1\bmod3}f((2y-1)/3)$.
The rational identity $(2-U)h_n=3J h_{n-1}$ holds by the first
gap split. Since U is an invertible permutation of a finite table,
$$
            (2-U)^{-1}=-\sum_{r\ge0}2^r U^{-r-1}
$$
in the dyadic norm. Thus the inverse gaps of this expansion are
$y\mapsto(2^{-r}y-1)/3$ with weight $2^r$ in $H_n$ whenever
the numerator is divisible by three. At total $b=\sum_{k=1}^n r_k$,
letting $B_k=\sum_{j=1}^k r_j$, legality is equivalent to
$$
                   y\equiv\sum_{k=1}^n 3^{k-1}2^{B_k}
                                      \pmod{3^n} .
$$
The sufficiency follows by reduction modulo three and peeling
one gap at a time. Twice the right hand side equals
$$
 3^n 2^{B_n}-1-\sum_{k=1}^n3^{k-1}(2^{B_k}-2^{B_{k-1}}),
                         \qquad B_0=0 .
$$
The sum being subtracted is exactly $A(i)$ with $r_k$ copies
of $k-1$. This proves (1). It also describes the expansion
of the formal gap series at infinity, using the same inverse
permutation with a formal variable in place of 2 and the
corresponding scalar normalization.

## 2. Classification at a fixed address

For every $y\in\mathbb Z_3$ the normalized tables converge.
To justify coefficient stabilization, at a fixed b
the earlier uniqueness for exact integers is not by itself enough.
A tuple may have indices tending to infinity. In that case it can
reduce to a shorter exact tuple. However, in (1) **all indices are
strictly below n**, so if a shorter tuple is exact, any surviving
extra indices must themselves contribute zero modulo the remaining
power of three. We now account for those tuples explicitly.

Define $N_b(n)=\#\{i: |i|=b,\ i_j<n,\ 3^n\mid A(i)\}$
and $N_0(n)=1$. If the first index of a nonempty tuple is r,
remove $3^r$ from all terms. For $3^{n-r}$ to divide the sum it is
necessary that $n-r$ be bounded solely in terms of b. Indeed starting
with the term 1, every next exponent is at most the base-three log
of the sum of the terms before it, since it must divide that sum
as a power of three. Thus
$$
                3^{n-r}\le \prod_{j=1}^{b-1}(1+2^j).                     \tag{2}
$$
There are consequently only boundedly many choices of
$n-i_j$ for these extra indices at each b. In particular $N_b(n)$
stabilizes to an integer $N_b$. Put
$K=\sum_{b\ge0} N_b2^b$, a dyadic unit.

The precise formula, with this boundary factor, is
$$
 \boxed{\displaystyle
 \lim_{n\to\infty} H_n(y)=K
   \sum_{b\ge0} 2^b\mathbf1_{\{-2y-1=A(i)\text{ exactly for a length-b tuple}\}}.}
                                                                    \tag{3}
$$
To prove it take an infinite sequence of matching tuples of a fixed
length. On a subsequence each index either stays fixed or tends
to infinity. The fixed prefix is an exact tuple in $\mathbb Z_3$.
Subtracting its contribution and canceling a power of two leaves
a zero tuple described by the $N_b(n)$ calculation. Conversely
each possible fixed prefix combines with every such zero tuple
for all sufficiently large n, since the extra indices are within
bounded distance of n. There are only finitely many fixed prefixes
at a given total length by uniqueness for each length. Distinct
prefixes give disjoint families eventually, since the bounded
indices are separated from the diverging ones. This establishes
eventual equality of counts by the subsequence argument. Summing
the stabilized coefficients proves (3). For example $N_2=1$ from
the pair $(n-1,n-1)$, so omitting the factor K would already change
the value at the center $-1/2$ modulo eight.

The support of (3) consists of $-1/2$ and certain negative integers
$-m$. Indeed a nonempty tuple gives odd positive A. The exact
integers $m=(1+A)/2$ are generated by
$$
       m_0=2^d\quad(d\ge0),\qquad
       m\longmapsto2^r(3m-1)\quad(r\ge0).
$$
To see this start with $-1/2$ and apply the forward maps of (1),
$y\mapsto2^r(3y+1)$. The first nonzero gap r gives $-2^{r-1}$.
Subsequent gaps give the stated rule. The equality follows either
by the telescoping formula of §1 with initial value $-1/2$, or by
expanding the affine compositions. Each exact integer A has only
finitely many representations since $A\ge2^b-1$. There is no
cancellation of the nonzero finite sum in (3).

Let $\lambda>0$ solve $2^{-\lambda}+3^{-\lambda}=1$. The number
$D(X)$ of distinct supported m up to X satisfies
$$
            X^\lambda/\log(2X)\ll D(X)\ll X^\lambda
                                              \qquad(X\ge2).      \tag{4}
$$
Encode a path by a word in the alphabet $2,3$ with an initial run
of d twos followed by a three and r twos per step. With M the product
of the letters one has $M/2\le m\le M$, by summing the subtracted
terms divided by the successive products, at most
$\sum_{j\ge1}3^{-j}=1/2$. The number of words of product at most X
is comparable to $X^\lambda$. The first words crossing X have
products in $(X,3X]$ and the sum of their inverse $\lambda$ powers
is one by the defining equation. Their number equals one more than
the number of internal vertices in this full binary tree. Finally,
the number of twos plus one is b, so a fixed m has at most
$O(\log(2m))$ encodings by fixed-b uniqueness. This proves (4).

## 3. A uniform bound on positive moving targets

Let $y>0$ be an ordinary integer. For every tuple in (1), each
$3^{i_j}$ divides
$2y+1+\sum_{k<j}2^k3^{i_k}$, a **positive** integer. Consequently
adding term j increases that partial sum by at most a factor
$1+2^j$. The final sum is a positive multiple of $3^n$, so
$$
 3^n\le(2y+1)\prod_{j=0}^{b-1}(1+2^j)
     \le C(2y+1)2^{b(b-1)/2},\qquad C=\prod_{j\ge0}(1+2^{-j})<\infty.
                                                                    \tag{5}
$$
This is also true for the empty tuple when legal. Thus every
$b$ below that cutoff is absent, and the dyadic valuation of
$h_n(y)$ is at least the first b satisfying (5).

For a fixed positive odd launch x and $y_n=S^n x$ with the ordinary
odd map $Sx=(3x+1)/2^{v_2(3x+1)}$, the all-ones bound gives
$y_n+1\le(3/2)^n(x+1)$. In particular
$$
       v_2(h_n(y_n))\ge \sqrt{2n}-O_x(1)
$$
along every such path. At the same time [Ternary](Ternary.md)
shows that these rational numbers are 3-adic units for $n\ge2$.
This adds information at actual positive moving points but does
not bound the real density from above.

For example if $B_n(x)$ is the total ordinary gap time, then
$$
  \frac{2^{B_n(x)}}{3^n}h_n(y_n)
        =\sum_{S^n z=S^n x} 2^{B_n(x)-B_n(z)}
$$
as a real series over positive odd z. The sets on the right
increase and the weight of a given z stays fixed after its first
meeting. They include x with weight one. Nevertheless the rational
left side tends to zero dyadically. Passing termwise to the dyadic
limit on the right is invalid. The rational denominator in real
gap sums can involve $2^{2\cdot3^{n-1}}-1$ by
[PR 264, Period](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Period.md),
far beyond the gain in (5).

[Replay](dyadic_check.py) compares (1) modulo $2^{10}$ on every
row through depth nine with an independent solution of the original
trit recurrence. It also compares the two descriptions of the
support through $m=5000$, giving 684 distinct positive m from
1,587 codes in this range.
