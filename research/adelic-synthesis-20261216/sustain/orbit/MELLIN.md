# Two sparse frequencies and uniform counts at fixed excess

**Proposed estimates.** Keep the centered integer row $e_q(z,k)$
of [Reciprocity](../dual/RECIPROCITY.md). Its mean is zero except
on four residues. Both its mean and its alternating mean vanish on
all but six residues, all lifting $-1$ or $-1/2$ at the preceding
depth. A separate estimate on the entire row gives, uniformly in
the excess halving count $k$ and the endpoint $z$,
$$
             |e_q(z,k)|\le C^q q!\,3^{q(q-1)/4}.                 \tag{1}
$$
As a consequence, for every fixed $P\ge1$ we obtain a uniform
expansion for the uncentered counts on units. For
$q>P$ and $k\ge C_P q^2 3^{q/4}$ it reads
$$
 \boxed{\quad
 m_q a_{q,k}(z)=\sum_{j=0}^{P-1}c_j(z)\binom{k+q-j-1}{q-j-1}
           +O_P\!\left(\binom{k+q-P-1}{q-P-1}\right),
 \qquad c_0=1 .\quad}                                          \tag{2}
$$
Here $m_q=2\cdot3^{q-1}$ and $c_j$ reads only $z\bmod3^{j+1}$.
In particular the relative error from the uniform count on units
is $O(q/k)$ in the stated range with $P=1$. This range is far above
the linear excess relevant to a single putative escaping launch.

## 1. The recurrence and the two exceptional modes

Recall that $a_{q,k}(z)$ counts the $q$ inverse steps
$x\mapsto(2^{1+i}x-1)/3$ from $z$, with all intermediate points
in $\mathbb Z_3$, each $i\ge0$ and total excess $\sum i=k$. For
$k\ge0$ the centered count is
$$
             e_q(z,k)=3a_{q,k}(z)-\sum_{l=0}^k a_{q-1,l}(z).
$$
Use the period $m_q$ to extend it to all $k$. At $q\ge2$ each
column has sum zero over the three lifts from depth $q-1$,
vanishes on nonunits, and satisfies
$$
 e_q(k)=Ue_q(k-1)+Je_{q-1}(k),\quad e_q(-1)=0,                 \tag{3}
$$
where $Uf(z)=f(2z)$ and
$Jf(z)={\bf1}_{2z\equiv1\bmod3} f((2z-1)/3)$.
These facts follow from [Reciprocity §§1–2](../dual/RECIPROCITY.md).
In particular (3) holds at the wrap of the period as well.

For $\epsilon=1,-1$ put
$$
    f_q^\epsilon(z)=\frac{2}{m_q}\sum_{0\le k<m_q}
                                      \epsilon^k e_q(z,k).
$$
Put $N=3^{q-1}$, $u_j=(jN-1)/2$ for $j=1,3,5$, and
$v_j=jN-1$ for $j=1,2,3$. At every $q\ge2$, the complete list
of possibly nonzero entries is
$$
\begin{array}{c|rrr|rrr}
        &u_1&u_3&u_5&v_1&v_2&v_3\\ \hline
 (-1)^q f_q^+ & 1&0&-1&1&-1&0\\
 f_q^-        & 1&-2&1&-1&-1&2
\end{array}                                                     \tag{4}
$$
The superscripts denote the sign $\epsilon$. In particular the mean
is supported on $1,2,5,7$ at depth two and $4,8,17,22$ at depth
three, with doubled values $1,1,-1,-1$ and $-1,-1,1,1$ respectively
in those orders.

To prove (4), averaging over the complete period in (3) gives
$$
                (1-\epsilon U) f_q^\epsilon = J f_{q-1}^\epsilon.
                                                                    \tag{5}
$$
The preceding period divides $m_q$ and is even. On functions with
zero sums on triples of lifts, (5) has at most one solution.
Indeed a homogeneous solution is invariant under $U^{m_{q-1}}$,
which cycles the three lifts of each unit, and the functions here
vanish on nonunits. At depth one the doubled means on $0,1,2$
are $(-2,1,1)$ and $(0,-3,3)$. Substitution gives the two rows
at depth two.

For $q\ge3$ let $b_q(j)$ denote the asserted value at $v_j$,
with j read modulo three. The asserted value at $u_j$ is
$\epsilon b_q(j)$, consistent with (5) since $2u_j=v_j$ modulo
$3N$. Use primes on u and v for the preceding depth. At $z=v_j$,
the argument of J is $v'_{2j}$, and at $2z=u_j$ it is $u'_j$.
These two sets of z are disjoint since their overlap would imply
$N\mid3$. They exhaust the possible support of the right side.
Thus (5) reduces to
$$
        b_q(j)=b_{q-1}(2j),\qquad
                -b_q(j)=\epsilon b_{q-1}(j),
$$
both immediate from (4). The displayed rows have zero lift sums,
which completes the induction.

For instance, if $1\le z<(N-1)/2$, the polynomial
$E_q(z,t)=\sum_{0\le k<m_q}e_q(z,k)t^k$ is divisible by
$1-t^2$ in $\mathbb Z[t]$. For any fixed positive odd launch y
the actual endpoint $z=S^q y$ lies in this range eventually,
since $S(x)+1\le3(x+1)/2$. These two absent frequencies coexist
with the two full families of new frequencies in
[Time](../dual/TIME.md).

[check_mellin.py](check_mellin.py) with `--depth 7` verifies (4)
by summing all $m_q$ centered count columns for each endpoint at
depths two through seven, and checks the period wrap and the first
correction in §3.

## 2. Real size through the primitive spatial characters

Write $G_q=(\mathbb Z/3^q)^\times$. A character of $G_q$ is
primitive here if it does not factor through $G_{q-1}$. For $q\ge2$
write $\mathcal P_q$ for these characters, and use the expansion
$$
      e_q(z,k)=\sum_{\chi\in\mathcal P_q}\sum_{\omega^{m_q}=1}
                             d_q(\chi,\omega)\chi(z)\omega^k.
$$
This holds on units by the zero lift sums. Extend all characters
by zero elsewhere. Define $B_q=\sum_{\chi,\omega}|d_q(\chi,\omega)|$.
The initial $B_2$ is absolutely bounded.

For $q\ge3$, the coefficient of $\chi$ in $J\psi$ for
$\psi\in\mathcal P_{q-1}$ is
$$
       \frac{\chi(2)}{m_q}\sum_{x\in G_{q-1}}
                           \psi(x)\overline{\chi(1+3x)} .
$$
The sum has modulus $3^{(q-1)/2}$ by the identity of
[Poles §3](../dual/POLES.md). Indeed in the absolute square set
$x=uy$ and then replace y by $y/(1+3y)$. The resulting inner
sum of $\overline{\chi(1+3(u-1)v)}$ over units v is
$m_{q-1}$ for $u=1$, $-3^{q-2}$ for $u\ne1$ congruent to 1
modulo $3^{q-2}$, and zero otherwise, by summing over all v
and subtracting the multiples of three. Primitivity of $\psi$
gives the claim.

For a temporal mode $\omega^k$ in this input, (3) replaces it in
the $\chi$ component by
$$
            \frac{\omega^{k+1}-\chi(2)^{k+1}}{\omega-\chi(2)}
                  \qquad(k\ge0).
$$
The denominator is nonzero since $\omega^{m_{q-1}}=1$ and
$\chi$ is primitive. Both resulting frequencies lie on the new
circle. The sum of absolute values of their coefficients is at most
$2/|\omega-\chi(2)|$. As 2 generates $G_q$, the possible
$\chi(2)$ are distinct $m_q$-th roots, so for every input frequency
$$
        \sum_{\chi\in\mathcal P_q}\frac2{|\omega-\chi(2)|}
                            \ll m_q\log(2m_q).
$$
This follows by summing the reciprocal chord lengths at integral
distances from $\omega$. Multiplying the preceding estimates gives
$$
             B_q\le C q\,3^{(q-1)/2}B_{q-1}.
$$
Induction proves (1), including depth one after enlarging C.

## 3. A fixed number of terms, uniformly over all larger depths

Let $A_q(z,t)=\sum_{k\ge0}a_{q,k}(z)t^k$ and
$C_q(z,t)=E_q(z,t)/(1-t^{m_q})$. On units define
$$
        K_q=m_q(1-t)^q A_q,\qquad
        K_r-K_{r-1}=\frac{m_r}{3}(1-t)^r C_r\quad (r\ge2).
                                                                    \tag{6}
$$
The second identity follows from centering. Since $K_1$ equals
$2t/(1+t)$ or $2/(1+t)$ and $C_r$ has at most simple poles at
roots of unity, $K_q$ is regular at 1, with value 1. For $j<q$
its coefficient $c_j(z)$ of $(1-t)^j$ is already fixed at depth
$j+1$. In particular (4) and (6) give
$$
       (c_1(1),c_1(2),c_1(4),c_1(5),c_1(7),c_1(8))
                      =\tfrac12(1,3,-1,-1,-3,1).
$$

Fix $P\ge1$. Subtract $\sum_{j<P}c_j(1-t)^j$ from $K_P$.
The remainder divided by $(1-t)^{P+1}$ has only simple poles,
all roots of unity. Its coefficients are bounded by a constant
depending only on P, since there are finitely many endpoint classes.
After another division by $(1-t)^{q-P-1}$ its coefficient of $t^k$
is $O_P(\binom{k+q-P-1}{q-P-1})$ for $q>P$.

Now telescope (6) from depth P to depth q and divide by $(1-t)^q$.
By (1), depth $r>P$ contributes at most
$$
         \frac{m_r}{3}\,C^r r!\,3^{r(r-1)/4}
                             \binom{k+q-r}{q-r}
$$
in absolute value to the coefficient of $t^k$. For $k>0$ the
binomial divided by the error binomial of (2) is at most
$(q/k)^{r-P-1}$. For $k\ge C_P q^2 3^{q/4}$ the resulting ratio
of the whole bound to the error binomial is at most
$$
     (3C)^r r^{P+1} C_P^{-(r-P-1)}\,3^{rP/4}.
$$
Here we used $r\le q$, $r!\le r^r$ and
$r(r-1)-q(r-P-1)\le rP$. This bound is summable over $r>P$
after choosing $C_P$ sufficiently large. This proves (2).

## 4. All old denominators in a single column

For the same period form discounted shifts
$$
     D_q(z,t)=\sum_{k\ge0}4^{-k} e_q(z,t+k),\qquad t\in\mathbb Z .
$$
The argument t now denotes an integer time. Take any square
matrix of size d with entries $D_q(z_i,t_j)$, allowing arbitrary
row endpoints and column times. Its determinant satisfies
$$
              (4^{m_q}-1)\det D\ \in\ 4^d\mathbb Z .             \tag{7}
$$
If $q\ge2$ and every row avoids the six residues of (4), replace
the factor $4^{m_q}-1$ by $(4^{m_q}-1)/15$.

Indeed $D_q(z,t+1)=4D_q(z,t)-4e_q(z,t)$. Subtract multiples of
the earliest column from all others. The remaining columns are
integral multiples of four. Periodicity gives
$(4^{m_q}-1)D_q(z,t)\in4\mathbb Z$, and the extra cancellation
of 15 follows from the two zeros at $1,-1$ for every shift.
This proves (7). The argument with the full factor also allows
rows from earlier depths, since all their periods divide $m_q$.

For the full mixed square matrix X at the end of
[Time §2](../dual/TIME.md), discount its columns cyclically
in the same manner. If S shifts the columns forward by one,
the result is $D=X(I-S/4)^{-1}$. Consequently
$$
          \det D=\frac{4^{m_q}\det X}{4^{m_q}-1},\qquad
          v_3(\det D)=m_q-1-\frac{q(q+1)}2 .
$$
Here $v_3(4^{m_q}-1)=q$. Thus every auxiliary prime in the full
period denominator, even one from a previous trit depth, costs
at most one copy of its exponent in a determinant.

The denominator saving alone does not give a real upper bound
on a moving positive entry. Bound (1) permits log size of order
$q^2$ per column, and the known negative-time zero interval gives
its strongest extra binary precision in a single column. Indeed,
when an interval of shifts obeys the same exact zero conditions
in every selected row, their discounted columns are already
proportional over $\mathbb Q$ by the displayed recurrence.
