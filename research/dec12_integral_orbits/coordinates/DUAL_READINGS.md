# Counting integer sums and detecting short relations between readings

**Proposed written theorems.** The first result is finite and elementary.
Use binary logs and $\gamma=\log 3$. For each starting integer x in
a finite set E, take a path
$$
        v_0=x,\quad 2v_{j+1}=3^{e_j}v_j+k_j,\quad
    v_j,k_j\in\mathbb Z,\quad |k_j|\le K,\quad e_j\in\{0,1\}
               \qquad (0\le j<T).
$$
Take $K,T\ge1$, $D=\max E-\min E\ge1$. Write $q(j)$ for the
sum of the e's before j on the path in question. For an integer
$h\ge1$, write hE for **all** sums of h starts with repetitions allowed.

Choose $J\ge1$ disjoint intervals $[s_i,t_i)$, in time order,
$n_i=t_i-s_i\ge1$. Assume $q_i=q(s_i)$ is common to all the
paths and
$$
                  2^{n_i}\mid v_{s_i}(x)-v_{s_i}(x')
                               \qquad(x,x'\in E).                 \tag{1}
$$
Equal readings in [Readings §1](READINGS.md) imply (1) and the
common-count condition. The present argument only needs (1).
For instance on shortcut paths one can fix just the parity words
on these intervals and the counts on the intervening gaps.
Let
$$
 D_i=\max_{x\in E,\ 0\le j\le s_i}
             \big(\gamma(q_i-q(j))-(s_i-j)\big).
$$
This version of the terminal ascent uses **the whole prefix**.
In contrast, we also give a rank bound using just the intervening
gaps in §3. Drop intervals with $n_i<D_i$ for §§1–2.

## 1. An effective alternative, allowing arbitrary J

Take any integers $0\le b_i\le n_i-D_i$. Let
$$
  w_i(x)=(v_{s_i}(x)-v_{s_i}(\min E))/2^{n_i},\qquad
  w_0(x)=x-\min E,\qquad b_0=0.
$$
Use W for the rational span of the rows
$(w_i(x))_{0\le i\le J}$, of dimension r. Take an integer
basis of the primitive lattice $W\cap\mathbb Z^{J+1}$ as rows
of a matrix L. For any set B of r columns write $M_B$ for
the absolute value of its minor. Then
$$
 |hE|\, M_B\,2^{\sum_{i\in B} b_i}
                    \le (r+1)!\, D (6hKT)^r .                    \tag{2}
$$
In particular every independent set of readings is charged its
full b weight. One can extend such a set to a basis. This uses
rank over the family of starts, with no bound on a height threshold.

Here is a second conclusion with
$$
               \mathcal L=(r+1)!\,(6hKT(2J+3))^r .
$$
There are at least
$$
          \boxed{\qquad \frac{|hE|\,2^{\sum_i b_i}}{D\mathcal L}
                                      \qquad}                     \tag{3}
$$
different integers P of the form
$$
      P=\sum_{i=1}^J c_i 2^{T-t_i}3^{q_i},\qquad
      |P|\le 2KTJ\,2^T/D ,
      \quad c_i\in\mathbb Z,\quad |c_i|<2^{b_i},\qquad
                \sum_i c_i w_i(x)=0\quad (x\in E).                \tag{4}
$$
Thus a violation of the full additive bound suggested by (2)
forces many *short exact relations*, with a common real
near-cancellation test (4). This is a test involving the clocks
of the readings. The $k_j$ and the observed labels do not occur
in the test on P. Zero can count as one value of P.

### Proof of (2)

Let $\lambda_i=3^{q_i}2^{-t_i}$ and $\lambda_0=1$.
The telescoping identity for the paths gives
$$
  w_i(x)=\lambda_i (x-\min E)+\epsilon_i(x),\qquad
             2^{b_i}|\epsilon_i(x)|\le 2KT,\qquad
                     2^{b_i}\lambda_i\le1 .                       \tag{5}
$$
Indeed each additive term in $v_{s_i}$ has the factor
$2^{j-s_i}3^{q_i-q(j+1)}\le2^{D_i}$. The launch term uses
$j=0$ in the maximum for $D_i$.

It suffices to consider $M_B>0$. Take the sums of h rows and
project onto B, scaling each selected coordinate by $2^{b_i}$.
The projected set has at least $|hE|$ points since the projection
is injective on W and the original zeroth coordinate records
the sum up to translation. Its affine span has dimension r
since the zero row occurs. The projected lattice has covolume
$M_B 2^{\sum_{i\in B} b_i}$.

For clarity, in a rank-r lattice of covolume V the hull of N
points spanning the ambient space has volume at least
$(N-r)V/r!$. Start with a simplex on $r+1$ points. On inserting
a new point outside the current hull, that point and a visible
boundary facet give at least one additional simplex. For an
insertion in the hull, split the simplices containing the face
in whose relative interior the point lies. The face has positive
dimension and the number of simplices increases by at least one.
These steps give a triangulation using the inserted points, taking
cones on all visible boundary facets in the outside case. Each
nondegenerate lattice simplex has the stated minimum volume $V/r!$.

By (5) the projected hull lies in
$$
  \{t u:0\le t\le hD\}+[-2hKT,2hKT]^r,\qquad
                       u_i=2^{b_i}\lambda_i\le1 .
$$
Cut the parameter into D intervals of length h. Each corresponding
part of this sum is in a box of side $6hKT$. Since $N\ge r+1$
we have $N-r\ge N/(r+1)$, proving (2).

### Proof of (3)

Choose B maximizing $M_B 2^{\sum_{i\in B} b_i}$. Write $\ell_i$
for the columns of L. In the B basis, the absolute value of
coordinate j of $\ell_i$ is at most $2^{b_j-b_i}$ by Cramer's
rule. Let the digits $0\le a_i<2^{b_i}$ be integers, so $a_0=0$.
For the column sum $\sum a_i\ell_i$, every basis coordinate
j has absolute value at most $(J+1)2^{b_j}$. The possible
coordinate vectors belong to $L_B^{-1}\mathbb Z^r$, a union
of $M_B$ translates of $\mathbb Z^r$. Therefore the number of
different sums is at most
$$
             M_B (2J+3)^r 2^{\sum_{i\in B} b_i}
                                    \le D\mathcal L/|hE|
$$
by (2). Fix a largest fibre, and subtract one member of the
fibre from all its members. The resulting c's annihilate
every row of W and have the required size.

Equation (5) at $x=\max E$ gives the bound on P in (4).
The P's are different. For two distinct digit vectors in
the fibre, let i be their last different position. Its contribution
to the difference has binary valuation strictly less than
$T-t_i+b_i\le T-s_i$ by oddness of 3. All earlier terms have
valuation at least $T-s_i$. This proves (3).

## 2. Separated windows containing many shorter readings

Here is one consequence making no assumption on r. Suppose
$L_*\to\infty$, $T=O(L_*)$, $\log D\asymp L_*$ and
$$
                        J\log(2hKTJ)=o(L_*).
$$
Group the readings into a **fixed** number of consecutive lists
of indices. Write l and u for the first and last index in a list.
Suppose
$$
         \sum_{\rm lists}(t_u-\gamma q_l)
                               \le \log D+o(L_*).                 \tag{6}
$$
Then
$$
       \boxed{\quad \log|hE|+\sum_i b_i
                             \le \log D+o(L_*).\quad}             \tag{7}
$$
The width $t_u-\gamma q_l$ is the time span of a list plus
$s_l-\gamma q_l$. Thus in a flat clock with
$s_i-\gamma q_i=o(L_*)$ uniformly, (6) allows total span up
to $\log D$ at linear order, even when the overall horizon T
is considerably longer. In using $b_i\approx n_i$ on **many**
readings one also needs small total ascent cost, for example
$\sum_i D_i=o(L_*)$. Merely knowing that the maximum ascent
is sublinear need not give this.

The sumset cost in (7) uses the actual integer starts. One
can use it for normalized quotients as well. The closely related
[merged-mask bound](../excursions/MERGED_MASK.md) reads sums
in a single contiguous window, with several possible predictors.
Here even a single common profile can be read in widely separated
pieces. The proof of (7) uses a qualitative Subspace Theorem,
only in the **number of lists**.

**Proof.** Suppose the left side of (7) exceeds $\log D$
by at least $\delta L_*$ for fixed $\delta>0$. We can arrange
that the right side of (6) is $\log D-\delta L_*/4$, while
retaining a violation by at least $\delta L_*/2$. Indeed
$|hE|\le hD+1$ so the sum of the b's is at least
$\delta L_*-o(L_*)$. Drop zero-bit readings. Every list width
is at least the sum of its b's, since $s_l-\gamma q_l\ge-D_l$.
In a list, dropping the last reading decreases the width by at
least its b, using width zero for the empty list. To remove
only j of its last bits, decrease $b_u,t_u,n_u$ by j, leaving
$s_u,q_u$ fixed. Condition (1) is preserved. Remove a total of
$\lceil\delta L_*/3\rceil$ bits in this manner. We may omit
any newly empty lists.

Now decrease each remaining b by
$R=\lfloor\sqrt{L_*/J}\rfloor$, dropping nonpositive results.
This costs $o(L_*)$ and leaves $R\to\infty$. Apply (3)–(4) to
get a nonzero P. Decompose it into the sums $P_a$ contributed
by individual lists a, omitting zero sums. Pass to a fixed set
of contributing lists. For each such list,
$$
 \begin{split}
        |P_a|&\le J2^T,\qquad
             2^{T-t_u}3^{q_l}\mid P_a,\\
        T-t_u&\le v_2(P_a)<T-s_l-R .
 \end{split}                                                     \tag{8}
$$
The absolute bound uses $b_i+\gamma q_i\le t_i$.
The valuation argument is the last nonzero digit test in §1,
now with the extra room R. Thus valuations belonging to different
lists are separated by at least R.

Use the coordinate forms at 2 and 3, and at infinity replace
one coordinate by the sum P. By (4), (8) and the strict form
of (6) the product of the absolute values of these bases on
the integral tuple is at most
$$
       2^{\sum_{\rm contributing}(t_u-\gamma q_l)-\log D+o(L_*)}
                              \le 2^{-\delta L_*/4+o(L_*)}.
$$
Removing noncontributing lists did not increase the width sum.
The tuple has size $2^{O(L_*)}$. By the
[rational Subspace Theorem with finite places](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2)
a fixed proper rational subspace contains infinitely many of
these tuples. That is impossible since in a fixed nontrivial
integer relation the nonzero terms would have different binary
valuations by (8), once R is large. If just one list contributes,
the product formula already gives a contradiction. This proves (7).

## 3. The adjacent-gap rank bound

Return to the finite setting. Here take $s_1=0$, use the
actual read equality
$$
  2^{n_i}v_{t_i}-3^{q(t_i)-q_i}v_{s_i}
$$
common on all paths, and require the counts at both ends
to be common. There is no need for $n_i\ge D_i$ in this section.
The zeroth column is redundant. Form the basis B from indices
$1,\ldots,J$ by greedily adding an independent column, in order.
Use $M_B$ as in §1, again with the zeroth column included in W.

Write $G_i$ for the largest log multiplier on a suffix of the
gap $[t_{i-1},s_i)$, over all paths, and put $G_1=0$. Then
$$
  \boxed{\displaystyle
       |hE| M_B\, 2^{\sum_{i\in B}(n_i-G_i)}
                          \le (r+1)!\,D (6hKT)^r.}               \tag{9}
$$
In the projected hull use first the selected coordinates
$2^{n_i}w_i$. The first coordinate, which is selected since
$D\ge1$, has range $[0,hD]$. For each $i\in B$ after the
first, subtract from $2^{n_i}w_i$ the preceding
$2^{n_{i-1}}w_{i-1}$ times the ratio
$3^{q_i-q_{i-1}}2^{s_{i-1}-s_i}$. This triangular transformation
has determinant one even when $i-1\notin B$, because that
coordinate is in the span of earlier selected ones.
The resulting value on an individual row is at most
$2KT2^{G_i}$ in magnitude by the adjacent cancellation of
[Readings (2)](READINGS.md). Apply the lattice volume argument
of §1 in these coordinates. This proves (9).

These are finite rank tests and an asymptotic bound on a
prescribed span of windows. For arbitrarily many isolated
readings of small relative width, neither full rank nor
a small enough number of the integers in (4) has been shown.
No descent or exclusion of all escapes follows here.

[DualReadings.lean](DualReadings.lean) checks digit separation
for P under the disjointness condition and the bound on the real
value of a relation from the residual bounds. The indices there
go from least to most significant and the common denominator M
in `cancellation` is $2^T$. The lattice count, hull argument
and Subspace Theorem remain written mathematics.
