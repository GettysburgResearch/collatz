# Two different prime orders in a system of vanishing moments

**D6, PROPOSED written theorem.** Use $2^{a_i}x_{i+1}=3x_i+1$
on positive odd integers, $A_i=\sum_{j<i}a_j$,
$C_i=2^{A_i}x_i-3^i X$, $x_0=X$. Logs are binary,
$\gamma=\log 3$. Take any $m\ge\delta N$ marked dates in
$[1,N]$ with $A_N\le C N$. For example this applies for
all large N at each fixed launch. Then the **full** prime
exponent vectors of the marked offsets have
$$
      \boxed{\quad
      \operatorname{rank}_{\mathbb Q}\{v(C_i): i\text{ marked}\}
                   \gg_{C,\delta}\frac{N}{\sqrt{\log N}} .
              \quad}                                               \tag{1}
$$
The proof is elementary. No abc or Subspace Theorem is used.
The bound also holds in all but $O_C(\log(2N))$ prime
characteristics, and for **every** prime $p\ge N^{1+\eta}$
with an additional dependence of the constant on fixed $\eta>0$.
Each deleted row can reduce rank by at most one.

Here is the difference from [Digits](DIGITS.md). In a short clock
interval a rational root with highly divisible numerator forces
many power sums to vanish exactly. Each power sum contributes
to a **single** large three-order on the last coefficient of a
putative relation. The quadratic exponent in (5) is important.
The use of consecutive shifts and a rational root is related to
the distinct [Padé argument](../coordinator/PADE.md) for arbitrary
characteristic. The bound (1) does not reach small fixed prime
characteristics.

## 1. A rational root and vanishing moments

Fix dates in $[b,n]$, $b\ge1$, with $A_n-A_b\le W$.
Allow coefficients $z_i\in\mathbb Z$ zero at unused dates.
Put $A=A_b$, $l=n-b$ and
$$
 c_i=\sum_{b\le t<i}\frac{2^{A_t-A_b}}{3^{t-b+1}},
       \qquad
 C_i=3^{i-b} C_b\big(1+T c_i\big),
       \qquad T=2^A/C_b .
$$
Thus $c_b=0$, $c_i$ increase strictly,
$3^l c_i$ are integers and
$$
   0\le 3^l c_i\le 3^l c_n<2^{W+(\gamma-1)l}\le 2^{\gamma W}.       \tag{2}
$$
For (2) use $A_t\le A_n-(n-t)$ and the geometric sum.
The exact local orders, for $i<j$, are
$$
        v_2(c_j-c_i)=A_i-A_b,\qquad v_3(c_j-c_i)=-(j-b).         \tag{3}
$$
The first and last summands, respectively, have uniquely
least order.

Suppose $B=\sum |z_i|>0$ and
$$
        \prod_i C_i^{z_i}=1,\qquad
        \sum_i z_i=\sum_i i z_i=0.
$$
Then $\prod_i(1+Tc_i)^{z_i}=1$. We claim
$$
     A>\log B+\gamma r W
        \quad\Longrightarrow\quad
        \sum_i z_i c_i^j=0\quad(0\le j\le r)                     \tag{4}
$$
for integral $r\ge1$. This implication only needs
$\prod_i(1+Tc_i)^{z_i}=1$ and $\sum_i z_i=0$.

In fact, assume the first nonzero positive-order power sum
is $M_j=\sum_i z_i c_i^j$ with $j\le r$. Form the polynomial
$$
       F(t)=\prod_{z_i>0}(1+t c_i)^{z_i}
                  -\prod_{z_i<0}(1+t c_i)^{-z_i}.
$$
Its first nonzero coefficient is $(-1)^{j-1}M_j/j$ in degree j.
Indeed the formal logarithm of the quotient of the two products
has that first term, exponentiating retains it, and the second
product has constant one. The coefficients of F have odd
denominators and $F(T)=0$. After dividing by $t^j$, evaluation
at T shows that this first coefficient has two-order at least A.
Thus the nonzero integer $3^{lj}M_j$ has absolute value at least
$2^A$ but by (2) at most $B 2^{\gamma jW}$, a contradiction.

## 2. Interpolation at three

Let h be the last nonzero date. From (4) we obtain
$$
               \boxed{\quad 3^{r(r+1)/2}\mid z_h .\quad}         \tag{5}
$$
Indeed there are at least $r+2$ nonzero coefficients by
Vandermonde invertibility. Write $h_1>\cdots>h_r$ for the r
last nonzero dates **before** h, and evaluate the linear
combination of moments given by
$P(u)=\prod_{s=1}^r(u-c_{h_s})$. Then
$$
            -z_h=\sum_{i<h_r}z_i\,P(c_i)/P(c_h).
$$
By (3) every ratio on the right has three-order
$\sum_s(h-h_s)\ge r(r+1)/2$. This proves (5), including
when some unused dates are inside the interval.

Symmetrically, if the first nonzero date is g and the next r
are $g_1<\cdots<g_r$, interpolating at these next dates gives
$2^{\sum_s (A_{g_s}-A_g)}\mid z_g$. One end already suffices for
the rank bound. Together (4)–(5) give the finite alternative
$$
       \log B\ge
          \min\{ A-\gamma rW,\ \gamma r(r+1)/2\}
                                 \quad\text{for every }r\ge1 .    \tag{6}
$$

## 3. Rank in a dense sample

Fix $0<\tau\le1$. Let $r=\lceil3\sqrt{\log N}\rceil$ and
$W=\delta N/(8\gamma r)$.
Discard marks below $\delta N/2$. Partition the remaining
clock range into intervals of length W. Some interval contains
$s\gg_{C,\delta} N/\sqrt{\log N}$ marks. Take b and n to be
the first and last there, so $A\ge\delta N/2$. By (6) there
is no indicated relation with $B\le N^{1+\tau}$ for large N.

On these s marks let each $e_i$ range from zero through
$\lfloor N^\tau\rfloor$. Then
$$
          (e_i)_i\ \longmapsto\
     \left(\sum_i e_i,\ \sum_i i e_i,\ \prod_i C_i^{e_i}\right)
$$
is injective by taking differences and using the exclusion.
The first two coordinates have $O(N^5)$ joint possibilities.
If the valuation matrix has rational rank d, d independent
rows suffice to identify the third coordinate. The sum of
each prime row on the marks is $O_C(N\log(2N))$ by the
prime-power spacing estimate in [Digits §2](DIGITS.md).
Thus
$$
    s\tau\log N\le 5\log N+O(1)+
           d\big((1+\tau)\log N+O_C(\log\log(3N))\big).
$$
Taking $\tau=1$ proves (1).

For $p\ge N^{1+\eta}$ take $\tau=\min(1,\eta/2)$.
All the row sums after multiplication by the chosen digits are
strictly below p for large N. Projecting onto d independent
rows **modulo p**, where d now denotes the rank in this field,
therefore distinguishes the same valuation sums. This proves
the claimed version in large characteristic. For the
all-but-$O_C(\log(2N))$ assertion apply the integer minor
estimate in [Minrank §4](MINRANK.md).

[Raw products](RAW.md) uses a separate p-adic logarithm estimate
to remove the two balancing conditions for bounded coefficients
on short intervals. [Finite checks](check_moments.py) test
the first coefficient identity, interpolation and the two end
orders using exact arithmetic.

The proof supplies a restriction on exact relations. Even the
rank bound is compatible with a positive escape, and applies
also in the eventual cycle of 1.
