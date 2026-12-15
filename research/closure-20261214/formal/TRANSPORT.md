# Polynomial congruences at moving dates

**PROPOSED written theorem.** At finitely many logarithmically
separated dates, no primitive polynomial congruence of bounded
degree holds a positive fraction of the time on a long flat
ordinary shortcut path. This works at **every** modulus of at
least a fixed positive power of the height, including powers
of two or three. On a band of bounded height ratio the modulus
can tend to infinity arbitrarily slowly.

The coefficients can have unbounded height. They can also move
with the observation date, for example as powers of fixed
integers or as polynomials of the date and the running odd
counts. An additional choice of small coefficients is free
at each date.

The argument tracks linear subspaces spanned by conditions at
nearby dates. Two transports of one subspace to another with
the same counts differ by a translation. The possible translations
must miss at least one direction. This produces a linear
constraint on the *integer affine offsets* on a long stretch,
even for a nonlinear test modulo a composite integer.

The analytic input is [PR 232, ERASURE_SMOOTHING §§1–3][smooth],
including its use of the Subspace Theorem. Compare the distinct
list and tolerance conclusions of [STENCILS](STENCILS.md) and
the power-saving conclusion for large moduli in
[CLOCKS](CLOCKS.md).

[smooth]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/ERASURE_SMOOTHING.md

## 1. Basic theorem

Use binary logs. Fix $\eta,C,c>0$ and positive integers d and D.
Take $X=2^L\to\infty$ and $P\ge X^\eta$ consecutive launches on
a positive shortcut path
$$
          2x_{i+1}=3^{e_i}x_i+e_i,\qquad e_i=x_i\bmod 2 .
$$
Take offsets that can depend on L,
$$
  0\le t_1<\cdots<t_d\le CL,\qquad t_{j+1}-t_j\ge cL,\qquad
  V_i=(x_{i+t_1},\dots,x_{i+t_d}),\quad 0\le i<P .
$$
Let $M\to\infty$ be an integer, $m=\min(\log M,L)$.
Assume
$$
 \max_{0\le i\le P+\lceil(C+2)L\rceil}|\log x_i-L|\le W,\qquad
             W=o(m).                                             \tag{1}
$$
Repetitions are allowed. Equivalently one can trim
$O_{C}(L)$ launches at the ends of a path.

Take a polynomial F in d variables of degree at most D with
integer coefficients, depending on L if desired. Suppose the
gcd of M and all its coefficients is $2^{o(m)}$, for example
one. Then
$$
          \boxed{\qquad
          \#\{0\le i<P:\ M\mid F(V_i)\}=o(P) .\qquad}            \tag{2}
$$
In particular, on any band $c_1X\le x_i\le c_2 X$ with fixed
positive constants, **every weak limit** of the laws of the
$V_i$ on $\mathbb Z_p^d$ gives mass zero to the zero set of
each nonzero polynomial over $\mathbb Q_p$, for every prime p.
To see this, clear p-adic denominators and normalize so that
some coefficient is a unit. Reduction modulo $p^j$ gives a
clopen test for fixed j. A positive limiting mass on the zero
set would give such a mass for all these tests. Diagonalize
along the limiting subsequence, choosing $j\to\infty$ slowly,
and apply (2) to integer representatives.

The order of quantifiers in this consequence matters. It
excludes mass on each prescribed hypersurface. It does not
assert that a sample is algebraically independent over the
ambient coefficient field.

## 2. Moving coefficients

Put $\Phi(z)$ equal to the column of all N monomials in d
variables of degree at most D, including one. Fix an integer
$k\ge1$. Choose vectors $a_i\in\mathbb Q^k$ and matrices
$B_i\in\mathbb Z^{N\times k}$. Require
$$
       a_{i+1}=S_i a_i,\qquad S_i\in\mathcal S,\qquad
       \max_{i,b,l}|(B_i)_{b,l}|\le 2^u,\qquad u=o(m),            \tag{3}
$$
where $\mathcal S$ is any fixed finite commuting set in
$\mathrm{GL}_k(\mathbb Q)$. No independence or regularity
is assumed of the choices. In particular $a_0$ can be
arbitrarily large, and the small matrices can be chosen after
seeing the entire orbit.

A date is **marked** if
$$
 \begin{split}
              f_i=B_i a_i&\in\mathbb Z^N,\\
              \gcd(M,(f_i)_1,\ldots,(f_i)_N)&\le 2^u,\\
                       M&\mid F_i(V_i),\qquad
              F_i(z)=\Phi(z)^{\mathsf T} f_i .
 \end{split}                                                     \tag{4}
$$
Then the number of marked dates is $o(P)$.
Use $a_i$ constant, $B_i$ the identity for (2).
Here are other direct applications.

* Every date may ask for **any** primitive polynomial congruence
  with coefficients of absolute value $\le 2^{o(m)}$, with
  the bound uniform over the dates. Take $a_i=(1)$.
* For one arbitrary large-coefficient polynomial F with
  nonconstant coefficients jointly coprime to M, one may
  ask for distance at most $2^{o(m)}$ from $F(V_i)$ to $M\mathbb Z$.
  Adjoin a constant one to $a_i$ and subtract the small
  integer discrepancy in the constant term of $F_i$.
* Fixed-degree expressions in i and the running counts
  $\sum_{s<i}e_{s+t_j}$ can enter the coefficients with
  arbitrary fixed integer prefactors depending on L. Include
  the monomials in these clocks in the vector, in separate
  copies scaled by the prefactors. Their updates are commuting
  integer translations on the arguments, acting by invertible
  matrices on the monomials. To multiply by fixed nonzero
  rational bases raised to linear combinations with fixed
  integer coefficients of these clocks, use the corresponding
  scalar multipliers on the copies. The integrality and gcd
  conditions at marked dates still apply.

This does not allow an arbitrary large polynomial chosen
separately at each date.

## 3. The subspaces at a date

For an invertible affine map g of d variables with rational
coefficients write
$$
                  \Phi(g z)=R_g\Phi(z).
$$
These are invertible rational matrices, with
$R_{g'g}=R_{g'}R_g$. Let $g_{ij}$ be the affine update from
$V_i$ to $V_j$ using the observed parity words in each
coordinate, and let $S_{ij}$ be the product taking $a_i$
to $a_j$. For reverse time take the inverse maps. All
these maps compose exactly on the *whole* affine or linear
space. In particular the matrices
$$
 A_i=\Phi(V_i)a_i^{\mathsf T},\qquad
 \mathcal R_{ij}(A)=R_{g_{ij}} A S_{ij}^{\mathsf T}
$$
satisfy $A_j=\mathcal R_{ij}(A_i)$. On matrices let
$b_j(A)=\sum_{v,l}(B_j)_{v,l} A_{v,l}$.
Thus $b_j(A_j)=F_j(V_j)$.

Work in the rational vector space of $N\times k$ matrices.
For any positive radius h define
$$
        U_i(h)=
        \bigcap_{\substack{0\le j<P,\ |j-i|\le h\\ j\text{ marked}}}
                        \ker (b_j\circ\mathcal R_{ij}) .           \tag{5}
$$
These are kernels over $\mathbb Q$. The specific matrix
$A_i$ need not lie in the subspace. Each displayed form
takes on $A_i$ a value divisible by M.

Each form can be written with a common integer denominator
and integer numerators of absolute values at most
$2^{O(1+h+u)}$, including the denominator itself. Indeed
the affine branch matrices for one step and their inverses
belong to fixed finite sets, as do the updates in (3).
Matrix sizes are fixed. Select at most $Nk$ forms whose
kernels give the same intersection. In particular
$$
           \#\{\text{possible }U_i(h)\}\le 2^{O(1+h+u)}.          \tag{6}
$$
No cost proportional to $hu$ is needed.

### Translations stabilizing a marked subspace

For a subspace U put
$$
        H(U)=\{v\in\mathbb Q^d:\ R_{T_v}U=U\},\qquad T_v z=z+v ,
$$
with the action on the left of matrices. If i is marked
and $h=o(m)$, then $H(U_i(h))$ spans a **proper**
rational subspace of $\mathbb Q^d$ for large L.

Indeed, if it spans all directions, take a basis of translations
in it. The action of every integer combination preserves U.
For fixed $A\in U$, the coordinates of $R_{T_v} A$ are polynomials
in v. Applying any annihilating form of U gives a polynomial
vanishing on the whole integer grid in the chosen basis.
It vanishes identically by repeated univariate interpolation.
Thus every rational translation preserves U, using also its
inverse.

At a marked i the form $b_i$ vanishes on U. For each
$v\in\{0,\ldots,D\}^d$, so does $b_i(R_{T_v}\,\cdot)$.
Express each of these forms as a rational combination of
the selected forms in (5). A common positive multiplier
$Q\le 2^{O(1+h+u)}$ makes the combination coefficients
integers. This follows by clearing the boundedly many
denominators and using a full-rank minor of the selected
independent rows. Evaluating at $A_i$ gives
$$
                        M\mid Q F_i(V_i+v)
                          \quad(v\in\{0,\ldots,D\}^d).
$$
Interpolation on this fixed grid, after a fixed integer
multiplier depending only on $D,d$, gives the same divisibility
for all coefficients of $F_i(V_i+z)$. Translating back by the
integer vector $-V_i$ preserves divisibility. By the gcd
condition in (4), $M\le 2^{O(1+h+u)}$, a contradiction.

## 4. Transport over longer intervals

We can choose integer radii $h,n$ with
$$
       1+W+u\ll h,\quad h=o(n),\quad n=o(m),\quad n\to\infty
$$
so that $U_i(h)=U_i(n)$ outside $o(P)$ dates. Indeed, between
$\sqrt{m(1+W+u)}$ and its geometric mean with m, choose
a growing number of successive radii with each ratio tending
to infinity. This is possible since the ratio of the endpoints
tends to infinity. At each date there are at most $Nk$ strict
drops of dimension. Average over adjacent pairs of radii.
Call the dates with equality stable.

Write $U_i=U_i(h)$. For two stable dates at distance at most
$n/2$, we have
$$
                         \mathcal R_{ij} U_i=U_j .                \tag{7}
$$
In fact every form defining $U_j(h)$ pulls back to a form
defining $U_i(n)$, and conversely with the roles reversed.

For $i<j$ put $\ell=j-i$. Write
$$
       g_{ij}(z)=2^{-\ell}
                   \big(\operatorname{diag}(3^{q_v})z+B\big)      \tag{8}
$$
where $q_v$ are the odd counts in the d coordinates, and B
is the vector of integral offsets. Consider all stretches
of the same length with stable marked endpoints and the
same $U_i,U_j$, counts and $S_{ij}$. In (7) compose one
transport with the inverse of another. The right actions
cancel, and the left action is translation by
$2^{-\ell}(B'-B)$ preserving $U_j$. By §3, **the vectors B
for the stretches in this class lie in a common proper
affine hyperplane over the rationals**. This statement is
an exact equality over the integers after clearing
denominators, irrespective of M.

## 5. The lost bits

Suppose at least $\delta P$ dates are marked along a subsequence,
with $\delta>0$. At least $\delta P/2$ are stable and marked
eventually. Take
$$
            T=\lfloor \mu L\rfloor,\qquad
            0<\mu<\min(1/d,c,1).
$$
A positive fraction of the initial dates in $[0,P-T)$
give at least $\delta T/4$ stable marked dates in their
length-T window, by averaging. Split the window into
cells of length $\lfloor n/2\rfloor$ with a possible
shorter last cell. Within each cell having at least two
stable marks, retain the interval from the first to the
last such mark, excluding the last departure. The total
length retained is at least $\delta T/8$ for large L,
since we lose at most one mark per cell in this count.

Make the retained stretches and the intervening gaps into a
partition, cutting also at cell boundaries. For each window
record the cuts and the vector of odd counts in **every**
piece. On retained stretches record the two endpoint
subspaces and the product $S_{ij}$. The latter has only
$(n+1)^{|\mathcal S|}$ choices by commutativity. By (6)
the total number of bits recorded is
$$
                     O\big((T/n+1)(\log n+h+u+1)\big)=o(L).
$$
Choose a common record with a set A of at least $P2^{-o(L)}$
initial dates.

Take any fixed number r of windows in A and add their
vector updates separately for each piece. The counts in
(8) are common, so the updates apply to the sum of the
vectors of states, replacing B by the sum of the r offsets.
On a piece of length $\ell\le n$ the individual coordinates
of B are bounded by $\ell\,2^{\ell+2W}$. To see this,
each additive contribution after division by $2^\ell$ is
at most the product of the later multiplicative factors,
which is at most the ratio of the final and intermediate
heights. Use (1) on both. Hence the coordinate sums have
at most $2^{\ell+O(W+\log n+1)}$ possibilities.

On a retained stretch one coordinate of the sum is determined
by the other $d-1$ using the hyperplane in §4. It follows that
the total number of lists of summed offsets for the whole
partition is at most
$$
              2^{dT-\delta T/8+O((T/n+1)(W+\log n+1))}
                         =2^{dT-\delta T/8+o(L)}.                 \tag{9}
$$
Each list fixes the vector of sums of starting states modulo
$2^T$. Indeed two solutions with the same list have differences
updated by the odd diagonal multipliers and the divisions by
two alone. Integrality at the end forces divisibility by $2^T$
at the start.

But the d observation intervals $[t_v,t_v+T)$ are disjoint,
with total length $dT<L$. By [ERASURE_SMOOTHING (1)–(3)][smooth]
with a fixed $\epsilon<\delta\mu/16$ and sufficiently large
fixed even r, the number of sums of r such vectors modulo
$2^T$ from A is at least
$$
                     2^{dT-\epsilon L-o(L)}.
$$
Here we use the trimmed path of $P-T$ launches, with lower
exponent $\eta/2$ if needed. The weight penalty for restricting
to A is $2^{o(L)}$. This contradicts (9) and proves §2.

The constraint $W=o(m)$ has a specific use. A long retained
stretch must pay for the height variation in the offset count,
while a short neighborhood used to define its endpoint
subspace must have small coefficient height compared with M.
Flatness at the scale of L by itself need not give this
comparison for very slowly growing moduli. Also the number
of coordinates and the degree here must stay fixed. There is
no descent assertion.

## Kernel-checked parts

[Transport.lean](Transport.lean) checks three finite steps
with Lean Std. First, it proves the integer grid divisibility
implication and its coefficient obstruction for any dimension,
degree and integer origin, with a multiplier depending only
on dimension and degree. It uses synthetic division, so the
argument does not assume factorials are invertible modulo M.
It also checks (7) and its stabilizer consequence for abstract
composable changes of coordinates. Finally the ordinary branch
identity is used to combine launch lists on each piece and
recover the low bits of the initial sum from the list of
records. The dimension arguments, analytic input and asymptotic
count are outside Lean.
