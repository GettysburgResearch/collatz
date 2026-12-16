# A larger window by separating the small subsums

**Proposed theorem.** Combine [the local graph estimate](ADIC_GRAPH.md)
with [the box argument](DYADIC.md). Neither input by itself gives
the window length used here. All unscripted logarithms are natural.

Let $z\ge1$ be any ordinary integer and
$n=q-\lceil\log_3(2z+1)\rceil$. For every reverse history of
[Two places §2](../dual/TWO_PLACES.md) of depth $q$ and binary cost
$J=\sum j_i$, uniformly as $J\to\infty$,
$$
    n\ll J^2\left(\frac{\log\log\log J}{\log\log J}\right)^2 .
                                                                    \tag{1}
$$
In particular, as $n\to\infty$,
$$
 \boxed{\qquad v_2(h_q(z))\gg
             \sqrt n\,\frac{\log\log n}{\log\log\log n}.\qquad} \tag{2}
$$
For the actual $q$-th odd endpoint $z=S^q y$ of any fixed positive
odd $y$, this holds with $q$ in place of $n$. No growth or escape
assumption on the trajectory is needed. The implied constant is
absolute. This still gives no comparison with the full rational
denominator of the table.

## 1. Distinct orders with a tunable cutoff

Take $(p,b)=(2,3)$ or $(3,2)$, integers $N\ge1$, $B\ge2$, and
put
$$
 \begin{aligned}
 L&=\max(16,B,\lceil\log_2(2N)\rceil),&
 U&=\lceil L^{B^{CB}}\rceil,\\
 \delta_m&=(B+1)^{-(m-1)/B},&
 C_m&=(100m)^{12m^2}.
 \end{aligned}
$$
Here $C\ge1$ is the absolute constant in [the local graph
estimate](ADIC_GRAPH.md), enlarged if necessary.
For **arbitrary** $c_1,\ldots,c_m\in\mathbb Q_p$, the number of
distinct finite orders
$$
            v_p\left(\sum_{i=1}^m c_i b^{s_i}\right),
                \qquad s_i\in[0,N]\cap\mathbb Z,
$$
is at most
$$
                    C_m U^m N^{1-\delta_m}.                       \tag{3}
$$
The cutoff $B$ remains fixed throughout the induction proving (3),
even when the number of terms drops below $B$.

For $m=1$ the claim is immediate. Otherwise we may assume some
coefficient is nonzero and translate all orders by normalizing its
list to $\min_i v_p(c_i)=0$. Use the threshold and spacing
$$
    H=(100m)^3 U\lceil N^{1-\delta_m}\rceil,\qquad
    D=\lfloor H/(m+1)\rfloor .
$$
The number of finite orders below $H$ is at most $H$. For higher
orders choose an interval $[jD,(j+1)D)$ containing no coefficient
order, among $0\le j\le m$. Thus $j\ge1$. Set
$A=\{i:v_p(c_i)<jD\}$, $r=|A|$. The whole sum over $A$ has order
at least $(j+1)D$, since the remaining terms all have at least this
order. We have $r\ge2$ if there are any such tuples.

**Small subsum.** First take all these tuples admitting some
$S\subseteq A$, $2\le |S|\le B$, such that
$$
                v_p\left(\sum_{i\in S}c_i b^{s_i}\right)
                               \ge jD+D/2 .                      \tag{4}
$$
After normalizing the coefficients on $S$ the order is at least
$D/2\ge U$. By the local graph estimate this imposes one of at most
$U$ equations $s_i-s_l=a$ for that set $S$. Each equation merges
two terms into one, with a fixed new coefficient in $\mathbb Q_p$
and a representative exponent still in $[0,N]$. Summing over all
subsets, the induction bound on the number of orders here is
$$
                 2^m U C_{m-1} U^{m-1} N^{1-\delta_{m-1}} .      \tag{5}
$$
This part has paid no power of $N$ for binning the exponents.

**No small subsum.** Fix $i_0\in A$. Partition each difference
$s_i-s_{i_0}$, $i\in A\setminus\{i_0\}$, into intervals of
$W=\lfloor D/(8m)\rfloor$ consecutive integers. The number of boxes
is at most
$$
                     ((100m)^2 N^{\delta_m})^{r-1},              \tag{6}
$$
since $W\ge H/(64m^2)$ and at most $1+(2N+1)/W$ bins are needed
for one difference. The estimate also works when $H>N$.

Inside a box partition $A$ into blocks $G$, initially singletons,
with all differences inside each block fixed on the current class.
Use a representative $i(G)$ and coefficient
$$
       d_G=\sum_{i\in G} c_i b^{s_i-s_{i(G)}} .
$$
If the smallest order of $d_G$ is below $jD+D/2$, there is a
further merger on at most $m^2$ subclasses. Indeed the pairing of
the row $(b^{s_{i(G)}-s_{i_0}})_G$ with the normalized coefficients
has order greater than $D/2$. Subtract the bin minima from the
exponents, absorbing the change into the coefficients by $p$-units.
Every full column-size square minor is divisible by $p$ to order
greater than $D/2$, by replacing a column whose coefficient is a
unit with the pairing. But it is now an ordinary integer of size
at most
$$
                   m! b^{m W}<p^{D/2}.
$$
Thus there is a fixed rational dependence on the columns, including
before the scaling. Two terms of this dependence must tie for
smallest $b$-order on each row. Their labels fix a difference of
exponents, giving the stated merger. If there is only one column,
a nonempty class cannot meet this low-order condition.

Use the original bins throughout. There are at most $m^{2m}$
terminal classes per box. At termination every block has order
at least $jD+D/2$. A singleton is impossible by the choice of $A$,
and every block of size $2$ through $B$ was excluded in (4).
Consequently $r\ge B+1$ and there remain at most
$$
                 d=m-r+\lfloor r/(B+1)\rfloor
$$
terms including the inactive ones. Then $1\le d<m$ and
$$
     \log(\delta_d/\delta_m)
       =\frac{m-d}{B}\log(B+1)
       \ge \frac{r\log(B+1)}{B+1}\ge\log r ,
$$
using the decrease of $\log t/t$ for $t\ge3$. Applying induction to
the merged form (with zeros added if necessary) and multiplying by
(6) and $m^{2m}$ therefore still costs at most the power
$N^{1-\delta_m}$. The remaining constants for the three parts fit
in (3), since
$$
       2(100m)^3+
          (2^m+(100m)^{2m}m^{2m}) C_{m-1}\le C_m .
$$

## 2. The window length and the moving endpoint

Use the positive numerators and division counts of
[Dyadic §3](DYADIC.md). In particular
$$
 n=\sum_{k=K}^J r_k,\qquad
 3^{r_{k+1}} A_{k+1}=A_k+2^k,\quad
 0<A_k<2^k,\quad v_2(A_k)=\nu,\quad r_k\le\rho k,\qquad
 \rho=\log_3 2 .
$$
We can assume $n>0$. For $K\le k\le J-m$ write
$s_i(k)=\sum_{a=1}^i r_{k+a}$. Fix $0<\eta<1/2$.
If $m^2=o(J)$, Dyadic §3 partitions the starts satisfying
$s_m(k)\ge\rho k+\eta J$ into at most $(20m^2/\eta)^m$ classes,
on each of which $A_k/2^k$ is a fixed rational linear combination
of the $m$ powers $3^{s_i(k)}$, $0\le i<m$. The orders $\nu-k$
are distinct. Thus the number $E$ of these starts obeys
$$
         E\le(20m^2/\eta)^m C_m U^m (mJ)^{1-\delta_m}            \tag{7}
$$
by (3) with $N=mJ$.

For $l=\log\log J$ take
$$
 B=\left\lfloor\frac{l}{8C\log l}\right\rfloor,\qquad
 m=\left\lfloor\frac{B l}{2\log(B+1)}\right\rfloor .
$$
For sufficiently large $J$ we have $B\ge2$,
$m\asymp(l/\log l)^2$ and $B^{CB}\le e^{l/8}$. Hence
$\log U=O(l e^{l/8})$, while
$\delta_m\log(mJ)\ge e^{l/2}$. The log of the prefactors in (7)
is $O_\eta(m^2\log m+m l e^{l/8})=o(e^{l/2})$, so $E=o(J/m)$.
Summing the sliding windows as in Dyadic §4 gives
$$
       m n\le 2m^2 J+(\rho/2+\eta)J(J+1)+mJE .
$$
This proves (1). For $J\le n\to\infty$ the crude bound $n=O(J^2)$
makes both iterated log factors at $J$ asymptotic to those at $n$,
and $J>n$ gives a stronger conclusion. Each summand of the binary
expansion in Two places has order $2J$, with only finitely many
histories at bounded cost. This proves (2). Finally,
$S(x)+1\le3(x+1)/2$ implies $n\ge\rho q-O_y(1)$ at $z=S^q y$,
which proves the moving-endpoint assertion.
