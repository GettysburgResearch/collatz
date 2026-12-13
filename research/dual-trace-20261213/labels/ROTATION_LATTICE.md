# A rotation lattice and its slowest dilation slope

**Proposed written lemma for [finite rank](FINITE_RANK.md).**
This constructs the complete space on which we measure orders of
iterated dilation. Completion can lose dimensions. The proof below
uses only that at least one dimension survives.

Use $k=\overline{\mathbb F}_2$, $K=k(X)$, $K_*=\bigcup_D k(X^{1/2^D})$.
Write
$$
 \mathcal O=K[[\tau]],\qquad
 \mathcal D=K_*((\tau)),\qquad
 \mathcal F=K(\tau)\subset\mathcal D,
$$
with $\tau b=b^2\tau$, left coefficients, and $\mathcal F$ the left
fractions of $K[\tau]$. Write $o$ for the least $\tau$-index,
with $o(0)=+\infty$. We use $\sigma b=b(X^3)$ and
$\rho_\zeta b=b(\zeta X)$ for roots of unity $\zeta$ of 3-power
order, acting on the coefficients. Use the initial Laurent quotient
and fraction operations of [LABELS §1](LABELS.md#1-operator-conventions).
In particular nonzero skew polynomials act injectively on that
quotient, and relations with a common positive $\tau$-order split
on the two classes of exponents modulo two. This last operation
works on actual Laurent series modulo algebraic series.

Let F be nonzero in that quotient and satisfy
$$
                 \tau P_2 F=X(1+\tau)\sigma F,\qquad
                 P_2=\sum_{\zeta^3=1}\zeta^{-2}\rho_\zeta.          \tag{1}
$$
Assume its forward dilations $F_i=\sigma^i F$, $i\ge0$, satisfy
some nontrivial left linear dependence over $\mathcal F$.

## 1. Finite dimension before completion

Take a dependence of shortest length on consecutive $F_i$ starting
at zero. Every shifted dependence can be moved back by one if it
starts at a positive index. In fact, clear denominators on the left
and split each rational coefficient in $1,X,X^2$ over $k(X^3)$.
Each of the three pieces is algebraic separately, by projection with
cube roots of unity. An algebraic series in $X^3$ remains algebraic
after undoing that substitution since $k(X)/k(X^3)$ is algebraic.
Thus at least one nonzero relation descends. Consequently we have
$$
                    F=\sum_{i=1}^d W_i F_i,\qquad W_d\ne0,           \tag{2}
$$
where $W_i\in\mathcal F$ and every d consecutive $F_i$ form a
basis of their common left span M. Here $d\ge1$.

All $G_\zeta=\rho_\zeta F$ belong to M. Rotate (2) and induct on
the order of the root using $\rho_\zeta\sigma^i=\sigma^i
\rho_{\zeta^{3^i}}$. Conversely the span of the $G_\zeta$ is
$\sigma$-stable by
$$
              \alpha X(1+\tau)\sigma G_{\alpha^3}
                          =\tau P_2 G_\alpha,                     \tag{3}
$$
so it equals M. The substitutions are semilinear on M and respect
the same identities. One can check each assertion with left
fractions by clearing a common denominator before applying the
substitution. Equivalently, assign coordinates in the basis
$F_0,\ldots,F_{d-1}$ by solving left skew polynomial relations.
Common left multiples and injectivity on the Laurent quotient
show independence of the choice of denominator, as in LABELS.
An exact polynomial relation between actual elements holds in M
if and only if it holds in the Laurent quotient.

## 2. A nonvanishing test

For $n\ge0$ let $L_n$ be the K-span of $\tau^i G_\zeta$ with
$i\ge n$, and $L=L_0$. We first show $F\notin L_1$. Define
$$
 \lambda_+=\max_{W_i\ne0}\frac{-o(W_i)}{i},\qquad
 \mu_m\left(\sum_{i=0}^{d-1} c_i F_{m+i}\right)
              =\min_i\big(o(c_i)+(m+i)\lambda_+\big).
$$
Substituting (2) at m shows $\mu_{m+1}(v)\ge\mu_m(v)$. Let r be
the last maximizing index in the definition of $\lambda_+$.
For F the minimum remains zero and is attained only among the
first r positions. Indeed, whenever the first position attains
the minimum, substitution sends its leading term to position r
of the next basis without cancellation. The old term there, if
present, was outside the first r positions. When the first
position is above the minimum the leading terms just shift.
Only maximizing coefficients of (2) can carry leading terms
through the substitution. This proves the claim by induction.

For each fixed rotation, all sufficiently late bases are fixed
pointwise. Order is invariant under rotation of scalars. It follows
that $\lim_m\mu_m(G_\zeta)=0$ for all $\zeta$. Every element of
$L_1$ has limiting value at least one by the minimum inequality,
proving $F\notin L_1$.

## 3. The integral lattice

The K-space $L/L_1$ has dimension $1\le s\le d$. Indeed any $d+1$
rotations satisfy a nonzero polynomial relation by clearing
denominators. If all coefficients have positive order, split each
operator as $\tau B+X\tau C$ over $K[\tau]$ and take either nonzero
relation of smaller order. This is valid by splitting the actual
Laurent equation on even and odd exponents, including its algebraic
error. We eventually get a nonzero constant coefficient somewhere.
Choose rotations $G_1,\ldots,G_s$ giving a basis modulo $L_1$,
where we now use subscripts $1,\ldots,s$ to enumerate the selected
rotations, with $G_1=F$.

The completion $\widehat L=\varprojlim L/L_n$ is free over
$\mathcal O$ in this basis, and the kernels of projection to $L/L_n$
are exactly the rows of order at least n. For generation, substitute
the basis expressions modulo $L_1$ successively into remainders.
For independence, if $\sum A_i G_i\in L_n$, $n\ge1$, with
polynomial $A_i$, then all their constants vanish. Write
$A_i=\tau B_i+X\tau C_i$ and split the right side in
$\tau L_{n-1}+X\tau L_{n-1}$. The two resulting relations belong
to $L_{n-1}$ by the same splitting as above. Induct on n.

Use the column G of basis symbols, with row coordinates on the left.
Extend the lattice to $E=\mathcal D^s$ in this basis. There is a
canonical $\mathcal F$-linear map $q:M\to E$ sending actual
rotations to their images in the completion. Indeed every relation
over $\mathcal F$ between rotations transfers, by clearing
denominators and then inverting the common denominator in
$\mathcal D$. The image spans E over $\mathcal D$. We will often
suppress q. Write
$$
                   \rho_\zeta G=V_\zeta G,\qquad \sigma G=U G.
$$
The rotation matrices are in $\mathrm{GL}_s(\mathcal O)$ by
preservation of all $L_n$. For dilation, define each row via (3),
inverting $\alpha X(1+\tau)$ in $\mathcal O$. Then U has entries
of order at least one. These semilinear operations on E intertwine
q. To verify this for dilation on an arbitrary rotation, approximate
its lattice coordinate by polynomial rows modulo order n. By (3)
the images of all elements of $L_n$ have order at least $n+1$ in
the lattice. Thus substitution in the approximations converges
to the required image. Relations over $\mathcal F$ transfer by
semilinearity. The image under $\sigma$ spans E since already in M
the $F_1,\ldots,F_d$ span. Thus U is invertible over $\mathcal D$.
The cocycle identities follow from those on M.

## 4. The smallest slope

Write $u(v)$ for minimum coordinate order on E. The vectors
$v_i=q(F_i)$, $0\le i<s$, form a $\mathcal D$-basis. In fact all
$v_i$ together span, and once an iterate depends on its predecessors
their span contains all subsequent iterates. Consecutive bases
remain bases by invertibility of U and preservation of invertible
matrices by coefficient substitution. Write
$$
          v_s=\sum_{i=0}^{s-1}a_i v_i,\qquad
          \lambda=\min_{a_i\ne0}\frac{o(a_i)}{s-i}.                \tag{4}
$$
Here $a_0\ne0$. Put
$$
          b\left(\sum_{i=0}^{s-1}c_i v_i\right)
                    =\min_i(o(c_i)+i\lambda).
$$
We have $b(\sigma v)\ge b(v)+\lambda$ by (4). The difference
between b and u on nonzero vectors is bounded by a constant, using
the two fixed change-of-basis matrices. In particular, for
$$
       U^{(n)}=(\sigma^{n-1}U)\cdots(\sigma U)U
$$
we have the uniform lower bound
$$
                    o(U^{(n)})\ge n\lambda-O(1).                   \tag{5}
$$
For $v_0$ one has equality $b(\sigma^n v_0)=n\lambda$ for all n.
Indeed the first $s-1$ shifts are exact. Subsequently the leading
positions stay among those from the first minimizing index of (4)
through $s-1$. If the last position attains the minimum, it
contributes without cancellation at that first minimizing index
after substitution. Otherwise leading positions just shift.
Since $u(\sigma v)\ge u(v)+1$, we conclude $\lambda\ge1$.

Define
$$
 b_\infty(v)=\lim_{n\to\infty}\big(b(\sigma^n v)-n\lambda\big),
 \qquad
 \nu(v)=\inf_\zeta b_\infty(\rho_\zeta v).
$$
The limit is nondecreasing before taking the infimum. The rotation
values differ from $b_\infty(v)$ by a bounded amount when finite,
and are all infinite if one is. Indeed
$\sigma^n\rho_\zeta=\rho_\eta\sigma^n$ for any
$\eta^{3^n}=\zeta$, and rotations preserve u. Thus $\nu(v_0)$ is
finite. This function takes values in $h^{-1}\mathbb Z\cup\{\infty\}$
for $\lambda=p/h$ in lowest terms. It satisfies
$$
 \begin{aligned}
 \nu(cv)&=o(c)+\nu(v),&
 \nu(v+w)&\ge\min(\nu(v),\nu(w)),\\
 \nu(\rho_\zeta v)&=\nu(v),&
 \nu(\sigma v)&=\nu(v)+\lambda .                                  \tag{6}
 \end{aligned}
$$
Here $c\in\mathcal D^\times$. The last equality uses surjectivity
of cubing on the group of roots of 3-power order. The infinite
kernel is a subspace and we pass to its quotient $E'$.

## 5. A basis respecting the order

We give the remaining construction in a form also valid if a
different function satisfying (6) is supplied, with finite value
at F and discrete finite values. On the quotient by its infinite
kernel we call the resulting function an order. It admits a basis
$e_1,\ldots,e_r$ with
$$
 \nu\left(\sum_i c_i e_i\right)=\min_i(o(c_i)+\beta_i),
                    \qquad 0\le\beta_i=\nu(e_i)<1.                 \tag{7}
$$
Here and below discrete values may lie in a finite union of
translates of $\mathbb Z$. For a proof take a maximal list
satisfying (7), rescaling by powers of $\tau$ as necessary.
Its length is at most the dimension. Every vector outside its
span can be matched to strictly higher order by a combination of
the list, since otherwise adjoining it preserves (7). Iterating
this improvement, the orders go to infinity and the successive
coefficients converge in the complete division ring $\mathcal D$.
The limit represents the given vector by the minimum inequality.
This proves spanning.

Rotations in this basis have invertible integral matrices over
$K_*[[\tau]]$, and the matrix of $\sigma$ has order at least one,
by (6)–(7). For $\sigma^h$ the matrix A starts at order p. Its
coefficient there is invertible. There is a subtlety here since
$\sigma^h$ is not surjective on the coefficient field. To verify
invertibility, take any nonzero row of scalars $c_i\in K_*$.
Split each uniquely as
$$
                  c_i=\sum_{b=0}^{3^h-1} X^b\,\sigma^h d_{bi}.
$$
This basis over $\sigma^h K_*$ follows from the ordinary splitting
in $k(X^{1/2^D})$ and coprimality of $2^D$ and $3^h$.
The vectors $X^b\sigma^h(\sum_i d_{bi} e_i)$ are the Fourier
projections of $\sum_i c_i\sigma^h e_i$ under the $3^h$-th roots,
since those rotations fix $\sigma^h e_i$. The order of a projection
cannot be smaller by (6). A nonzero projection has order in
$[p,p+1)$ by (6)–(7). If the leading coefficient of A were killed
by the row $(c_i)$, the sum would have order at least $p+1$.
This is impossible.

Finally, in the adapted basis the coefficients of the rotation
matrices at each fixed order j belong to $k(X^{1/2^{D_j}})$ for
a common $D_j$ independent of the rotation. In fact choose lifts
$e=B G$ and write $G=P e$ in the quotient. Here B and P are fixed
matrices over $\mathcal D$. The adapted rotation matrix is
$(\rho_\zeta B)V_\zeta P$ with the original $V_\zeta$ in
$\mathrm{GL}_s(\mathcal O)$. At order j only finitely many orders
of B and P can enter. The same argument applies to any integral
rotation lattice with a basis of rotations in place of G.
