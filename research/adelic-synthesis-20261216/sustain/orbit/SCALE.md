# Reuse the exponent bins at every subsum size

**Proposed elementary theorem.** This improves the window length of
[Dyadic](DYADIC.md) and [Hybrid](HYBRID.md). It is independent of the
local analytic graph theorem and of the comparison preprints. The key
is to count intervals covering the set of possible orders, retaining
only the surviving representatives when a bin is subdivided.

Let $\sigma\in(1,2)$ be the unique solution of
$$
                       \sum_{k=2}^\infty k^{-\sigma}=1,
 \qquad                 a=\frac1{1+\sigma}.
$$
Existence and uniqueness follow by comparison with the integral and
strict decrease. For any integer $z\ge1$ put
$n=q-\lceil\log_3(2z+1)\rceil$. Every admissible history in
[Two places §2](../dual/TWO_PLACES.md) of depth $q$ and binary cost
$J=\sum j_i$ satisfies, as $J\to\infty$,
$$
           n\ll J^2\left(\frac{\log\log J}{\log J}\right)^a .
                                                                    \tag{1}
$$
Consequently as $n\to\infty$,
$$
  \boxed{\qquad v_2(h_q(z))\gg
          \sqrt n\left(\frac{\log n}{\log\log n}\right)^{a/2}.
                                                               \qquad} \tag{2}
$$
For the actual odd endpoint $z=S^q y$ of every fixed positive odd
launch $y$, (2) holds with $q$ in place of $n$. The constants are
absolute. The table can still have a large rational denominator.

## 1. A covering bound for finite orders

Take $(p,b)=(2,3)$ or $(3,2)$, an integer $N\ge1$, and arbitrary
coefficients $c_1,\ldots,c_m\in\mathbb Q_p$. Define the set
$$
 \mathcal V(c)=\left\{v_p\left(\sum_{i=1}^m c_i b^{s_i}\right)
                 : s_i\in[0,N]\cap\mathbb Z\right\}\setminus\{\infty\}.
$$
For real $h\ge1$ let $K(c,h)$ be the minimum number of
half-open real intervals of length $h$ covering $\mathcal V(c)$.
In particular $K(c,1)$ counts distinct finite orders. Put
$$
 D_0=0,\qquad D_1=1,\qquad
 D_m=1+\sum_{k=2}^m D_{\lfloor m/k\rfloor}\quad(m\ge2).
$$
The sequence is increasing by induction. For $m\ge1$,
$$
       D_m\le m^\sigma,\qquad
       \boxed{\quad K(c,h)\le (100m)^{20m}
                     X^{1-1/D_m},\qquad X=\max(1,N/h).\quad}      \tag{3}
$$
Indeed the recurrence gives the first bound by induction since
$m^\sigma\sum_{k>m}k^{-\sigma}\ge
m(m/(m+1))^{\sigma-1}/(\sigma-1)>1$ for $m\ge2$.

We prove the covering bound by induction on $m$, with $N$ fixed and
all $h\ge1$ allowed. It is immediate for $m=1$. Suppose $m\ge2$
and write $M=\lfloor m/2\rfloor$, $A=(100m)^2$. For $1\le j\le M$
use the decreasing thresholds
$$
                 H_j=A h X^{1-D_j/D_m}.                         \tag{4}
$$
For a tuple of exponents with total order $v\in\mathcal V(c)$
write $v_I$ for the order of the sum over a nonempty subset $I$,
allowing $v_I=\infty$. Orders on all subsets use the same tuple.

**Orders already obtained on proper subsets.** Cover the union of
all $\mathcal V(c_I)$ for nonempty proper $I$, where $c_I$ is the
sublist on $I$. By induction the number of length-$h$ intervals is
at most
$$
          X^{1-1/D_m}\sum_{j=1}^{m-1}\binom mj(100j)^{20j}.      \tag{5}
$$
For every remaining tuple, $v_I<v$ for every nonempty proper $I$.
Equality was covered directly. If $v_I>v$, including infinite order,
the complementary subset would have order $v$.

**Orders near a small subsum.** Cover next all $v$ for which
$v-H_j\le v_I<v$ on some subset of size $1\le j\le M$.
Apply induction to $c_I$ at length $H_j$. Each of its intervals
enlarged to the right by $H_j$ needs at most $3H_j/h$ intervals
of length $h$. Since $\max(1,N/H_j)\le X^{D_j/D_m}$, the total
number needed is at most
$$
 \begin{aligned}
  \sum_{j=1}^M\binom mj 3(H_j/h)(100j)^{20j}
                 X^{(D_j-1)/D_m}
      &=3A X^{1-1/D_m}\sum_{j=1}^M\binom mj(100j)^{20j}.         \tag{6}
 \end{aligned}
$$
For all remaining tuples we have
$$
                v_I<v-H_j\qquad(1\le |I|\le j\le M).           \tag{7}
$$
This uses the monotonicity in (4).

## 2. Binning the remaining tuples

Start with the partition into singleton blocks. In every class we
construct, the differences inside each block $G$ are fixed. Use its
smallest label $i(G)$ as representative and put
$$
              d_G=\sum_{i\in G} c_i b^{s_i-s_{i(G)}} .
$$
Thus the full sum is $\sum_G d_G b^{s_{i(G)}}$. The block containing
1 always has representative 1.

At stage $j=1,\ldots,M$ subdivide the existing bins for the surviving
differences $s_{i(G)}-s_1$, except the identically zero one, into
intervals of at most
$$
                       W_j=\lfloor H_j/(8m)\rfloor
$$
consecutive integers. Initially the bin is $[-N,N]$. Use consecutive
pieces of width $W_j$ and a possible shorter last piece. No discarded
representative ever needs to be binned again.

Within each resulting class keep as finished for this stage the
tuples for which
$$
                         \min_G v_p(d_G)\ge v-H_j .               \tag{8}
$$
By (7) every surviving block of a finished tuple has size greater
than $j$. For the other tuples there is a further merger after
splitting them into at most $m^2$ subclasses. The same bins are
used throughout these mergers.

To prove the merger, normalize the list $(d_G)$ by its smallest
order, which is finite since the total order is finite. For all
tuples failing (8) the rows
$$
                        (b^{s_{i(G)}-s_1})_G
$$
pair with this one normalized list to order greater than $H_j$.
Subtract the bin minima in the exponents, absorbing powers of $b$
into the list as $p$-units. Every full column-size square determinant
has order greater than $H_j$, by replacing a column whose coefficient
is a unit by the pairing. Each determinant is now an ordinary integer
of absolute value at most
$$
                    m! b^{m W_j}<p^{H_j},
$$
using $H_j\ge(100m)^2$. Thus the columns have a nontrivial rational
dependence, also before the scaling. A nonempty class with a single
column cannot fail (8). Otherwise, in the dependence two terms must
tie for smallest $b$-order on each row. Their two labels fix the
difference of their exponents. Merging the corresponding blocks
preserves the required fixed differences and leaves one of their
representatives. This proves the merger assertion. In particular
the stopping test is allowed to vary with the target order $v$.

At the start of stage $j$ there are at most $\lfloor m/j\rfloor$
blocks, by the preceding stage. At the end of stage $M$ every
nonempty class has one block, since two blocks of size greater than
$M$ cannot fit. Its total order is fixed because the remaining
power of $b$ is a $p$-unit.

## 3. Counting classes

For a surviving difference the first bin count is at most
$1+(2N+1)/W_1\le 3X^{D_1/D_m}$. Subsequent subdivisions cost at most
$$
           1+W_{j-1}/W_j\le 3 X^{(D_j-D_{j-1})/D_m},
$$
using $H_j/(16m)\le W_j\le H_j/(8m)$. Consequently the total power
of $X$ charged for binning on a branch of the construction is at most
$$
 \begin{aligned}
  \frac1{D_m}\sum_{j=1}^M(\lfloor m/j\rfloor-1)(D_j-D_{j-1})
      &=\frac1{D_m}\sum_{k=2}^m D_{\lfloor m/k\rfloor}\\
      &=1-1/D_m .                                                \tag{9}
 \end{aligned}
$$
For the first equality sum $D_j-D_{j-1}$ over $j$ with $jk\le m$,
then sum over $k\ge2$.

There are at most $m-1$ mergers and $M$ finishes along a branch.
Recording these decisions, including the pair of labels at each
merger, takes at most $(1+m^2)^{2m}$ possible records, allowing
padding by finish symbols. For each record the bin counts above
multiply, with the constant 3 used at most $m(1+\log m)$ times by
the harmonic sum bound. The final number of intervals for this
part is therefore at most $(100m)^{8m}X^{1-1/D_m}$.

This part and (5)–(6) fit within (3). Explicitly, with $C_j=(100j)^{20j}$,
$$
 \frac1{C_m}\sum_{j=1}^{m-1}\binom mj C_j
    \le \sum_{r=1}^{m-1}\left(\frac{m}{(100m)^{20}}\right)^r
    \le \frac{2m}{(100m)^{20}} .
$$
Even multiplication by $1+3A$ leaves room for the final part.
This proves (3). There was no restriction on the heights of the
coefficients or on the largest finite order attained.

## 4. Application to the binary reading

Assume $n>0$ and take the positive numerators and division counts
of [Dyadic §3](DYADIC.md), so that
$$
       n=\sum_{k=K}^J r_k,\qquad
       3^{r_{k+1}}A_{k+1}=A_k+2^k,\qquad
       0<A_k<2^k,\quad v_2(A_k)=\nu,\quad
       r_k\le\rho k,\quad \rho=\log_3 2 .
$$
For $K\le k\le J-m$ put $s_i(k)=\sum_{a=1}^i r_{k+a}$. Fix
$\eta=1/4$. For $m^2=o(J)$ the determinant in Dyadic §3 places
the starts with $s_m(k)\ge\rho k+\eta J$ into at most
$(20m^2/\eta)^m$ classes. On each, $A_k/2^k$ is a fixed rational
linear combination of the $m$ powers $3^{s_i(k)}$, $0\le i<m$.
Its order $\nu-k$ is distinct for each start. Apply (3) with
$h=1$ and $N=mJ$. The total number $E$ of such starts satisfies
$$
        E\le (80m^2)^m(100m)^{20m}(mJ)^{1-1/m^\sigma}.          \tag{10}
$$
Choose $m=\lfloor c(\log J/\log\log J)^a\rfloor$ for a sufficiently
small absolute $c>0$. The first two factors contribute $O(m\log m)$
to the logarithm, whereas
$$
            \frac{\log(mJ)}{m^\sigma}
              \sim \frac{m\log m}{a c^{1+\sigma}} .
$$
Thus $E=o(J/m)$. Summing all windows as in Dyadic §4 gives
$$
           mn\le 2m^2 J+(\rho/2+\eta)J(J+1)+mJE ,
$$
which proves (1). For $J\le n\to\infty$ the crude bound $n=O(J^2)$
ensures $\log J\asymp\log n$ and $\log\log J\sim\log\log n$,
and $J>n$ gives a stronger conclusion. Every summand in the reverse
expansion of Two places has order $2J$, with only finitely many
histories at bounded cost. This proves (2). Finally $S(x)+1\le
3(x+1)/2$ gives $n\ge\rho q-O_y(1)$ at $z=S^q y$, as required.
