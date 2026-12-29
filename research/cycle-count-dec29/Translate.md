# A cost per distinct coefficient for sparse affine sums

**PROPOSED, written proof.** The input is the scale test in
[Moving](Moving.md). Its qualitative version also gives an
all-sufficiently-large conclusion here, without an effective
threshold. Logs are binary.

## 1. Statement

Consider a nonzero integer $D_0$, a list of nonzero integers
$D_1,\ldots,D_b$ and $J$ multipliers $Z_j=2^{u_j}3^{-v_j}$
with $u_j,v_j\ge0$ integers. Let $a_j\in\{1,\ldots,b\}$
and $\sigma_j\in\{1,-1\}$. Assume
$$
 D_0+\sum_{j=1}^J\sigma_j Z_j D_{a_j}
                =2^T3^{-q} E,\qquad E\in\mathbb Z\setminus\{0\},
                    \qquad T,q\in\mathbb Z_{\ge0},               \tag{1}
$$
and the real inequalities
$$
                  |Z_j D_{a_j}|\le 2^{-n/16}|D_0|.               \tag{2}
$$
The price of the list is
$$
                    B=\sum_{i=0}^b\log (|D_i||D_i|_3).
$$
It counts each coefficient just once, ignoring all powers of
three. For an integer $l_*\ge1$ let $\mathcal T_l$ consist of
all products of at most $l$ of the $Z_j$, allowing repetitions
and the empty product. Put $W_t=3^U t$ for a common integer
$U\ge0$ making $W_t$ integral for all $t\in\mathcal T_{l_*}$.
Assume
$$
 \#\mathcal T_{l_*}\le4^{l_*},\quad
 (b+1)\#\mathcal T_{l_*}\le d,\quad J\le d,\quad
 \log |W_tD_i|\le dn\quad(t\in\mathcal T_{l_*},\ 0\le i\le b).     \tag{3}
$$

**Conclusion.** For fixed sufficiently large $d$, except at
$O(d^{43})$ powers of two $n$, every such set of data satisfies
$$
                           T<5B+n .                            \tag{4}
$$
Also (4) holds for all sufficiently large integers $n$ for
fixed $d$, with an ineffective threshold.

The hypothesis on the growth of the products allows $d$
exponential in $J$ by taking $l_*=2J$ when $J>0$, provided
the heights are controlled. The application will use a smaller
$d$ by counting the independent **generators** of these products.
The conclusion does not charge each term $Z_jD_{a_j}$ its own
coefficient height, as would a direct small-sum test. The price
for this distinction lies in (2) and the size of the exceptional
set.

## 2. Linear spaces of small relations

First take $n$ a power of two with $\log n>d^{42}$.
Use the vector $V$ with coordinates $V_{t,i}=W_tD_i$ from (3).
For convenience fix
$$
 \Lambda=2^{d^{38}},\qquad
           \rho_s=d^{-100}\Lambda^{s-d-2}\quad(0\le s\le d+1).
$$
At each $s$, take the rational span of all integer relations
on $V$ of sup norm at most $2^{\rho_s n}$. Since the dimension
is at most $d$, for some $0\le s\le d$ the spans at $s,s+1$
are equal. Put
$$
 \rho=\rho_s,\qquad \lambda=\Lambda\rho/2,\qquad
                  \beta=\lambda\,2^{-d^{36}}.
$$
Thus $2^{-d^{40}}\le\lambda\le1$ and $d^{20}\rho<\beta$.
Discard the exceptional sets of Moving §1 at the $d+1$
possible values of $\lambda$, costing $O(d^{43})$ sizes.

Write $U_0$ for the common nullspace of the relations at level
$s$. It contains $V$. Every integer relation of norm at most
$2^{2\lambda n}$ on $V$ holds on $U_0$. In particular the
values at $V$ of any independent coordinate functionals on
$U_0$ have no such relation.

We record a coefficient bound. A basis of coordinate functionals
on $U_0$ can be completed by independent rows defining $U_0$
to a square matrix of full rank. By Cramer's rule every coordinate
on $U_0$ is expressed in this basis with common denominator
and integer numerators bounded in magnitude by
$d!2^{d\rho n}\le2^{d^2\rho n}$. The same holds for a basis
of the span of any subset of coordinates by extending that basis.
Throughout, a common denominator can be chosen positive.

## 3. Enough independent translates

Let $H_l$ be the rank on $U_0$ of the coordinate functionals
indexed by $(t,0)$ with $t\in\mathcal T_l$. We have $H_0=1$
and $H_{l_*}\le4^{l_*}$. There is some $l<l_*$ with
$H_{l+1}\le4H_l$. Put $H=H_l$.

For each fixed $i$, the coordinates $(t,i)$ for
$t\in\mathcal T_{l+1}$ have rank at most $H_{l+1}$.
Indeed write the dependencies for $i=0$ using §2. After
clearing denominators the integer coefficients have magnitude
at most $2^{d^2\rho n}$. Replacing each $(t,0)$ by $(t,i)$
preserves the relation at $V$ since $D_i/D_0$ is common.
By the threshold choice the same relation holds on $U_0$.

Select $\mathcal S\subseteq\mathcal T_l$ of size $H$ giving
independent functionals $(t,0)$. In the span of the coordinates
of degrees through $l+1$ use a coordinate basis $\mathcal E$
chosen greedily in order of increasing absolute value at $V$.
For each $i$ the number of basis coordinates from that slot
is at most $4H$. The rank $m=|\mathcal E|$ is at most $d$.
Write $y=(V_e)_{e\in\mathcal E}$. The expression of any coordinate
in this basis uses only columns of magnitude no larger than
its own at $V$, by the greedy construction.

Write $X_{t,i}$ for the coordinate functionals on $U_0$.
For each $t\in\mathcal S$ define
$$
    f_t=X_{t,0},\qquad
    g_t=f_t+\sum_j\sigma_j X_{t Z_j,a_j}.
$$
All belong to the span with basis $\mathcal E$. Thus $f_t$
uses only columns $e$ with $|y_e|\le |W_tD_0|$. The correction
$g_t-f_t$ uses only columns with $|y_e|\le2^{-n/16}|W_tD_0|$
by (2). The matrix entries in this basis have a common
denominator and numerators of magnitude at most $2^{d^3\rho n}$
by §2 and $J\le d$.

## 4. The same columns at both primes

We need a set of $H$ columns on which **both** systems
$(f_t)$ and $(g_t)$ have nonzero determinant. Independence of
the two systems separately would be insufficient because the
finite norms of the removed coordinate columns must cancel.

Order $t\in\mathcal S$ by increasing $|W_t|$. Eliminate the
rows $f_t$ in this order. In each row clear all earlier pivot
columns, then choose a nonzero column in the residual row
maximizing $|y_e|$ and call it $e(t)$. Independence ensures
that each step is possible. Write the residual row as
$\sum_u\alpha_u f_u$ with $\alpha_t=1$ and earlier rows only.
The coefficients $\alpha_u$ have common denominator and
numerators bounded by $2^{d^6\rho n}$ by the minors of the
previous pivot matrix, using the common denominator from §3.
The entries of the resulting row have absolute value at most
$2^{d^7\rho n}$.

We claim
$$
          \left|\sum_u\alpha_u W_u\right|
                         \ge 2^{-n/(100d)} |W_t|.                \tag{5}
$$
Otherwise clear the common denominator to obtain integer
coefficients $A_u$, with $A_t\ne0$. The sum $\sum A_uW_u$
is nonzero by the independence on $U_0$, after multiplication by
$D_0$ and use of §2 at $V$. Take the vector $w=(W_u)_{u\in\mathcal S}$
and let $M$ be the identity with row $t$ replaced by $(A_u)$.
Apply Moving §1 to $z=Mw$ with $L_2=L_3=\operatorname{adj}M$.
Here the entries of the adjugate have magnitudes at most
$2^{d^8\rho n}\le2^{\beta n}$. Every $|z_i|$ is at most
$2^{dn}$ by (3) and the assumed failure of (5). A relation of
height at most $2^{\lambda n}$ on $z$ would give one of height
at most $2^{2\lambda n}$ on $w$ by multiplication by $M$.
That would contradict §2 and independence of the $f_u$.
Finally, $(\operatorname{adj}M)z=(\det M)w$. Every $W_u$ is an
integer unit outside $2,3$. Since $|\det M|_p\le1$, the
log product in Moving (1) is at most
$$
           \log |z_t/W_t|\le d^6\rho n-n/(100d)<-n/d^2.
$$
This is impossible at a retained size, proving (5).

Evaluate the residual row at $y$. Its value equals $D_0\sum\alpha_u W_u$.
By the maximal choice of column and the bound for the entries,
(5) gives
$$
              2^{-n/(50d)} |W_tD_0|
                         \le |y_{e(t)}|\le |W_tD_0|,             \tag{6}
$$
where the upper bound uses the ordering and the support of $f_u$.
Let $\mathcal P$ consist of these pivot columns. The product
of their magnitudes is at least $2^{-n/50}\prod_t |W_tD_0|$,
as $H\le d$. In expanding the determinant of $(g_t)$ on these
columns by writing $g_t=f_t+(g_t-f_t)$, a nonzero permutation
term using even one correction would force that same product
to be at most $2^{-n/16}\prod_t |W_tD_0|$ by the support bounds
in §3. This is impossible. The determinant therefore equals
the nonzero determinant of $(f_t)$ on these columns.

## 5. Charging the list

Apply Moving §1 now to $y$ from §3. Use the coordinate forms
except on $\mathcal P$, where we use the $g_t$ at two and
the $f_t$ at three. Both matrices are nonsingular by §4.
Clearing row denominators makes them integral with entries
of magnitude at most $2^{\beta n}$ by §3, and can only
improve the finite norm bounds. All evaluations are nonzero
by (1) and (3). The absence of small relations on $y$
follows from §2.

Each unremoved column $(t,i)$ contributes at most
$\log(|D_i||D_i|_3)$ to the log product. For a pivot column
$e(t)$, by (1) and (6) its contribution is at most
$$
  \log \left(|W_tD_0|\,|W_t 2^T3^{-q}E|_2\, |W_tD_0|_3\right)
                            \le \log(|D_0||D_0|_3)-T.
$$
There are at most $4H$ unremoved columns in each slot. Even
counting an additional $H$ copies of slot zero for the pivots,
the total log product is at most $5HB-HT$. If (4) fails,
this is at most $-n$, impossible by Moving at a retained scale.

## 6. All sufficiently large sizes for fixed dimension

Suppose there are counterexamples to (4) along a sequence
$n\to\infty$ with $d$ fixed. This time use Moving §4. The
number of coordinates and the incidence data in §3 are
bounded. In particular the set of products at degree $l_*$
has at most $d$ elements, and the increasing chain of
sets has at most $d$ different members. We can fix the
indexing, choices of $l$- and $(l+1)$-sets when they occur,
and multiplication table entries needed at each such pair,
by passage to subsequences. The products themselves vary.

Pass to a diagonal subsequence stabilizing the eventual truth
of every rational linear relation on $V$. Use as $U_0$ the
annihilator of the rational space of eventually true relations.
This space of relations has a finite basis, so $V\in U_0$
eventually. Every relation of any fixed bounded height on $V$
then holds on $U_0$ for all sufficiently late indices.
Consequently all coefficient estimates referring to
$2^{d^j\rho n}$ in §§2–5 can be replaced by constant
bounds. Only finitely many choices of the independent
columns, ordering, signs and pivots are possible. In
particular in (5) the matrices $M$ and $\operatorname{adj} M$
are drawn from a finite set, as are the two final systems
after clearing denominators in §5. The argument against a
bounded-height relation now uses the same fixed-height
stabilization. Moving §4 rules out infinitely many failures
of (5), then infinitely many failures of (4). This proves
the qualitative assertion.

## Scope

The dimension cost of (3) can grow exponentially with the
number of distinct multipliers. A polynomial loss in $d$ is
therefore still substantial. Without (2) the common-column
argument in §4 gives no conclusion.
