# One periodic sequence for the real and binary counts

**PROPOSED.** For a fixed endpoint and trit depth, center the number of
histories of a prescribed length by its mean over the three possible
last trits. The resulting sequence is periodic from its very first term.
Read the same sequence backwards and it counts the reverse histories
from [Two places §2](TWO_PLACES.md), with the same centering and one
overall sign. An ordinary positive endpoint forces a block of exact
zeros between the two parts. At every unit endpoint a full family of
primitive frequencies survives, unconditionally.

## 1. The two counts

For $z\in\mathbb Z_3$, $q\ge 1$, $k\ge0$, define $a_{q,k}(z)$ to
count the choices of $q$ integers $i_j\ge0$ of sum $k$ for which
all steps
$$
      x_0=z,\qquad x_j=(2^{1+i_j}x_{j-1}-1)/3
$$
are ternary integers. Define $b_{q,k}(z)$ by the same rule with
$2^{1+i_j}$ replaced by $2^{-i_j}$. Both count finite words, and
depend only on $z\bmod3^q$. At depth zero in both conventions use
one empty word of cost zero. Put
$$
    c^+_{q,k}(z)=3a_{q,k}(z)-\sum_{\ell=0}^k a_{q-1,\ell}(z),
  \qquad
    c^-_{q,k}(z)=3b_{q,k}(z)-\sum_{\ell=0}^k b_{q-1,\ell}(z).
$$
These subtract the sum over the three lifts of the preceding trit
residue. Indeed every word identifies just one terminal residue,
and forgetting the last inverse step forgets its cost as well.

Put $m_q=2\cdot3^{q-1}$. There is a single integer function
$e_q(z,k)$ of $k\bmod m_q$ satisfying
$$
 \boxed{\begin{aligned}
 e_q(z,k)&=c^+_{q,k}(z)&& (k\ge0),\\
 e_q(z,-j)&=0 &&(1\le j<q),\\
 e_q(z,-q-k)&=(-1)^{q-1} c^-_{q,k}(z)&& (k\ge0).
 \end{aligned}}                                                   \tag{1}
$$
The two infinite rows are compatible, including on residues where
they overlap. If $z$ is a unit, the period is divisible by
$3^{q-1}$. More precisely **every additive frequency of exact order
$3^{q-1}$ on this time circle is present** for $q\ge2$. This is a
circle of excess halving counts. The multiplicative circle in
[Poles](POLES.md) holds the cost parameter fixed and changes z.

## 2. Proof of reciprocity

Use the ordinary generating functions $A_q(z,t),B_q(z,t)$ of the
two counts, and $C_q^\pm(z,t)$ of their centered versions. In this
note B denotes a series, separate from the denominator in Poles.
Let $Uf(z)=f(2z)$ and $Jf(z)={\bf1}_{2z\equiv1\bmod3}f((2z-1)/3)$.
Then
$$
   A_q=(1-tU)^{-1}J A_{q-1},\qquad
   B_q=(1-tU^{-1})^{-1}U^{-1}J B_{q-1}.
$$
These are finite-dimensional rational identities at each depth,
starting with $A_0=B_0=1$. Replacing t by $1/t$ in the first one gives
$$
   A_q(z,1/t)=(-t)^q B_q(z,t),\qquad
   C_q^+(z,1/t)=(-t)^q C_q^-(z,t).                               \tag{2}
$$
For the second identity use $C_q^+=3A_q-A_{q-1}/(1-t)$ and the
corresponding formula with B.

At $q=1$ the coefficients of $C_1^+$ repeat with period two. At
$z=0,1,2\bmod3$ the first two columns are $(-1,-1,2)$ and
$(-1,2,-1)$ respectively. For $q\ge2$,
$$
                       C_q^+=(1-tU)^{-1} J C_{q-1}^+.
$$
The input on the right has zero sum over each triple of lifts and
is supported on units. On that subspace $1+U^{m_{q-1}}+U^{2m_{q-1}}=0$
since the three arguments permute the triple. Thus the denominator
of the resolvent divides $1+t^{m_{q-1}}+t^{2m_{q-1}}$, by taking
the difference of the polynomial at 1 and at $tU$. Induction gives
$$
                C_q^+(z,t)=\frac{E_q(z,t)}{1-t^{m_q}},
           \qquad E_q\in\mathbb Z[t],\quad \deg E_q\le m_q-q .    \tag{3}
$$
The degree follows from (2) at infinity and the coefficients are
integers by the series at zero. Taking the coefficients of $E_q$
as one period, (3) gives the first two lines of (1). The expansion
at infinity is $-\sum_{j\ge1}e_q(z,-j)t^{-j}$ in the original
variable. Equation (2) gives the third line.

## 3. Why a highest ternary order must occur

We give a local proof requiring no conjecture on cancellation of
individual auxiliary primes. Work in $\mathbb F_3(t)$. At $t=1$ the
**exact pole order** of $A_r(z,t)$ for every unit z and $r\ge1$ is
$$
                         L_r=3^{r-1}+r-1.                       \tag{4}
$$
For nonunits $A_r=0$. The base case is immediate. At depth r, group
the outer excess i in one full doubling period. The denominator
$1-t^{m_r}$ has order $3^{r-1}$. Its numerator is
$$
  \sum_{\substack{0\le i<m_r\\ 2^{i+1}z\equiv1\bmod3}}
                 t^i A_{r-1}(y_i,t),
      \qquad y_i=(2^{i+1}z-1)/3 .
$$
The $y_i$ traverse the depth-$(r-1)$ residues once because 2 generates
the units modulo $3^r$. Expand $t^i$ in powers of $t-1$. The term of
index zero gives $(1-t)^{-(r-1)}$ exactly, by counting all words.

For $k\ge1$ choose $s$ with $3^{s-1}\le k<3^s$. The coefficient
$\binom{i}{k}$ modulo three depends only on $i\bmod 3^s$, by
$(1+x)^{3^s}=1+x^{3^s}$ in characteristic three. For $s\le r-1$
this residue of i is determined by $y_i\bmod3^s$, since the order
of 2 modulo $3^{s+1}$ is $2\cdot3^s$. Summing $A_{r-1}$ over the
lifts of any such residue gives $A_s/(1-t)^{r-1-s}$ by forgetting
the final inverse steps. By induction the pole order of this entire
term, including its factor $(t-1)^k$, is at most
$$
                   L_s+r-1-s-k\le r-2 .
$$
If $s>r-1$ simply bound by $L_{r-1}-k\le r-2$.
Thus no other term cancels the pole of the index-zero term. This
proves (4).

For $q\ge2$ we have $C_q^+\equiv-A_{q-1}/(1-t)\pmod3$. Its pole
order at 1 is therefore $3^{q-2}+q-1$. If the primitive
$3^{q-1}$-st roots were absent over characteristic zero, then the
monic polynomial $\Phi_{3^{q-1}}$ would divide $E_q$ integrally.
After cancellation in (3) and reduction modulo three the pole order
at 1 could then be at most $3^{q-2}$. This contradicts (4). By
irreducibility over the rationals, every one of these primitive
roots contributes. In particular the rational circulant on the
time row, and the slice rank after splitting of the tensor
$e_q(z,i+j+k)$, have rank at least $2\cdot 3^{q-2}$ by
[Poles §2](POLES.md). The local order concerns the rational
function before specializing t.

## 4. Where the ordinary orbit enters

At a positive odd z the $a$ counts are ordinary positive odd launches
with endpoint z and total halving count $q+k$. For $h_q$ of
[Mass](MASS.md) we have the exact specialized reading
$$
 d_q(z)=h_q(z)-h_{q-1}(z)
 =\frac{(9/4)^q}{3}\,
      \frac{\sum_{k=0}^{m_q-1} e_q(z,k)4^{-k}}{1-4^{-m_q}}.       \tag{5}
$$
In the binary completion the opposite end of the same polynomial
is used by (2). In particular, at a positive integer z put
$n=q-1-\lceil\log_3(2z+1)\rceil$. If $n\to\infty$ the zero interval
$1\le j<q$ in (1) extends to $j<q+c\sqrt n\log\log n/\log\log\log n$
for some absolute $c>0$, by the **history** bound of
[Hybrid §1–2](../orbit/HYBRID.md) at both depths. This uses absence
of low-cost words before any cancellation. [Scale](../orbit/SCALE.md)
allows the stronger extension by $c'\sqrt n(\log n/\log\log n)^{a/2}$
with $a$ as there. On all endpoints
$z=S^q y$ of a fixed positive odd launch y, $n$ is comparable to q.

By [Mixed §6](../audit/MIXED.md), excluding positive escape is
equivalent to proving that the supremum of the absolute value of
(5) divided by $z^2$ over positive odd z tends to zero. The degree
and rank statements hold even away from ordinary trajectories.
They do not bound the small nonnegative k coefficients at a moving
positive endpoint. In particular, high rank on the entire time
circle is compatible with a long gap on its negative side.

## 5. Exact finite checks

[check_reciprocity.py](check_reciprocity.py) with `--depth 7` checks
the two integer recursions independently across all residues. It
compares two periods on the forward side, a period on the reverse
side and direct word enumeration through depth five and excess four.
It also checks the exact pole orders of the centered series in
characteristic three by a Pascal transform, and tests the predicted
primitive frequencies by integer polynomial division. At depth seven
the period used has 1,458 positions, the pole order is 249 and all
486 predicted primitive frequencies occur for each of the 1,458 units.
