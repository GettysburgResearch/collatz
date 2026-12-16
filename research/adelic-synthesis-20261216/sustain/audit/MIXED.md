# A mixed determinant with one denominator factor at each depth

**PROPOSED.** The primitives $d_q=h_q-h_{q-1}$ of
[Two places](../dual/TWO_PLACES.md) are the first columns of
explicit square rational matrices $F_q$. The other columns start
at successive trit depths. Once introduced, each evolves by the
same transfer as $d_q$. Every possible auxiliary denominator in
[Poles](../dual/POLES.md) occurs exactly once in the determinant.
No minor uses a larger denominator. The auxiliary columns are
signed functions and need not be translates of the density.

## 1. Statements

Write $m_q=2\cdot3^{q-1}$, $m_0=0$ and $n_q=m_q-m_{q-1}$
for $q\ge1$, with $n_0=0$. Let
$$
    B_0=1,\qquad B_q=(4^{m_q}-1)/3^q,\qquad P_q=B_q/B_{q-1}.
$$
The positive integers $P_i$ are prime to six and pairwise
coprime by [Poles §1](../dual/POLES.md).
The matrix $F_q$ has size $n_q$, with $n_l-n_{l-1}$ columns
of birth depth $l\le q$. Its first column is $d_q$ in the
integral basis specified below. We have
$$
  \boxed{\quad
        |\det F_q|=\frac{9^{m_{q-1}}}{B_q},\qquad
        B_q\det F_q[I,J]\in\mathbb Z
             \quad (|I|=|J|).
  \quad}                                                         \tag{1}
$$
The minor bound still applies if rows are replaced by arbitrary
integral combinations, in particular evaluations at ordinary
integer arguments.

Here are the exact local Smith orders. By these we mean the
integer powers of p on the diagonal after invertible row and
column operations over $\mathbb Z_p$, allowing negative orders
for rational matrices.

* At $p\mid P_i$, $i\le q$, the orders are
  $-v_p(P_i),0,\ldots,0$. This includes a prime missing from the
  denominator of $h_i$ itself, for example 163 at depth 5.
* At three the orders are $2(q-l)$ with multiplicities
  $n_l-n_{l-1}$, for $1\le l\le q$.
* At all remaining primes, including two, the orders are zero.

In particular at every $p^a\parallel B_q$ the integer matrix
$B_q F_q$ has a unit pivot and only one nonzero Smith coordinate
modulo $p^a$. There is no restoration of higher rank at a later
depth for this family. [Poles (3)](../dual/POLES.md) concerns
a different matrix built from all multiplicative translates at
the terminal depth.

## 2. The trit lattices and inputs

Use $Uf(z)=f(2z)$ and
$$
           Jf(z)={\bf1}_{2z\equiv1\bmod3}f((2z-1)/3).
$$
At level one take $L_1$ to be the integer functions on the three
residues with total sum zero, in the basis
$\delta_0-\delta_2,\delta_1-\delta_2$, where $\delta_z$ is a
point mass. At level $q\ge2$ take $L_q$ to be the integer
functions modulo $3^q$ supported on units and of zero sum on
every triple lifting a residue modulo $3^{q-1}$. Its rank is
$n_q$. For $\lambda=2^{m_{q-1}}$ and a chosen z in each unit
triple, take as basis of that triple
$$
             \delta_z-\delta_{\lambda z},\qquad
             \delta_{\lambda z}-\delta_{\lambda^2z}.
$$
These are indeed its three positions since
$v_3(\lambda-1)=q-1$.

The map J embeds $L_{q-1}$ onto a direct sum of full triple
lattices in $L_q$. Indeed its position map is
$y\mapsto(3y+1)/2$ modulo $3^q$, sending each source triple
bijectively to a target triple. This also works from level one,
where the entire set of three residues is used. Denote by $V_q$
the complementary sum of the remaining triple lattices. It is
nonempty since $n_q>n_{q-1}$ for $q\ge2$.

On $L_q$ put $A_q=4-U$ for $q\ge2$. Then
$$
       \det A_q=\frac{4^{m_q}-1}{4^{m_{q-1}}-1}=3P_q .           \tag{2}
$$
Indeed the full unit lattice modulo $3^q$ has a cyclic shift of
length $m_q$, and summing on lifts gives the full unit lattice
at the preceding depth as quotient by $L_q$.

Choose one of the indicated basis vectors $g_0$ of $V_q$.
For the input matrix $G_q$ use the columns $3g_0$ and $g-g_0$
for every other indicated basis vector g of $V_q$. This
changes the complementary determinant by a factor of three.
All these columns belong to $A_q(L_q\otimes\mathbb Z_3)$.
To see this, the quotient by $A_q$ over $\mathbb Z_3$ has order
three by (2). On this quotient U acts as 4, hence trivially.
All the indicated triple basis vectors are multiplicative
translates by powers of two of the same oriented difference,
so they have the same class. This class generates the quotient.
In particular the complementary lattice maps onto it.

At depth one take columns, displayed as values at $0,1,2$,
$$
       d_1=(-1,-2/5,7/5),\qquad f_1=(2,1,-3).
$$
The coordinate determinant in $L_1$ has absolute value $1/5$.
For $q\ge2$ define the mixed columns recursively by
$$
        \boxed{\quad F_q=A_q^{-1}[\,9J F_{q-1},\,G_q\,].\quad}    \tag{3}
$$
The first group carries the previous columns forward, and the
second group is born at q. By the subtracted branch equation
$A_q d_q=9Jd_{q-1}$ the first column is as claimed.

## 3. One charge even for arbitrary minors

The columns of $J$ in a basis of $L_{q-1}$, followed by the
chosen basis of $V_q$, give an integral basis of $L_q$. Thus
(2) and (3) give
$$
           |\det F_q|=\frac{9^{n_{q-1}}}{P_q}|\det F_{q-1}|.
$$
The initial determinant and $\sum_{l<q}n_l=m_{q-1}$ prove the
first part of (1).

All the $F_q$ are integral at three. This is immediate at one.
The old columns acquire a factor 9 before the inverse in (3),
whose denominators at three divide 3 by (2). The new columns
are integral at three by the choice of $G_q$.

By the complementary-minor formula each minor of $A_q^{-1}$
has denominator dividing $3P_q$. Factor the bracket in (3) as
the integral matrix $[9J,G_q]$ times the block diagonal matrix
with blocks $F_{q-1},I$. By induction each minor of this last
matrix has denominator dividing $B_{q-1}$. Cauchy–Binet then
bounds each denominator at the new depth by $3B_q$.
Integrality at three removes the factor 3. This also proves
the assertion after any integral row combinations.

At $p\mid P_i$, $i\ge2$, the preceding mixed matrix is
invertible over $\mathbb Z_p$ by (1), as is $[9J,G_i]$.
The nullity of $A_i$ modulo p is at most one, since the doubling
recurrence $f(2z)=4f(z)$ determines all values on the unit
group from one value. Reduction of $L_i$ embeds into the full
unit space, by its integral triple bases. The nullity is exactly
one by (2). Thus inversion gives the single negative order
$-v_p(P_i)$, all others zero. The case $i=1$ follows directly
from the initial matrix. At each later level the two outer
matrices $A_q^{-1}$ and $[9J,G_q]$ are p-adic units in matrix
form. Hence each additional column adds only a zero order.
At primes away from $3B_q$ the conclusion follows from (1).

## 4. Exact orders at three

Use the direct sum $L_q=J L_{q-1}\oplus V_q$ over $\mathbb Z_3$.
Write $\pi$ for the projection to the first component with J
undone. Since $V_q$ surjects onto the order-three cokernel of
$A_q$, the map
$$
                  \pi A_q:L_q\longrightarrow L_{q-1}
$$
is surjective. Indeed add a suitable complementary vector to
any $Jy$ to make it an image of $A_q$. Also
$V_q\cap A_q L_q$ has index three in $V_q$, and the columns
of $G_q$ are a basis of this intersection by their determinant.

It follows that $A_q^{-1}G_q$ is a basis of $\ker(\pi A_q)$.
Choose integral lifts of a basis of $L_{q-1}$ by $\pi A_q$
and append this kernel basis. In these coordinates (3) has form
$$
               \begin{pmatrix}9F_{q-1}&0\\ *&I\end{pmatrix}.
$$
The lower left block is integral and can be removed by column
operations. The initial matrix is a unit at three. This proves
the full list of ternary orders in §1.

## 5. The actual columns and the two small places

For a column born at l, write $f_j$ for its function at depth j,
$j\ge l$. Its age at depth q is $a=q-l$. Every value satisfies
$$
               v_3(f_q(z))\ge\max(0,2a-1).                       \tag{4}
$$
We include the verification because a separate use of (2) at
each step would lose a factor of three per step. For an integral
element f of $L_j$ over $\mathbb Z_3$ let
$$
          M_j(f)=\sum_{z\bmod3^j} z f(z)\pmod{3^j}.
$$
This is always zero modulo $3^{j-1}$ by the zero triple sums.
On $L_{j+1}$ the analogous moment is multiplied by $7/2$ by
$A_{j+1}$. Also $Jf$ has moment $(3/2)M_j(f)$ modulo $3^{j+1}$,
since the total sum of f is zero. Finally the obstruction to
$Jf$ being an image of $A_{j+1}$ is zero when $M_j(f)=0$.
Indeed the cokernel in §2 assigns the same nonzero class to
each oriented target basis difference. For the image of a
source triple difference $\delta_y-\delta_{y'}$, with
$y-y'$ a nonzero multiple of $3^{j-1}$ modulo $3^j$, its
image positions differ by $3(y-y')/2$. They all have the same
residue modulo three, namely two. On such a target triple
the quantity $(z-\lambda z)/3^j\bmod3$ is fixed and nonzero.
Thus the class of $Jf$ is a fixed nonzero multiple of
$M_j(f)/3^{j-1}\bmod3$. The source triple differences generate,
including at $j=1$.

Start now with $3f_l$, integral and of zero moment modulo $3^l$.
The preceding facts imply that $A_{j+1}^{-1}J$ carries an integral
element of zero moment to another such element at the next depth.
Induction shows $3f_q/9^a$ integral at three, proving (4).

For a positive ordinary z and $a>\lceil\log_3(2z+1)\rceil$, put
$N=a-\lceil\log_3(2z+1)\rceil$. As $N\to\infty$ we have uniformly
$$
       v_2(f_q(z))\gg\sqrt{N\log\log N/\log\log\log N}.             \tag{5}
$$
Indeed all birth columns are integral at two, and (3) carries
each through a further copy of [Two places (6)](../dual/TWO_PLACES.md)
at each step. Iteration for a steps gives terms
$(-9)^a4^J f_l(x_a)$ with the same admissible histories from z.
Apply [Binary (7)](BINARY.md) to the histories, or the corresponding
estimate of [Dyadic](../orbit/DYADIC.md). The argument permits a
signed terminal function and the series converges at two.

## 6. The primitive first column retains the escape test

Write S for the positive next-odd map. Then
$$
 \text{no positive escape}\quad\Longleftrightarrow\quad
       \lim_{q\to\infty}
       \sup_{z>0\ {\rm odd}}\frac{|d_q(z)|}{z^2}=0 .             \tag{6}
$$
The forward implication follows from [Mass (2), (4)](../dual/MASS.md)
since $|d_q|\le h_q+h_{q-1}$ on positive integers.
For the converse take an escaping odd y and $z_q=S^q y$.
The successive $z_q$ are distinct and
$h_q(z_q)/z_q^2\ge H(y)^{-2}>0$ by Mass.

Fix any Y. A positive odd launch $u\le Y$ can hit $z_q$ at
date $q-l\ge0$ for **at most one lag l** as q varies. Indeed
two hits at different q, propagated forward to the same date
on u, would force a repetition on y unless the two lags agree.
Choose a positive integer l outside this finite set. Then
for every $q\ge l$,
$$
           h_{q-l}(z_q)/z_q^2\le\sum_{u>Y}u^{-2}.
$$
Choose Y so the right side is below $H(y)^{-2}/2$. Telescoping
between $q-l$ and q forces, at each $q\ge l$, some
$j\in[q-l+1,q]$ with $d_j(z_q)/z_q^2\ge H(y)^{-2}/(2l)$.
This proves (6). It even gives bounded gaps between the depths
with a large positive normalized entry on an escape.

The determinant and Smith orders concern a basis containing this
column and many other signed columns. They do not force its moving
positive entries to decay. The denominator bound in (1) is exact,
and no further saving from reusing an auxiliary prime across minor
sizes is available by that argument alone.
