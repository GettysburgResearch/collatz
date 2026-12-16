# The local orders after averaging over the odd representatives

**PROPOSED.** Apply the averaging of [Tower](TOWER.md) to every
column of [Mixed](MIXED.md). The resulting matrix is rectangular.
Every minor has a common denominator with one factor at each
depth starting at two. The maximal minors need only the last
two factors. The calculation also gives the individual ternary
orders.

## 1. Matrix and result

Use $L_q,n_q,m_q,B_q,P_q,F_q$ of Mixed. The notation $F_q$ here
means the mixed matrix. Use $\widetilde L_q$ for the zero-lift-sum
lattice on **all** residues modulo $3^q$ as in
[Orthogonal](ORTHOGONAL.md). Its rank is $m_q=2\cdot3^{q-1}$.
All local orders refer to nonzero Smith coordinates, allowing
negative values for rational matrices. Let $Q,P,U$ act on
functions by substitution of $2z+1,4z+1,2z$ respectively, and set
$$
 A=4+Q,\qquad K=16-P,\qquad C=4-U,\qquad M=3A K^{-1}.
$$
In any integral basis of $\widetilde L_q$ form the $m_q$ by
$n_q$ matrix
$$
                   Z_q=M F_q .
$$
Its first column is $\bar h_q-\bar h_{q-1}$ by Tower (5).
The least common denominator of all entries, and also of all
minors, is $B_{q+1}/5$. The positive gcd of all maximal minors,
defined by clearing and then restoring a common denominator, is
$$
 \boxed{\qquad
  \begin{cases}
        9/P_2 &q=1,\\
        3^{2m_{q-1}+n_q+q-2}/(P_qP_{q+1}) &q\ge2.
  \end{cases} \qquad}                                          \tag{1}
$$

Here is the full list.

* For $p\mid P_i$ with $2\le i\le q+1$, put $a=v_p(P_i)$.
  There is one order $-a$, and if $i<q$ also one order $+a$.
  Every other order at p is zero. At every prime outside these
  factors and three, including five, all orders are zero.
* At three for $q=1$ the orders are $0,2$. For $q=2$ they are
  $1,1,2,4$. For $q\ge3$ start with the orders $2(q-i)+1$,
  with multiplicities $n_i-n_{i-1}$ for $1\le i\le q$, using
  $n_0=0$. Lower one of the orders at $i=q$ by one. Raise one
  order at each $i<q$ by one.

These lists imply (1) and the minor claims by taking the sums
of the smallest orders for the respective minor sizes.

## 2. Two permutations

The shift P is a single cycle modulo $3^q$. On
$\widetilde L_q$,
$$
       \det K=\frac{16^{3^q}-1}{16^{3^{q-1}}-1}=3P_{q+1}.
$$
There is at most one nonzero local order at any prime, since
a null vector over the residue field is determined by one
coordinate along that cycle. Reduction of the primitive
lattice embeds in the full function space by its triple bases.

The permutation Q becomes doubling in the coordinate $z+1$.
Split $\widetilde L_q$ into the blocks of ranks $n_i$, $1\le i\le q$,
from the valuation $v_3(z+1)=q-i$, grouping the last three
positions over $z=-1\bmod3^{q-1}$ as the $i=1$ block.
These are precisely copies of $L_i$ in the shifted and divided
coordinate. On each block A has determinant $3P_i$ by the
cycle quotient calculation of Mixed, since the nontrivial
cycle lengths are even. At $i=1$ the determinant on the
zero-total-sum lattice is $15$. Each block again has at most
one nonzero order at any prime, also at $i=1$ by direct
inspection.

We use an identity relating these two decompositions. For
$g$ in a preceding full primitive space, put
$$
        (Dg)(z)=\mathbf1_{z\equiv2\bmod3}\,g((z-2)/3).
$$
This D embeds the previous blocks in the corresponding blocks
at the next depth, and commutes with Q between them. When
$Ag=0$ over a field,
$$
                           C K Dg=-J K g,                        \tag{2}
$$
where $J$ is the embedding of Mixed, here on the full
preceding primitive space. Indeed $K Dg$ is supported on units.
At $z\equiv1$, $C K Dg$ vanishes by $g(2y+1)=-4g(y)$.
At $z=(3y+1)/2$ the value is
$64g((y-1)/2)+g(4y+1)=-16g(y)+g(4y+1)$, as required.
We only use (2) at odd primes.

## 3. Primes other than three

For $p\mid P_{q+1}$ only $K^{-1}$ is singular among the factors
of $Z_q$ over $\mathbb Z_p$. Its one negative order survives
on $L_q$. In fact the cokernel of K is generated locally by
any one consecutive difference along a lift triple in the
P ordering. Such differences over all triples generate
$\widetilde L_q$, and are translates by P, which acts as the
unit 16 on the cokernel. One can take a triple on units, so
the restriction still attains the full denominator.

For $p\mid P_i$, $i\le q$, only A and $F_q$ can have nonzero
orders. First restrict M to $L_q$. Its possible kernel modulo p
is the line $K g_{q,i}$ where $g_{q,i}=D^{q-i} g_{i,i}$ and
$g_{i,i}$ spans the kernel of A on the block born at i.
If $i<q$ this line is supported on units. The positive order
$a=v_p(P_i)$ survives in full, since the kernel vector on the
block lifts modulo $p^a$ by its Smith form, with the same support
after D and K. No larger order is possible by the full inverse
bound and the primitive embedding of $L_q$. If $i=q\ge2$ the
kernel line is absent on $L_q$. Indeed $g_{i,i}(0)\ne0$ by
the unit cycle in the coordinate $z+1$, and
$$
             K g_{i,i}(0)=20g_{i,i}(0)\ne0
$$
since $p\ne2,5$. For $i=q=1$ use the full block.

The image lattice of $F_q$ enlarges $L_q$ locally by one
generator $p^{-a}f$ for a primitive f. Modulo p its direction
at depth i is supported on units for $i\ge2$, and at each
subsequent depth it propagates by $9 C^{-1}J$ by Mixed (3).
Thus for $i\ge2$ it can never equal the line $K g_{q,i}$, by
the value at zero at depth i and then (2), since J is
injective. Consequently $Mf$ is primitive. Use it as a first
basis vector in the ambient space and f as a first vector
in the source, then enlarge in that direction. This gives
one negative order $-a$ and preserves the positive order
when $i<q$.

For $p=5$, $i=1$, we have $a=1$. The vector $g_{1,1}=(1,1,-2)$
in order $0,1,2$ satisfies $K g_{1,1}\equiv(0,3,2)\bmod5$,
the direction of the first mixed pole. By (2) the two lines
coincide at every later depth. Multiplying by M therefore
removes the denominator five. The sum of the orders is zero,
since restriction of M had positive order one and the
enlargement had index five. Thus all the orders are zero.

## 4. The ternary orders of the restricted averaging

At three $\ker K$ modulo three on $\widetilde L_q$ is the
constant line. The map A is nonzero on it. Therefore M is
integral, with rank one modulo three. This remains true on
$L_q$ by the same triple-generator argument for K. Moreover
$9 M^{-1}=3K A^{-1}$ is integral by §2. Thus orders of the
restriction can only be zero, one or two.

The number of twos equals the dimension of the space of
residue vectors in $L_q$ admitting lifts f with $Mf\equiv0\bmod9$.
Such vectors belong to $K(\ker A)$ modulo three. Indeed
$3K^{-1}f$ is integral with reduction killed by K and, by
hypothesis, by A. It must vanish modulo three. Therefore
$K^{-1}f$ is integral with reduction in $\ker A$.

Take $g_{i,i}(z)=z+1\bmod3$ on the full lattice at depth i.
It spans the kernel on its block, and the q kernels at depth q
are generated by $g_{q,i}=D^{q-i}g_{i,i}$. If $q\ge2$ the
intersection of $K(\ker A)$ with $L_q$ has basis
$$
                       k_{q,i}=K g_{q,i},\qquad 1\le i<q .
$$
These images are independent since $\ker K\cap\ker A=0$.
Each is supported on units, whereas $K g_{q,q}$ is a nonzero
constant on all residues. The indicated vectors do have
qualifying lifts. Lift $g_{i,i}$ in the full primitive lattice
and apply $K D^{q-i}$. For $q=1$ the single image qualifies
without a support restriction. Thus at $q\ge2$ M on $L_q$ has
one zero order, $q-1$ twos and the rest ones. At $q=1$ its
orders are zero and two.

## 5. Position of the corrections in the mixed filtration

As in Mixed §4 write $\rho_q=\pi C:L_q\to L_{q-1}$ at
$q\ge2$, with $\pi$ the projection to the J copy and J undone.
It is surjective over $\mathbb Z_3$. The lattice
$\Lambda_q=F_q\mathbb Z_3^{n_q}$ is given by
$$
 \Lambda_1=L_1,\qquad
         \Lambda_q=\rho_q^{-1}(9\Lambda_{q-1}).
$$
Here and below the lattices in this section are localized at
three. Choose a basis of $L_q$ adapted to the nested kernels
of successive projections to lesser depths. A vector of birth
i projects to its vector at depth i and then to zero at
depth $i-1$, taking the latter projection to be zero at $i=1$.
In any basis adapted in this way, multiplying the vectors
of birth i by $3^{2(q-i)}$ gives a basis of $\Lambda_q$, by
the displayed recursion. A basis adapted modulo three lifts
to such a basis over $\mathbb Z_3$ by surjectivity and the
splittings of these maps.

By (2) each correction $k_{q,i}$ projects modulo three to
$-k_{q-1,i}$ if $i<q-1$. If $i=q-1$ it projects to the
indicator of the units at that depth, or the constant one
at depth one, since $K g_{i,i}=-1\bmod3$ on all residues.
This vector is nonzero and killed by the next projection.
Thus the corrections give one vector in each birth $i<q$.

It remains to place the unique direction of order zero.
The kernel of M modulo three on $L_q$ is given by
$$
               \sum_z z f(z)=0\pmod{3^q}.
$$
Indeed this moment divided by $3^{q-1}$ gives a nonzero
functional modulo three on the full primitive space, and
annihilates $K\widetilde L_q$ since P multiplies the moment
by $1/4$ on zero-total-sum functions. It thus detects the
one-dimensional cokernel of K. For $q\ge3$ take a difference
on a triple $z=(3y+1)/2$ with y nonunit. It has nonzero moment
in the indicated sense and belongs to $\ker\rho_q$ since the
projection discards nonunit y. Thus the order zero can be
placed in birth q. At $q=2$ every vector of $\ker\rho_2$
instead has zero moment. In the paired coordinates of
Orthogonal it has $f(3y+1)=4 f((3y+1)/2)$, and the two positions
contribute zero modulo nine after multiplication by these
values. Thus the direction of order zero is in birth one at
$q=2$.

Take an adapted basis including this direction and all the
indicated correction vectors modulo three. The remaining vectors
can be chosen with zero moment in the indicated sense, by
subtracting multiples of the distinguished direction wherever
needed. For the correction vectors take lifts in their required
kernels. They can be made to have M-images divisible by nine
by subtracting multiples of three times the distinguished
direction. This follows from existence of the qualifying lifts
in §4 and rank one of M modulo three. These changes preserve
the kernel filtration because the distinguished direction is
of newest birth when $q\ge3$, and at $q=2$ the correction is
itself of birth one.

Now divide the M-images by the corresponding powers of three
from §4. These divided columns span a direct summand since
the total order removed is exactly the maximal-minor order.
Restoring the powers and the additional $3^{2(q-i)}$ factors
gives the list in §1. The case $q=1$ follows directly since
$F_1$ is a unit at three.

[check_tower.py](check_tower.py) tests the rectangular matrix
through depth five using modular elimination and exact division.
All calculations concern the integer lattice of the tables.
They give no upper bound on a selected moving positive entry.
