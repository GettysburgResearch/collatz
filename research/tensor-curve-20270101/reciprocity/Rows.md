# A one-row change at each finite place

**Explore · PROPOSED written proof.** This strengthens the general
arithmetic and ordinary orbit estimates in [Columns](Columns.md).
It uses the same inputs, definitions and binary logs. No extra
alignment assumption on the exponents is required.

## 1. Results

* In Columns (1), the exceptional set has size
  $O_\delta(d^7\log d)$, uniformly over all the signed tuples
  and distinguished indices there.
* In Columns (2) the improved lower bound is
  $$
       \gg \frac{(\sigma\log F)^{8/7}}{(\log\log F)^{1/7}}.        \tag{1}
  $$
  This applies to internal cuts and shift disagreements on every
  fixed positive escape for the ordinary shortcut. On primitive
  cycles use $P$ in place of $F$ as there.

The proof replaces Columns §4 and adjusts its parameters in §§5–7.
The key fact is specific to these signed sums. At each finite place,
a substitution can decrease the degree of **just one row per block**.
Its total decrease controls the change of every weight. We partition
the source by two weights and sum the lost dimensions over the
partition. A second moment on one row now suffices, even when each
of the two full weights separately has much larger variance.

## 2. The three small second moments

Assume a violation of Columns (1) and use its §2 data. In the
shortened relation $\sum_i\log |z_i|=O(M)$ by the remaining
excess and size bounds. Also $\sum_j|\ell_j|=O(M)$. Indeed, if
the first $s$ log minima are negative, take a nonzero $s$-minor
of those columns on rows $I$. Its magnitude lies between
$\prod_{i\in I}U_i$ and
$s!\prod_{i\in I}|x_i|\,2^{\sum_{j\le s}\ell_j}$. This bounds
the negative part. The total signed sum is bounded above by the
log determinant in the box, which is $O(M)$. Consequently
$$
             \sum_i |c_{i\infty}+c_{i2}+c_{i3}|=O(M).              \tag{2}
$$
Before replacements the expression inside the absolute value is
$\log |z_i|+\ell_{\pi^{-1}(i)}$. Each finite change alters one
entry by $O(M)$.

Suppose now that we have separated exceptional scales as in
Columns (6), with these adjustments to the count, ratio
and degree,
$$
 t=\lceil C_0 d^3/g^2\rceil,\qquad
 M_{h+1}/M_h\ge4d^2 t^2/\epsilon,\qquad
 R_h=100m_h^2 p_h .
$$
Keep $g=\delta/(4d^2)$, $\epsilon=1/\lceil10^7d^2/g\rceil$,
$\log M_1>C_1 t\log d$, $L=M_t$, $p_h=L/M_h$. Take $C_0$
sufficiently large, then $C_1$ sufficiently large depending on
$\delta$. Thus $S=\sum_h R_h\le100d^2 t L/M_1$ and
$R_h/R_{h+1}\ge4t^2/\epsilon$. The divisible-subspace proportion
in Columns §3 remains at least $1/2$ since its estimate uses
only the individual dimension.

Use the tensor product of the spaces $B_{R_h}$ in Columns §3.
Let $b=(b_{hi})$ be a random row degree vector with probability
proportional to weight-space dimension. These counts are independent
between blocks. Write $\bar b_h=r_hR_h/m_h$. For a finite place
$v$ write $q(h,v)$ for the row replaced by the sum, omitting
that block in $Q_v$ if no row changes. Put
$$
 \begin{aligned}
   Z_v(b)&=\sum_{h,i} c_{hiv}(b_{hi}-\bar b_h)
                                      &&(v=2,3,\infty),\\
   Q_v(b)&=\sum_h M_h(b_{h,q(h,v)}-\bar b_h) &&(v=2,3),\\
   Z(b)&=Z_2(b)+Z_3(b)+Z_\infty(b).
 \end{aligned}
$$
These are all numerical statistics of the same row degrees.
The law of $b$ counts dimensions in any of the three local bases
separately, by row stability.

By Columns (5), in one block the covariance on the sum-zero space
is scalar of size $O(R_h^2/m_h)$ since $R_h\ge m_h$. The coefficient
vector for each of $Z,Q_2,Q_3$ has squared norm $O(M_h^2)$
by (2) or by single-row support. Hence
$$
          \mathbb E (Z^2+Q_2^2+Q_3^2)
                  \ll\sum_h R_h^2 M_h^2/m_h\ll td^3 L^2.          \tag{3}
$$

## 3. How far can a weight move?

At a finite place $v$, expand a polynomial of source weight $b$
in the entries of the local matrices $G_{hv} A_h$, by substituting
the inverses. In each changed block all rows except $q(h,v)$
are unchanged. That row becomes itself minus the sum of the
others. In any target weight $b'$ which occurs, the degree of
that row can only decrease and all others can only increase.
Therefore, writing $\Delta=Q_v(b)-Q_v(b')$,
$$
 \Delta\ge0,\qquad
 \sum_{h,i}M_h |b_{hi}-b'_{hi}|=2\Delta,\qquad
       |Z_w(b')-Z_w(b)|\le10\Delta\quad(w=2,3,\infty).             \tag{4}
$$
The last bound uses $|c_{hiw}|\le5M_h$. In (4) both $Z_2$ and
$Z_3$ are evaluated as statistics on the new degree list even
when the substitution uses only one of the two places.

## 4. Partition and total loss

Take $u=gtL/1000$. As in Columns §4 choose a tensor basis of
products of minors adapted to the subspaces divisible by
$\Delta_{I_h^*}^{p_h}$. These basis elements have definite row
degrees, since the divisible subspace has its own spanning
set of products of minors. First discard basis elements that
miss the first-column requirement of Columns §4, losing relative
dimension at most $4/t$. Also discard those with
$$
           Z(b)>u,\qquad |Q_2(b)|>u,\qquad
                         \text{or}\quad |Q_3(b)|>u .
$$
By (3) these additional losses are $O(td^3 L^2/u^2)=O(1/C_0)$.

Partition the retained basis by the intervals
$$
            s_v\le Z_v(b)<s_v+u,\quad s_v\in u\mathbb Z,
                                         \qquad v=2,3.            \tag{5}
$$
The number of nonempty pairs is at most $K=O((1+d^3/g)^2)$,
since $|Z_v|\ll d^3 t L$. Work in the span of each pair separately.
At each finite place $v$ require **all** target weight components
with $Q_v(b')<-u$ to vanish. We claim that the total codimension
cost summed over all pairs and both places, divided by the full
tensor dimension, is $O(1/C_0)$.

Indeed a target weight $b'$ as above can occur only from a source
with $0\le\Delta\le u+|Q_v(b')|$. Thus by (4) the pair (5) of
that source meets a square about $(Z_2(b'),Z_3(b'))$ of radius
$10(u+|Q_v(b')|)$. At most $O(|Q_v(b')|^2/u^2)$ pairs can meet
that square, since $|Q_v(b')|>u$. Within any pair, killing that
target component costs at most its weight-space dimension. Sum
over target weights and use the very same dimension law, now in
the local coordinates. The total relative cost for this place
is at most $O(\mathbb E Q_v^2/u^2)$, as claimed.

With $C_0$ large the surviving dimensions sum to at least half
the full dimension. Thus **one pair** retains relative dimension
at least $\xi=1/(2K)$, taking any stated upper bound $K\ge1$
for the number of pairs. A polynomial in this surviving space
satisfies the first-column requirement and has the following
upper bounds on the centered weights of its monomials at the
respective places,
$$
 \begin{array}{c|ccc}
  v & \infty & 2 &3\\\hline
  \text{upper bound} & u-s_2-s_3 & s_2+21u & s_3+21u .
 \end{array}                                                      \tag{6}
$$
At infinity this follows from the source restrictions.
At a finite place every surviving target component has
$Q_v(b')\ge-u$, so $\Delta\le2u$ in (4). The sum of the
three bounds is $43u$.

## 5. Height and product formula

The final space in the chosen pair is specified by zeroing
tensor basis coordinates outside the pair or discarded above,
and zeroing the forbidden monomial coefficients after each
finite substitution. Thus we can use the same integer equation
bound $H=(d!d^d)^S$ and basis size $D_0\le 2^{d S}$ as in
Columns §4. There are at most $(1-\xi)D_0$ independent equations.
Use $U=(4D_0H)^{\lceil2/\xi\rceil}$. Each equation takes at most
$2D_0 H U+1<U^{1+\xi/2}$ values on integer vectors in $[0,U]^{D_0}$.
Their combined number of value lists is less than $(U+1)^{D_0}$.
As before we obtain an integral nonzero polynomial with
$$
          \log\|P\|_1=O(\xi^{-1}d\log(d) S).
$$

Apply the nonvanishing argument in Columns §5. In its height test
the lower log bound is now $100\eta m_h^2 L\ge100\eta L$.
The upper bound acquires at most a polynomial factor in $d$
since $1/\xi=O((1+d^3/g)^2)$. The same scale threshold with
large enough $C_1$ still suffices by the factor $M_1^{-1}$ in
$S/L$. In the product formula the sum of centered upper bounds
is now $43gtL/1000$ by (6), still below the discount $gtL/4$.
The derivative charge is no larger and any polynomial factor
in the coefficient cost remains admissible. This contradicts
the product formula as in Columns §6. The greedy count now gives
$O_\delta(t\log d)=O_\delta(d^7\log d)$.

Finally use Columns §7 with the new exceptional count and
$d=\lfloor c(\sigma J/\log J)^{1/7}\rfloor$. This proves (1).
A trajectory with sufficiently many short pieces or sufficiently
irregular parities remains consistent with the estimate. We do
not settle whether any positive failure exists.

## 6. Finite checks

Run `python -B check_rows.py` here, with
[check_columns.py](check_columns.py) in the same directory.
The [script](check_rows.py) tests 84 minor products under single
row substitutions, then (4) and the partition bound on 7,254
transfers in a two-block example, including different changed rows
and an unchanged block. It sums 2,301 target dimensions over
reachable pairs, counting possible terms even when cancellation
could reduce the cost. This tests the finite algebra only.
