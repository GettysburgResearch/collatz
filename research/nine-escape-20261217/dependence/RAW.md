# Exact products without restrictions on the two sums

**D7, PROPOSED written theorem using a classical estimate of Yu.**
Use the positive odd trajectory, offsets $C_i$, clock $A_i$,
and binary logs of [Digits](DIGITS.md). The estimates concern
exact products with arbitrary integer coefficients. They do not
show independence modulo every power.

Take $z_i\in\mathbb Z$, $1\le i\le N$, not all zero.
Let b be the first nonzero date and put
$$
 B=\sum|z_i|,\quad s=\sum i z_i,\quad t=\sum z_i,\qquad
 P=\prod_i C_i^{z_i},\qquad E=(-X)^t3^s .
$$
Write $h$ for the binary log of the larger absolute value of
reduced numerator and denominator. There is an absolute K such
that either
$$
    P=E,\qquad\text{or}\qquad
    A_b\le K (1+\log X)(1+h(P))\log(2+NB).                        \tag{1}
$$
For exact relations $P=1$ beyond the right-hand cutoff of
(1), the two sums therefore satisfy
$$
    t\text{ even},\qquad  s=-v_3(X)t,\qquad
    t=0\text{ unless X is a power of three (including one)} .      \tag{2}
$$
In particular for a fixed X, polynomial-size coefficients and
$b/\log N\to\infty$, any exact relation must give the **same**
relation on the normalized offsets $-C_i/(3^iX)$. There is
no reason to assume arbitrary coefficients have unique lowest
two-order.

## 1. The p-adic input and a height consequence

Use [Bugeaud, Theorem G][Y] (Yu's bound, with
$\mathbb Q$ as the number field) in the following weak
specialization. For at most three positive rational 2-units
$u_j$, integer exponents $a_j$, and $\prod u_j^{a_j}\ne1$,
$$
 v_2\left(\prod_j u_j^{a_j}-1\right)
    \ll \prod_j(1+h(u_j))\log(2+\max_j|a_j|).
$$
The implied constant is absolute, by taking the degree one,
the place two and log height bounds $\gg 1+h(u_j)$ in that
estimate. Omit trivial factors. A bounded maximum exponent can
also be handled directly by the height of the product.
We use the cited estimate as a mathematical input. No verification
of its proof is claimed here.

We have $P/E=\prod_i(1-2^{A_i}x_i/(3^iX))^{z_i}$, hence
$P/E\equiv1\pmod{2^{A_b}}$. If this quotient is $-1$, then
$A_b\le1$. Otherwise if $P\ne E$, apply the estimate to
$(P/E)^2$ using $P, X, 3$ and exponents $2,-2t,-2s$.
The order of its difference from one is at least $A_b$,
proving (1). For $P=1$ and $E=1$, signs and prime valuations
give (2).

For any two different digit vectors of [Digits §1](DIGITS.md),
including ordinary subsets, let $z_i$ be the differences.
Then $P/E\ne1$ by the exact two-order there. Consequently
$$
                   1+h(P)\gg
             \frac{A_b}{(1+\log X)\log(2+NB)} .                   \tag{3}
$$
This now allows arbitrary imbalances of the two sums. In
particular on every fixed launch **all** ordinary subset
products of the $C_i$ with $i\ge K_X\log(2N)$ are different
for sufficiently large constant $K_X$, even with unequal sizes.
The elementary distance in Digits §3 gives a stronger height
bound in its balanced escape regime.

## 2. Terminal coefficient divisibility, including powers of three

Let n be the last nonzero date, $W=A_n-A_b$, $A=A_b$.
For $P=E$, the conclusion
$$
                          3^{r(r+1)/2}\mid z_n                   \tag{4}
$$
holds whenever $r\ge1$ is an integer and
$$
 \begin{aligned}
     (2-\gamma)A &>\log B+\log(X+1)+\gamma W ,\\
               A &> \log B + r\big(\gamma W+\log(1+B)\big),
              \qquad \gamma=\log 3 .                            \tag{5}
 \end{aligned}
$$
In the case $t=0$ the first inequality and the $r\log(1+B)$
term are unnecessary.

Indeed use $c_i$ as in [Moment rank §1](MOMENTRANK.md). We have
$$
         -\frac{C_i}{3^iX}=1+U y_i,\qquad
          y_i=x_b+c_i,\qquad U=-2^A/(3^b X).
$$
Their product to the powers $z_i$ is one. If $t=0$, divide
each base by $1+U x_b=-C_b/(3^b X)$ to get exactly the
normalized relation of Moment rank (4), proving the claim.

Otherwise the coefficient argument in Moment rank §1 with U
in place of T gives $\sum_i z_i y_i=0$. In detail, a nonzero
sum would have two-order at least A, but after clearing by
$3^{n-b}$ its log absolute value is at most
$$
    \log B+\gamma W+\log(x_b+1)
         \le\log B+\gamma W+\log(X+1)+(\gamma-1)A<A
$$
by (5) and $x_b+1\le(3/2)^b(X+1)$.
Since $t\ne0$, the identity
$t x_b=-\sum_i z_i c_i$ now gives
$3^{n-b}x_b\le B2^{\gamma W}$. Hence
$3^{n-b}y_i\le(1+B)2^{\gamma W}$.
By the second inequality of (5) and the same first-coefficient
argument,
$$
                      \sum_i z_i y_i^j=0\quad(1\le j\le r).
$$
These moments exclude support size at most r, by invertibility
of the Vandermonde matrix times the nonzero diagonal $y_i$.
For larger support use the polynomial
$Q(u)=u\prod_{s=1}^{r-1}(u-y_{n_s})$
where $n_1>\cdots>n_{r-1}$ are the last $r-1$ nonzero dates
before n. The missing constant moment is not needed.
For each remaining earlier date i,
$v_3(y_i/y_n)\ge n-i\ge r$: the numerator
$3^{j-b}y_j$ is a three-unit at $j>b$, and $y_b$ is integral.
The other factors in $Q(y_i)/Q(y_n)$ contribute at least
$\sum_{s=1}^{r-1}s$ by Moment rank (3).
Isolating $z_n$ gives (4).

In particular, on any fixed launch and for any fixed $D>0$,
all large N have the following property. In every interval
starting at $A_b\ge\delta N$ and of clock span at most
$c_{D,\delta}N/\sqrt{\log N}$ there is **no** nonzero
exact relation with $B\le N^D$. Use (1), then (4) with
$r=\lceil\sqrt{2(D+1)\log N}\rceil$ and a sufficiently small
constant $c_{D,\delta}$. This statement is for the original
offsets and needs neither congruence nor balancing hypotheses.
It leaves long relations and larger coefficients untreated.

[Y]: https://www.birs.ca/workshops/2012/12ss131/files/bugeaud_LFL.pdf#page=6
