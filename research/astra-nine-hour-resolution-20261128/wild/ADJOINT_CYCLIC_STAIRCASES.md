# Adjoint integer staircases for an entire cycle word

Fix a cyclic shortcut word of length $s$, with edge labels $b_i\in\{0,1\}$,
$a_i=1+2b_i$, $q=\sum b_i$, and $D=2^s-3^q>0$. Indices below are
cyclic. Use the integer matrix with columns $2e_i-a_i e_{i+1}$, so
\[
 (Lx)_{i+1}=2x_{i+1}-a_i x_i.
\]
Its determinant is $D$. Its inverse has strictly positive entries, obtained
by following the defining first-order recurrence once round the ring. In
the group $G=\mathbb Z^s/L\mathbb Z^s$ write $w_i=[e_i]$. The order of
the group is $D$, and 2 and 3 are units modulo $D$ when $q>0$. For $q=0$
only the unit 2 is needed. The relations $2w_i=a_iw_{i+1}$ show that
every $w_i$ generates $G$. The group is cyclic.

## One extra binary representation at every group element

Count two kinds of *labelled* representations of $r\in G$. In $B(r)$
choose a digit $c_i\in\{0,1\}$ at each edge, contributing $c_iw_{i+1}$.
In $A(r)$ choose $d_i\in\{0,\ldots,a_i-1\}$, contributing
$d_iw_{i+1}$. Thus the latter uses a ternary digit at each odd-labelled
edge and a forced zero at each other edge. Then exactly
\[
                       B(r)-A(r)=1\qquad(r\in G).
\]
Here is a pointwise order proof giving a canonical interlacing, in addition
to the count. Choose an arbitrary integral vector $v$ with $[v]=-r$.
Define adjoint maps of the entire integer line
\[
 F_i(t)=\left\lceil(a_i t+v_{i+1})/2\right\rceil,\qquad
 G_i(u)=\left\lfloor(2u-v_{i+1})/a_i\right\rfloor .
\]
Indeed $F_i(t)\le u$ holds exactly when $t\le G_i(u)$.
Compose the $F_i$ in forward time to give $F$, and compose the $G_i$
in reverse time to give its right adjoint $G_*$. A fixed integer of $F$
generates a unique periodic vector $t$ satisfying $Lt=v+c$ with
the indicated binary digits at successor coordinates. Conversely every
binary representation gives that unique integral vector, since $L$
is nonsingular. Fixed integers of $G_*$ correspond to the ternary
representations in precisely the same way through $Lt=v+d$.

Write $h(k)=F(k)-k$. Since $F(k)=3^q2^{-s}k+O_v(1)$, $h$ is positive
at the far left and negative at the far right. It can decrease by at most
one in a single integer step. Thus it has a finite nonempty list of zeros
$t_1<\cdots<t_B$. A fixed integer of its right adjoint is a cut $k$
with $F(k)\le k<F(k+1)$, or $h(k)\le0\le h(k+1)$.
There is exactly one such cut in every $[t_j,t_{j+1})$. In the open
gap the nonzero signs can only change from negative to positive, and
can do so at most once. There are no other cuts. This proves the formula
and canonically associates a ternary representation to each successive
gap between binary representations, for any chosen lift $v$.

Equivalently the difference of the two digit-sum distributions is the
uniform counting measure on the finite group. On a nontrivial character
each $1-\chi(w_i)$ is nonzero. The products for binary and ternary digits
agree by $2w_i=a_iw_{i+1}$ and telescoping the factors $1-\chi(w_i)$.
Their masses on the trivial character differ by $D$.

## The ordinary fixed point is a diagonal symmetry center

Let $v=0$. The solution $y=L^{-1}\mathbf1$ is positive. If it is
integral, reduction modulo 2 shows every $y_i$ is odd. The integers
$n_i=(y_i-1)/2$ obey $2n_{i+1}=a_i n_i+b_i$, which modulo 2 forces
$n_i\equiv b_i\bmod2$. Thus they replay the native shortcut word. If
$q>0$, expansion of $L^{-1}(b_i)_{i+1}$ gives $n_i>0$. Conversely a
positive ordinary periodic realization gives $y_i=2n_i+1$ as above.
The all-zero word instead gives $n_i=0$. In particular integer realization
is $\sum_iw_i=0$. More generally the order of $\sum_iw_i$ is the
least positive multiplier clearing all coordinates of $y$.

The integer condition forces a symmetry on the *entire* forced staircase,
including trajectories which do not follow the native branch choices:
\[
 F_i(y_i-k)=y_{i+1}-F_i(k)\qquad(k\in\mathbb Z).
\]
This follows by substituting $a_i y_i=2y_{i+1}-1$ in the ceiling.
The full return therefore commutes with reflection about $y_0/2$.
For $q>0$ its fixed integers include $0,n_0,n_0+1,2n_0+1$.
The middle two are consecutive at every phase and the unique adjoint
cut between them is $n_i$. Indeed $G_i(n_{i+1})=n_i$. The other
adjoint cuts between fixed strands are paired by reflection
$k\mapsto y_i-1-k$.

For comparison, *every* finite word has a transported reflection center.
Take any ordinary source $r\ge0$ with the prescribed parities, and
write $r'$ for its endpoint after the word. The same single-step
calculation gives
\[
 F(2r+1-k)=2r'+1-F(k)\qquad(k\in\mathbb Z).
\]
The distinction for a cycle is exactly that the two center coordinates
coincide. The interlacing and the uniform counting formula hold whether
or not they coincide. Large numbers of fixed rounded strands by themselves
do not force the center onto the diagonal. For example $a=(3,3,3,1,1)$
has $D=5$, $y_0=43/5$, and its forward staircase already has seven
fixed integers $0,2,3,4,5,6,7$.

This can also be viewed through the cokernel of a nonsingular cyclic
$M$-matrix, with binary stable configurations and maximum stable vector
$\mathbf1$. The zero-class question and the interlacing proof above are
elementary and do not need an outside chip-firing theorem. General
$M$-matrix chip-firing and the maximal stable identity question for
ordinary graph Laplacians appear respectively in
[Guzmán–Klivans](https://arxiv.org/abs/1403.1635) and
[Gao–Li](https://arxiv.org/abs/2008.10079). The second paper's graph
classification results have different hypotheses.

The unresolved global step is to exclude a diagonal symmetry center for
every primitive positive word beyond the standard one. An arbitrary
identification of a rounded strand or a ternary cut with a native orbit
would bypass its parity condition.
