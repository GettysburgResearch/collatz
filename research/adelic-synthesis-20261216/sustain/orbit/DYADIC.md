# Repeated rank drops in a single box of exponents

**Proposed unconditional improvement of [Binary](../audit/BINARY.md).**
The determinant on exceptional windows in that note is also the
starting point here. The new estimate is for the number of distinct
orders of an arbitrary rational linear combination of powers of three.
It allows a full $\log\log$ gain in the squared cost, with no
$\log\log\log$ divisor.

Let $z\ge1$ be an ordinary integer, $b=\lceil\log_3(2z+1)\rceil$
and $n=q-b$. Every admissible history of depth $q$ and total binary
cost $J=\sum_{i=1}^q j_i$ in [Two places](../dual/TWO_PLACES.md)
satisfies, uniformly as $J\to\infty$,
$$
   \boxed{\qquad
     n\ \le\ \left(\frac{\log 2}{4}+o(1)\right)
                       \frac{J^2}{\log\log J}.
   \qquad}                                                      \tag{1}
$$
All unscripted logarithms are natural. Consequently the rational
table in that note satisfies, uniformly for $n\to\infty$,
$$
       v_2(h_q(z))\ \ge          \left(\frac4{\sqrt{\log 2}}-o(1)\right)
                           \sqrt{n\log\log n}.                  \tag{2}
$$
For a fixed positive odd launch $y$ and the next-odd map $S$,
$$
       v_2(h_q(S^q y))\ \ge          \left(\frac4{\sqrt{\log 3}}-o(1)\right)
                           \sqrt{q\log\log q}.                  \tag{3}
$$
This is still short of a linear bound and does not control the real
denominator of the table.

## 1. A bound independent of the heights of the coefficients

Fix rational numbers $c_1,\ldots,c_m$ and an integer $N\ge1$.
For $0\le s_i\le N$ integral, the number of distinct **finite**
orders
$$
                 v_2\!\left(\sum_{i=1}^m c_i3^{s_i}\right)
$$
is at most
$$
 \boxed{\qquad
       C_m N^{1-\delta_m},\qquad
       C_m=(100m)^{12m^2},\qquad \delta_m=3^{(1-m)/2}.
 \qquad}                                                       \tag{4}
$$
The exponent is obtained by merging several columns at each scale.
When all the mergers in a group give disjoint pairs, the relative
exponents of those pairs can be recovered independently of the box.

We use induction on $m$. For $m=1$ there is at most one order.
Remove zero coefficients and multiply all coefficients by a common
power of two so that $\min_i v_2(c_i)=0$. Assume $m\ge2$ and set
$$
                  H=\lceil N^{1-\delta_m}\rceil .
$$
We have $N\le H^3$. If $H<(100m)^3$, the bound follows from the
trivial count $(N+1)^m$. Otherwise at most $H$ nonnegative orders are
below $H$. We consider the remaining tuples.

Put $D=\lfloor H/(m+1)\rfloor$. Of the $m+1$ intervals
$[jD,(j+1)D)$, $0\le j\le m$, choose one containing no coefficient
order. We have $j\ge1$. Let $A$ consist of the $r$ indices with
$v_2(c_i)<jD$, called active. The other coefficients have order at
least $(j+1)D$, so the **active sum alone** has order at least
$(j+1)D$ on the tuples under consideration. Thus $r\ge2$, or there
are no such tuples.

Fix one $i_0\in A$ and bin each of the other $r-1$ differences
$s_i-s_{i_0}$ into intervals of
$B=\lfloor D/(8m)\rfloor$ consecutive integers in $[-N,N]$. There
are at most
$$
                     ((100m)^2 N/H)^{r-1}                       \tag{5}
$$
boxes, since $B\ge H/(64m^2)$ and $H\le N$.
No inactive exponent is binned.

## 2. Merging in the same box

Start with all active indices as singleton blocks. Within a given
class of tuples, a block $G$ has a representative $i(G)$ and fixed
differences $a_i=s_i-s_{i(G)}$ for $i\in G$. Its new coefficient
is $b_G=\sum_{i\in G} c_i3^{a_i}$. Whenever
$$
                  \min_G v_2(b_G)<jD+D/2,                      \tag{6}
$$
the block representatives can be merged further after splitting
the class into at most $m^2$ subclasses. Zero coefficients have
infinite order here.

Indeed, the rows
$$
                   (3^{s_{i(G)}-s_{i_0}})_G
$$
give the active sum divided by $3^{s_{i_0}}$ when paired with
the block coefficients. Divide the coefficients by the power of
two at their least order. The pairing now has order greater than
$D/2$, and one normalized coefficient is a unit at two. Divide
each column by three to the power at its bin minimum, absorbing
the reciprocal change into the coefficients. These scalings are
2-adic units. All entries are now integers at most $3^B$.
Every full column-size square determinant has 2-order greater
than $D/2$, by replacing a column with unit coefficient by the
pairing. Its absolute value is at most
$$
                 m!3^{mB}<2^{D/2},
$$
using $H\ge(100m)^3$. Thus the columns are rationally dependent,
also before scaling.

Take one fixed nonzero rational dependence among the columns.
On every row, two nonzero terms must tie for smallest 3-order.
Choosing that pair fixes the difference of their exponents, given
by the difference of the coefficient orders. This proves the
subclass and merger assertion. A dependence with just one term
would mean the class is empty.

Continue until (6) fails. We have used the **same original bins**
throughout. There are at most $m^{2m}$ terminal classes in a box.
Every terminal block has size at least two since a singleton would
satisfy (6).

If at least one block has size at least three, then at most
$\lfloor(r-1)/2\rfloor$ active blocks remain. On that class the
original sum is a fixed rational linear form in at most
$$
                          d=m-\lfloor r/2\rfloor-1
$$
powers of three, still with exponents in $[0,N]$. This includes
all inactive terms. By induction and (5) the total number of such
orders is at most
$$
        ((100m)^2 N/H)^{r-1}m^{2m} C_d N^{1-\delta_d}.          \tag{7}
$$
Here $r\ge3$, and
$$
         \delta_d/\delta_m
            =3^{(\lfloor r/2\rfloor+1)/2}\ge r .
$$
For this last inequality check $r=3,4,5$ and increase by two at
a time. Thus the power of $N$ in (7) is at most $1-\delta_m$.

If instead **every terminal block is a pair**, the difference within
each pair is already determined by its two labels, independently of
all bins. For a pair $i,l$, the condition
$$
            v_2(c_i+c_l3^a)\ge jD+D/2,\qquad
                     a=s_l-s_i\in[-N,N],
$$
allows at most one $a$. Otherwise subtraction and $v_2(c_l)<jD$
would give $v_2(3^{a-a'}-1)>D/2$. For a nonzero integer $h$ one has
$v_2(3^h-1)\le2+\log_2|h|$ by successive squaring, also for negative
$h$ since 3 is odd. Here $D/2>2+\log_2(2N)$ by
$N\le H^3$ and $H\ge(100m)^3$.

There are at most $m^m$ pairings. For each pairing apply the
induction hypothesis to the combined coefficients, **without**
the factor in (5). This contributes at most
$m^m C_{m-r/2} N^{1-\delta_{m-r/2}}$. Together with (7) and the
orders below $H$ this proves (4), since
$$
           2+\big((100m)^{2m}m^{2m}+m^m\big)C_{m-1}\le C_m .
$$

## 3. Windows with many ternary divisions

Use the variables of [Binary §1](../audit/BINARY.md), recalled here
for clarity. Write the positive dyadic from Two places as $D'/2^k$,
where $k$ is the current binary cost. Each unit of binary cost replaces
$D'$ by $D'+2^k$ and increases $k$ by one. Each ternary step divides
$D'$ by three. At date $b$ the cost is $K$ and $0<D'<2^K$ if
$q>b$. The inequality follows since the dyadic decreases by a factor
of at least three while it is at least one, stays below one once
there, and equality to one at $b$ would give the nondyadic $1/3$
at the next date. Strict positivity is essential.

Let $r_k$ count the remaining ternary steps at cost $k$, and $A_k$
be the integer numerator after those divisions. As in Binary,
$$
\begin{gathered}
 n=\sum_{k=K}^J r_k,\qquad
 0<A_k<2^k,\qquad v_2(A_k)=\nu\ \text{independent of }k,\\
             3^{r_{k+1}}A_{k+1}=A_k+2^k,\qquad
                    r_k\le\rho k,\quad\rho=\log_3 2 .
\end{gathered}                                                  \tag{8}
$$
The order stays fixed because the added powers of two have strictly
higher order. We may assume $J$ large.

Fix $0<\eta<1/2$ and $m\ge2$ with $m^2=o(J)$.
For $K\le k\le J-m$ write $s_i(k)=\sum_{a=1}^i r_{k+a}$.
Call a start exceptional when
$$
                       s_m(k)\ge \rho k+\eta J.                 \tag{9}
$$
We retain the actual starting cost $k$ for the leading constant.
Iterating (8) gives
$$
     \frac{A_k}{2^k}+\sum_{i=0}^{m-1}2^i 3^{s_i(k)}
                  =3^{s_m(k)} A_{k+m}/2^k .                    \tag{10}
$$

Group exceptional starts into intervals of $\lfloor\eta J/4\rfloor$
consecutive integers for $k$, and of $\lfloor\eta J/(4m)\rfloor$
for each $s_i(k)$, $1\le i<m$. Since $s_i(k)\le mJ$, there are
at most $(20m^2/\eta)^m$ groups for large $J$.

In each group the first column $A_k/2^k$ of (10) is in the
rational span of the columns $3^{s_i(k)}$. To verify this, divide
the latter by the powers of three at their interval minima, and
take a maximal independent set of the scaled columns. Any square
minor using these columns and the first column can replace the
latter by the right side of (10) without changing its value.
Thus its 3-order is at least $\rho k_{\min}+\eta J$ for the
minimum start in the group. Multiplication by $2^{k_{\max}}$
clears all denominators. The absolute size of the resulting
integer, using the original first column, is at most
$$
 (m+1)!\,2^{k_{\max}}3^{\eta J/4}
                     <3^{\rho k_{\min}+\eta J},
$$
since $k_{\max}-k_{\min}\le\eta J/4$ and $m^2=o(J)$.
Thus all such minors vanish as required.

The orders $v_2(A_k/2^k)=\nu-k$ are distinct. Applying (4) to
the fixed linear form on each group shows that the exceptional
count is at most
$$
            E=(20m^2/\eta)^m C_m (mJ)^{1-\delta_m}.             \tag{11}
$$

## 4. Averaging the actual starting cost

Summing $s_m(k)$ over **all** window starts counts every $r_k$
$m$ times except at most $2m$ boundary terms, each of size at
most $J$. Equations (8)–(11) imply
$$
 m n\le 2m^2 J+\frac{\rho}{2}J(J+1)+\eta J(J+1)+m J E .
$$
For any fixed $0<\varepsilon<1/2$ take
$$
       m=\left\lfloor(1-\varepsilon)
                      \frac{\log\log J}{\log\sqrt3}\right\rfloor .
$$
Then $\delta_m\log J\ge(\log J)^\varepsilon$, while the logarithm
of the prefactors in (11) is $O_\eta(m^2\log m)$. Thus $E=o(J/m)$.
Sending $\eta$ and $\varepsilon$ to zero yields (1), since
$(\rho/2)\log\sqrt3=(\log 2)/4$.

Finally $n\to\infty$ forces $J\to\infty$ by (8). For $J\le n$
we have $\log\log J\sim\log\log n$ by (8), and $J>n$ gives a
stronger bound. Inverting (1) and using the order $2J$ of each
summand in the reverse expansion, with only finitely many histories
at any bounded cost, proves (2). For (3) use
$n\ge(\log_3 2)q-O_y(1)$ as in Two places.
