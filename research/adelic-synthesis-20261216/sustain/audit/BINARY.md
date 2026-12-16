# More binary precision from the number of distinct orders

**PROPOSED.** For an ordinary integer $z\ge1$ put
$b=\lceil\log_3(2z+1)\rceil$ and $n=q-b$.
The rational table of [Two places](../dual/TWO_PLACES.md) satisfies
the effective bound
$$
 \boxed{\qquad v_2(h_q(z))\gg
       \sqrt{\frac{n\log\log n}{\log\log\log n}}
                  \qquad(n\to\infty).\qquad}                     \tag{1}
$$
This is uniform in z, taking $v_2(0)=+\infty$. For a fixed positive
odd y and the next-odd map S the same bound with q replacing n
holds at $z=S^q y$, since $n\ge q\log_3 2-O_y(1)$ by Two places.
We give finite bounds in (3) and (7) below. The argument counts
how many distinct binary orders a linear combination of powers of
three can have. It needs no estimate on the largest such order.

## 1. Interleave binary additions and ternary divisions

A history in [Two places (6)](../dual/TWO_PLACES.md) has digits
$j_i\ge0$ with $J=\sum_{i=1}^q j_i$. It contributes
$(-9)^q4^J$ in the binary completion. Its positive dyadics satisfy
$$
       d_0=2z+1,\qquad
       d_i=\frac{1+2^{-j_i}(d_{i-1}-1)}3 .
$$
As long as $d_{i-1}\ge1$ we have $d_i\le d_{i-1}/3$, and once
below one the process stays below one. Thus $d_b\le1$ if $q>b$.
Equality would force $d_{b+1}=1/3$, impossible for a dyadic.
We may therefore assume $0<d_b<1$.

Write the current d as $D/2^k$, with k the accumulated digit sum.
Increasing k by one before division replaces D by $D+2^k$, and
a ternary division replaces D by $D/3$. Applying $j_i$ increases
and one division realizes the displayed update. Every intermediate
D is a positive integer, since the divisions give dyadics and the
other steps are additions. D is even after the very first increase,
since $D_0=2z+1$ is odd and the first addition is one. Earlier
divisions by three preserve oddness. At date b let
$K=\sum_{i\le b}j_i$. Necessarily $K\ge2$ since $0<D<2^K$ then.

After date b this strict upper bound $D<2^k$ persists. If
$\nu=v_2(D)$ at b then $1\le\nu<K$ and all subsequent orders
remain $\nu$, since each addition is by a strictly higher power
of two and division by three preserves order.

Group the remaining n divisions by the number k of increases so
far. Write $r_k$ for their count and $A_k$ for D after them,
including the case $r_k=0$. For $K\le k\le J$ we have
$$
   n=\sum_{k=K}^J r_k,\qquad
   0<A_k<2^k,\quad v_2(A_k)=\nu,\qquad
   3^{r_{k+1}}A_{k+1}=A_k+2^k \quad(k<J).                        \tag{2}
$$
At each k the numerator before division is below $2^k$ while
$A_k\ge2$. This alone gives
$$
   n\le\sum_{k=1}^{J-1}\lfloor k\log_3 2\rfloor
                    \le\tfrac12(\log_3 2)J(J-1) .               \tag{3}
$$
For example, a violation of (3) with $J=j$ implies
$v_2(h_q(z))\ge2(j+1)$ for $j\ge1$. In particular at a fixed
launch y the elementary estimate already gives
$\liminf v_2(h_q(S^q y))/\sqrt q\ge 2\sqrt2$.

## 2. Distinct orders of a short sum

For fixed rational coefficients $c_1,\ldots,c_m$ and integers
$0\le s_i\le N$, $N\ge1$, consider the finite orders
$$
          v_2\!\left(\sum_{i=1}^m c_i 3^{s_i}\right).
$$
The number of **distinct** values is at most
$$
             C_m N^{1-1/m!},\qquad C_m=(100m)^{3m^2}.             \tag{4}
$$
The coefficients may be different for every application and
there is no height restriction on them.

For $m=1$ this is immediate. Suppose $m\ge2$ and some coefficient
is nonzero. Multiply them by a common power of two to make their
least order zero. This translates the set of finite orders.
Replace each $s_i$ by $s_i-s_m+N$. This multiplies each sum by an
odd rational unit, leaving every order unchanged. Now the last
exponent is fixed at N and the others lie in $[0,2N]$.

Set $H=\lceil N^{1-1/m!}\rceil$. If $H<4m^2$ the trivial count
$(N+1)^m$ suffices since $N\le16m^4$. Otherwise there are at
most H orders less than H. Partition each of the first $m-1$
exponents into intervals of $\lfloor H/(4m)\rfloor$ consecutive
integers, using at most $(32mN/H)^{m-1}$ boxes in total.

In each box subtract the left endpoint in each column, including
the fixed N in the last column, absorbing the powers of three
into the coefficients. Consider the rows $(3^{s_i'})_{1\le i\le m}$
of resulting exponents whose linear form has order at least H.
Every square determinant of m such rows is divisible by $2^H$,
since one coefficient is a binary unit. Its absolute value is
at most $m!3^{H/4}<2^H$ using $H\ge4m^2$. Thus the rows have
rational rank less than m. Eliminate one column by a fixed
rational relation in the box. The linear form on these rows now
has at most $m-1$ terms with exponents in $[0,H]$.

The induction hypothesis bounds the total number of orders by
$$
 H+C_{m-1}(32mN/H)^{m-1}H^{1-1/(m-1)!}.
$$
Writing $\delta=1/m!$, the exponent of N in the second term is
at most
$$
       (m-1)\delta+(1-\delta)(1-m\delta)
           =1-2\delta+m\delta^2\le1-\delta .
$$
Here $H\ge N^{1-\delta}$ and the net exponent of H is negative.
The constants are covered by
$2+C_{m-1}(32m)^{m-1}\le C_m$. This proves (4).

## 3. Blocks with many ternary divisions

Fix an integer $m\ge2$ with $16m^2\le J$. At an index
$K\le k\le J-m$ set
$$
       s_i(k)=\sum_{a=1}^i r_{k+a},\qquad 0\le i\le m .
$$
Call k exceptional if $s_m(k)\ge2J$. Telescoping (2) gives
$$
     A_k+\sum_{i=0}^{m-1} 2^i\big(2^k3^{s_i(k)}\big)
                              =3^{s_m(k)}A_{k+m}.                 \tag{5}
$$

By (3)'s individual bound, every $s_i(k)$ is at most $mJ$.
Group the exceptional indices according to intervals of
$\lfloor J/(4m)\rfloor$ consecutive integers for the $m-1$
coordinates $s_1,\ldots,s_{m-1}$. This uses at most
$(20m^2)^{m-1}$ boxes. In a nonempty box consider the columns
$Z_i(k)=2^k3^{s_i(k)}$ for $0\le i<m$ on these indices. We claim
that the column $A_k$ lies in their rational span.

Choose r independent columns spanning the $Z_i$. Divide each
chosen column by the power of three corresponding to its
interval's left endpoint. These columns are integral. If the
claim fails there is a nonzero determinant D of these r columns
and $A_k$ on $r+1$ rows. Let U be the sum of their row indices k.
In each determinant term at least $2^{U-J}$ divides the product,
since only the $A_k$ entry can lose the corresponding factor
$2^k$. On the other hand, adding any rational linear combination
of the $Z_i$ to the last column leaves D unchanged. Replacing
$A_k$ by the right side of (5) therefore proves $3^{2J}\mid D$.
These two divisibility bounds contradict
$$
  2^{U-J}3^{2J}\le |D|
       \le (r+1)!\,2^U 3^{rJ/(4m)}
       <2^{U-J}3^{2J},
$$
where the upper bound uses the **original** $A_k<2^k$ and the
last inequality uses $r\le m$, $16m^2\le J$.
This proves the claim even if the $Z_i$ were initially dependent.

Within a box, then, $A_k/2^k$ is one fixed rational linear form
in the $3^{s_i(k)}$. Its binary order $\nu-k$ is different on
every row by (2). Applying (4) with $N=mJ$ and summing the boxes
bounds the number of exceptional k by
$$
       (20m^2)^{m-1} C_m (mJ)^{1-1/m!}
                         \le (100m)^{5m^2}J^{1-1/m!}.             \tag{6}
$$

## 4. The uniform bound

Split $r_{K+1},\ldots,r_J$ into disjoint blocks of m terms and
a final remainder. Together with $r_K$ the remainder costs at
most $mJ$. The nonexceptional blocks cost at most $2J^2/m$.
Each exceptional block costs at most $mJ$, so (6) gives
$$
 \boxed{\quad n\le \frac{3J^2}{m}+
                  (100m)^{6m^2}J^{2-1/m!}
                  \qquad(m\ge2,\ 16m^2\le J).\quad}              \tag{7}
$$
In particular for all sufficiently large J choose
$$
             m=\left\lfloor
                  \frac{\log\log J}{2\log\log\log J}
                \right\rfloor .
$$
Then $m!\le m^m\le\sqrt{\log J}$ and
$m^2\log(100m)=o(\sqrt{\log J})$. The second term of (7)
is $o(J^2/m)$. It follows that
$$
             n\ll J^2\,\frac{\log\log\log J}{\log\log J}.
$$
For $J\le n$, (3) gives $J\gg\sqrt n$, so the iterated log factors
are comparable with those at n. For $J>n$ the desired lower bound
on J is immediate. Every history therefore has
$J\gg\sqrt{n\log\log n/\log\log\log n}$. Since only finitely many
histories occur at each J, summing $(-9)^q4^J$ in the binary
completion proves (1).

The argument needs positivity of d after the initial transient.
The exceptional input $z=-1/2$ has $d_0=0$ and is excluded.
The bound concerns a single local order and does not control
the reduced real denominator of the table.
