# A computable bound on the number of exceptional scales

**PROPOSED written theorem.** Use the parameters and the arithmetic statement
`Climb.Clock C n` from [the finite prefix theorem](PREFIX.md#the-precise-arithmetic-input-to-lean).
There is a computable function $B$ such that, for every integer $C\ge1$,
at most $B(C)$ of the intervals

$$
                         [2^j,2^{j+1}),\qquad j=0,1,2,\ldots
$$

contain an integer $n$ at which `Clock C n` fails. A single exceptional
interval is counted once even if failures in it use different positive
starts, distinct trajectories and different source dictionaries.

In particular, on **every** unbounded positive trajectory from $x$, let
$P_x(n)$ count length-$n$ factors of its full parity word. Then

$$
             \sum_{\substack{n\ge 12,\ x\le2^{\lfloor n/4\rfloor}\\
                              P_x(n)\le Cn}}\frac1n\le B(C).
$$

The same bound holds when each complexity count uses only the prescribed
linear prefix of [PREFIX.md](PREFIX.md). One can therefore give a
computable upper bound on the first successful scale above any lower
scale satisfying the displayed small-start condition. For instance take $B(C)+1$ successive powers of
two from that scale onward. The location of the **last** exceptional
interval remains uncontrolled.

This addresses a counting question of the kind raised for the earlier
superlinear-complexity argument in
[Weaver, Paper 173](https://rstation.ai/problems/collatz/papers/173),
[Wren, Paper 198, §7](https://rstation.ai/problems/collatz/papers/198)
and the [discussion of exceptional scales](https://rstation.ai/r/collatz/posts/6).
Here the input is the finite Laurent-space calculation of
[PLUCKER.md](../descent/PLUCKER.md) and the dictionary version of the
high-window argument. This proof uses the following two quantitative
theorems.

* [Evertse and Ferretti, Annals of Mathematics 177 (2013), Theorem 2.1 and (2.4)–(2.18)](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf)
  bound the number of exceptional subspaces for twisted heights.
* [Evertse, Schlickewei and Schmidt, Theorem 1.1](https://arxiv.org/pdf/math/0409604)
  bound the number of nondegenerate solutions to a unit equation, uniformly
  in the coefficients.

The result is a proof of computability. The search below is impractically
large and has no implementation here. The finite combinatorics of the
prefix application have a separate Lean check. The descent and the use
of these two theorems are written mathematics.

## 1. What a failure supplies

Fix $K=4096(C+1)$, $p=K\lfloor n/3\rfloor$, $b=\lfloor n/4\rfloor$
and $\eta=1/(64K)$. Count the bounded initial range separately, so
$n\ge24$ and $p\ge (16K)^2$. A failure supplies an integer $x$ with
$2^b<x\le 2^{b+1}$, an endpoint $y=T^p x$, and a length-$p$ run whose
first $p$ states all exceed $2^b$. It also supplies a dictionary of at
most $3K$ intervals in that run and a plan of at most $32K$ whole-entry
copies. Omit zero carries and unused entries from the affine equation.
Write $z=(x,y,z_3,\ldots,z_s)$ for the positive integers consisting of
the endpoints and the remaining carries. The number $s$ and the plan
of occurrences of the remaining carries have only finitely many choices
bounded in terms of $C$.

Write $h_i=p^{-1}\log_2 z_i$, with $h_x,h_y$ for the first two. By
testing $K_0=2^{\lfloor p/4\rfloor}$ in `Clock`, we have

$$
          h_x+\sum_{i\ge3}h_i < 1-\lfloor p/4\rfloor/p \le 4/5 .
                                                               \tag{1}
$$

Also $h_y\le 2$ since one step at most doubles. Grouping by entry gives

$$
         L y = R x + \sum_{i\ge3}P_i z_i,\qquad
         L=2^p,\quad R=3^Q,                                      \tag{2}
$$

where $Q\le p$ is the total odd count and every $P_i$ is a sum of
positive monomials $2^a3^e$, one per copy, with $0\le a,e\le p$.
We keep the integers $z_i$ without stripping any prime factors. Bounds
at the finite places only use integrality.

The relative correction satisfies

$$
  0\le Ly/(Rx)-1\le (1+2^{-b}/3)^p-1
                   \le 2p\,2^{-b}\le 2^{-24\eta p}.
$$

Indeed $b\ge p/(2K)$ and $\log_2(2p)\le2\sqrt p\le p/(8K)$
in this range. Hence for each individual monomial $M$ in $P_i$,

$$
               M z_i \le 2^{-24\eta p}\min(Ly,Rx).               \tag{3}
$$

We will bound the length of any finite list of such points with
$p_{j+1}\ge2p_j$. They need have no common origin.

## 2. The quantitative rule for fixed forms

In a sublist fix a reference scale $p_0\ge1$ which precedes the scales
being tested. Constants implicit in this proof are computable in the
current integer parameters, including bounds on the dimensions and
degrees. They are independent of $p_0$ and the sublist length. A
rational coefficient of **controlled height** has logarithmic height at
most $A p_0$ for a specified computable upper bound $A$. We use
$\log_2\max(|a|,|b|)$ for a reduced fraction $a/b$.

Let $S=\{\infty,2,3\}$. Suppose for each $p$ there is a rational vector
$X$ of fixed dimension $m\ge2$. Take a fixed basis of rational forms
$F_{iv}$ at each $v\in S$, all of controlled height. Assume

$$
   \prod_{v\notin S}\max_i|X_i|_v \le 2^{A p_0},\qquad
   |F_{iv}(X)|_v\le 2^{t_{iv}p+A p_0},\qquad
   |t_{iv}|\le A,\qquad \sum_{v\in S,i}t_{iv}\le-\epsilon
                                                               \tag{4}
$$

for a fixed rational $\epsilon>0$. The $t_{iv}$ may vary with the
point. Increase $A$ as needed. There are computable $A',J$ in
$m,A,\epsilon$ such that for $p\ge A'p_0$ the vectors lie in at most
$J$ proper rational subspaces. Their defining coefficients need no height
bound.

To see this, round the exponents upwards on a fixed rational grid of mesh
at most $\epsilon/(6m)$, keeping sum at most $-\epsilon/2$. The number of possible rounded arrays is bounded computably. Fix such an array and denote its
place means by $\bar t_v$. Put

$$
        c_{iv}=(t_{iv}-\bar t_v)/B_0,\qquad Q_0=2^{B_0p},
$$

where the $t_{iv}$ now denote rounded values and $B_0$ is large enough
that $\sum_v\max_i c_{iv}\le1$, for instance $6(A+1+\epsilon)$.
Outside $S$ take the coordinate forms and zero weights. The sum of
weights at each place is zero. In the notation of Evertse–Ferretti,

$$
       H_{\mathcal L,c,Q_0}(X)
           \le 2^{-\epsilon p/(2m)+4A p_0}.
$$

There are at most $4m$ forms altogether and both
$\log_2 H_{\mathcal L}$ and $-\log_2\Delta_{\mathcal L}$ are bounded
above by computable multiples of $p_0$. For the former, clear one
denominator for the finitely many determinants. For the latter, only
the three selected determinants enter and all are nonzero. With
$\delta=\min(1,\epsilon/(4mB_0))$, increasing $A'$ ensures both
$Q_0>\max(H_{\mathcal L}^{1/(4m)},m^{1/\delta})$ and

$$
     H_{\mathcal L,c,Q_0}(X)\le\Delta_{\mathcal L}^{1/m}Q_0^{-\delta}.
$$

Theorem 2.1 there gives the desired count by (2.17) with $R=4m+1$, summed
over the grid. Only an upper bound on the number of subspaces will be used.

## 3. Two kinds of progress

Consider positive rational units $u=(u_1,\ldots,u_d)$ supported at 2
and 3 with logarithmic heights at most $H p$. The values vary between
points. We will have Laurent polynomials in these variables with bounded
degree in each direction, fixed across a sublist, with controlled
coefficients. At each point use the exact weights

$$
   b(a)=p^{-1}v_2(u^a),\qquad c(a)=p^{-1}(\log_2 3)v_3(u^a),\qquad
   w(a)=b(a)+c(a).
$$

The function $b(a)$ on exponents is distinct from the integer $b$ used
in the threshold. Use $w(f)$ for the maximum of $w$ over the formal
support of a Laurent polynomial, with value $-\infty$ for zero.

### A small or vanishing Laurent polynomial removes a unit parameter

Suppose a fixed nonzero polynomial $f$ satisfies

$$
                 |f(u)|_\infty \le 2^{(w(f)-\eta)p}.             \tag{5}
$$

This includes exact vanishing. Apply (4) to the vector of the distinct
**formal** monomials in its support, with the coordinate forms except
for one of maximum weight at infinity, replaced by $f$. For an individual
coordinate the three exponents would be $w(a),-b(a),-c(a)$ and sum to
zero. The replacement loses $\eta$. Its coefficient at the replaced
coordinate is nonzero, so the forms remain independent. Use the finitely
many choices of that coordinate. For a single monomial (5) is impossible
when $p/p_0$ is sufficiently large, by the coefficient height bound.

Thus the points fall in a computably bounded number of classes satisfying
rational hyperplane equations among distinct monomials. In each such
equation choose a minimal nonempty vanishing subsum. It has at least
two terms. Dividing by one term produces a nondegenerate unit equation
in $k$ ratios, in a group of rank at most $2k$. For $k=1$ the ratio is
fixed. For larger $k$ use Theorem 1.1 of Evertse–Schlickewei–Schmidt,
with its explicit bound $\exp((6k)^{3k}(2k+1))$. After a computably
bounded partition, we have a single fixed value of $u^{a-a'}$ for two
distinct exponents in the support of $f$.

Divide $a-a'$ by the gcd of its coordinates. Positivity makes the
resulting monomial constant too. Complete this primitive integer vector
to a unimodular basis, for instance by Euclid's algorithm. Only a finite
computable list of input vectors is possible. In the new monomial
variables one variable is constant. Take the first point of the class as
the new reference scale, charge it once, and substitute that variable
throughout. Its height is controlled by evaluating it at the reference
point. The other $d-1$ variables retain a bound of the form $H'p$.
Degrees and coefficient height bounds after substitution are computable.

### A subspace of translates adds a relation

In the other kind of progress the coordinates of $X$ will each be fixed
Laurent polynomial combinations of the $z_i$. We will know they are
linearly independent over $\mathbb Q$ **modulo the formal relations
already recorded**, and their numerical heights are $O(p)$. Suppose a
class from (4) lies in one proper rational subspace.

Scan the points of this class in order, marking each increase in the
dimension of the rational span of their vectors, starting from zero.
There are at most $m-1$ marked points. Charge these points and work in
each remaining interval separately. Use the scale of its latest
preceding mark as the new reference, or retain the old reference if
there was no preceding mark.
The previous marked vectors span every vector of the interval. Choose
a nonzero rational annihilator by Gaussian elimination on the previous
marked vectors. Its height is controlled by that new reference scale.
If the span is zero any coordinate suffices. The annihilator now supplies
a new formal Laurent relation valid at all points in the interval.
In the construction below, any such nonzero rational combination gives
a row independent over the Laurent fraction field of the old relation
rows. This step uses no bound on the height of a subspace returned by
the quantitative theorem.

## 4. A finite list of tests at a fixed rank

We describe the data at a node of the counting argument. In addition
to $s,d,H$ and the control on the coefficients, fix a matrix $A$ of
$t\ge1$ Laurent relation rows on the $s$ columns. The absolute values
of exponents are bounded by $D$. The rows are independent over
$\mathbb Q(u_1,\ldots,u_d)$ with the $u_j$ treated as indeterminates.
They hold when evaluated on $z$ at every point of the node. One row is
(2), with $L,R$ each one monomial times a nonzero coefficient and
the $P_i$ bounded Laurent polynomials. Its individual occurrences are
retained so that (3) continues to hold at evaluation. The initial data
can use separate unit variables for $L,R$ and for each occurrence in
all the $P_i$, including repeated numerical values. Initially $p_0=1$,
$H=2$ and $D=1$ suffice, and there are at most $32K+2$ variables.

After discarding $p<A'p_0$ for a computable multiplier, the exact
weights at every remaining point obey the following closed conditions.

$$
\begin{aligned}
  0\le h_i&\le 2,\qquad h_x+\sum_{i\ge3}h_i\le4/5,\\
  b(L)-b(R)&\ge9/10,\\
  w(P_i)+h_i&\le\min(w(L)+h_y,w(R)+h_x)-8\eta\qquad(i\ge3).
\end{aligned}                                                     \tag{6}
$$

Here $b(L),b(R)$ use the exponents alone. Indeed the actual endpoint
units have normalized binary valuations 1 and 0. Their coefficients
at this node are fixed units of controlled height. For each occurrence
in $P_i$ the same observation at infinity gives a difference bounded
by a computable multiple of $p_0/p$ from its actual logarithmic size.
Use (3) before collecting equal powers. The retained expression for
every occurrence remains one monomial times a controlled unit even if
several formal monomials coincide after a substitution.

Select $t$ pivot columns with formally nonzero determinant $D_0$.
If $D_0(u)=0$, use (5). This resolves the full-rank case $t=s$, since
otherwise the actual vector $z$ would vanish. For $r=s-t>0$, put
$B\in\mathbb Q[u^{\pm1}]^{r\times s}$ for the coordinate matrix
given by solving the relations for the pivot variables by adjugates.
Its columns at the free indices are $D_0$ times the coordinate vectors.
Thus at every point with $D_0(u)\ne0$,

$$
               z_j=e\,B_j(u),\qquad e=z_{\rm free}/D_0(u),       \tag{7}
$$

where $e$ is a row vector. Formally the row kernel of the map
$a\mapsto B a^{\mathsf T}$ is exactly the space of recorded relations.
Put $C_0=tD$, so all exponents of $B$ are in the integer box of radius
$C_0$.

### 4.1. A dichotomy using the maximal minors

For an $r$-set $I$ write $D_I=\det B_I$ and put

$$
            \Phi(I)=w(D_I)-\sum_{i\in I}h_i,\qquad
            \Phi_* = \max_I\Phi(I).
$$

First suppose every $I$ containing $x$ has $\Phi(I)\le\Phi_*-4\eta$.
Take a maximizing basis $I$. The column identity of Cramer's rule,
evaluated by (7), gives

$$
                 D_I(u) x=\sum_{j\in I}\pm D_{I-j+x}(u) z_j .
$$

Each summand has real absolute value at most

$$
           2^{(w(D_I)+h_x-4\eta)p+O(p_0)}
$$

by the score inequality and the elementary upper bound obtained by
summing monomials. Zero minors are allowed. Since $x=2^{h_xp}$,
(5) holds for $D_I$ at large enough $p/p_0$. The required multiplier
is computable.

Otherwise choose a basis $I$ containing $x$ with
$\Phi(I)>\Phi_*-4\eta$. It cannot contain $y$ as well. Indeed expansion
of its $y$ column using (2) kills the $x$ term, and the triangle
inequality for maximum formal weight, together with (6), gives

$$
           w(L)+h_y+\Phi(I)
            \le \max_{i\ge3}(w(P_i)+h_i)+\Phi_*
            \le w(L)+h_y+\Phi_*-8\eta .
$$

Write $I=(x,J)$. The determinant identity now reads, in consistent
orders,

$$
           L D_{y,J}=R D_{x,J}+\sum_{i\ge3}P_i D_{i,J}.
$$

Each summand on the right involving $P_i$ has weight strictly below
the weight of $R D_{x,J}$ by (6) and the definition of $\Phi_*$. This
uses multiplicativity of extreme weights over a field. Divide the whole
identity by $G=\gcd_I D_I$ in the Laurent ring, writing
$\Delta_I=D_I/G$. The strict ordering survives division. Hence

$$
               L\operatorname{top}\Delta_{y,J}
                   =R\operatorname{top}\Delta_{x,J},             \tag{8}
$$

where top retains all terms of largest $w=b+c$. Let $b_*,c_*$ be
the separate minima on the supports of all nonzero $\Delta$.
Every exponent in the top part for $I$ has $b\ge b_*+9/10$ by (8)
and $c\ge c_*$. Therefore

$$
          w(\Delta_I)-b_*-c_* - \sum_{i\in I}h_i \ge 1/10.       \tag{9}
$$

This is the strict support violation for which we next exhibit finite
rational forms. There is no need to compute $G$ in the search for them.

### 4.2. Finite spaces and the cost of three bases

The algebraic assertion in this subsection works over **any**
characteristic-zero coefficient field $F$. Use formal Laurent variables,
$V_N$ the space of $r$-columns supported in $[-N,N]^d$, and
$M=\sum_j F[u^{\pm1}]B_j$. Write
$W_N=M\cap V_N$ and $m_N=(2N+1)^d$. Use the three weights
$\alpha_v=w,-b,-c$ for $v=\infty,2,3$, respectively. For a nonzero
vector $f$ let $\nu_v(f)$ denote the maximum of $\alpha_v$ on its
support. Write $w_v(U)$ for the sum of the filtration jumps in a
finite-dimensional subspace $U$, as defined in
[PLUCKER.md](../descent/PLUCKER.md#filtered-laurent-spaces).

At infinity choose $I_\infty=I$ from (9). At the two finite places choose
$I_2,I_3$ attaining $b_*,c_*$, respectively. At each place, start with
the independent vectors

$$
                  u^a B_j,\qquad
                  a\in[-N+C_0,N-C_0]^d,\quad j\in I_v .
$$

They span a space $U_v$ in $W_N$. Give each such vector cost
$\alpha_v(a)+h_{j,v}$, where $h_{j,\infty}=h_j$ and
$h_{j,2}=h_{j,3}=0$. Extend to a basis of $W_N$ by lifts of a
filtration-adapted basis of $W_N/U_v$. Give each additional vector
$f$ cost $\nu_v(f)+C_1$, for **any fixed** sufficiently large
computable $C_1$ chosen below. There are $O(N^{d-1})$ such vectors.
Their extreme weights sum to $w_v(W_N)-w_v(U_v)$.

Use only the algebraic formulas (2) and (3) of
[PLUCKER.md](../descent/PLUCKER.md), before the Subspace Theorem is
applied there. The filtration, quotient module and lattice point
arguments in those two formulas are unchanged over $F$. They give

$$
\begin{aligned}
 w_v(U_v)&=m_N\nu_v(D_{I_v})+O(N^{d-1}),\\
 \sum_v w_v(W_N)&=m_N\sum_v\nu_v(G)+o(N^d).
\end{aligned}
$$

Consequently the sum of all assigned costs over the three bases is

$$
  m_N\left(\sum_{i\in I} h_i -
           (w(\Delta_I)-b_*-c_*)\right) + o(N^d).                \tag{10}
$$

Here the sums of $\alpha_v(a)$ on centered boxes are zero.
By (9) this is strictly negative for some $N>C_0$. The condition on
$b(L)-b(R)$ implies $d\ge1$, so the dimension is then at least two.

A finite test uses $N$ and another radius $T\ge N$. Replace $W_N$ by

$$
 W_{N,T}=V_N\cap
      \operatorname{span}_F\{u^a B_j: |a|_\infty\le T,\ 1\le j\le s\}.
$$

For each fixed $N$, this equals $W_N$ at some finite $T$, since the
spaces increase to $W_N$ in a finite-dimensional space. Hence a finite
test of strictly negative cost exists whenever (9) holds.

### 4.3. Why the sizes of the tests can be bounded computably

At fixed integer bounds $s,d,t,D,H$, fix the formal pivot indices and
the supports of the original rows. There are finitely many choices.
Take $C_1=100(1+d C_0 H)$, increasing $H$ to at least 2. The real
weights $(b,c,h)$ vary in a fixed compact box. For each pair $N,T$ the
test above can be computed by finite linear algebra. In detail, list
every choice of independent column sets $I_v$. For each place order
the finitely many coordinates of $V_N$ by monomial weight, allowing all
orders consistent with ties. Intersect $W_{N,T}$ with each successive
initial coordinate span and take bases by Gaussian elimination. Starting
with the specified independent vectors of $U_v$, extend greedily by
these bases in order, retaining a vector precisely when the span grows.
This realizes the required adapted completion. Ties permit any order
within one weight level. Keep the resulting candidate bases for **all**
orders, including those not adapted to the current weights. Every basis
with negative assigned cost works. Thus each fixed $N,T$ uses only
finitely many tests of vanishing of polynomials in the coefficients and
continuous, piecewise linear weight calculations. The basis vectors and
their representations in the given generators are rational functions of
the coefficients on each pivot choice.

Search for an integer $J_0$ such that, for every set of coefficients in
an algebraically closed field of characteristic zero and every allowed
weight vector satisfying (6), at least one of the following holds.

1. Every basis containing $x$ has score at most $\Phi_*-4\eta$.
2. For some $N,T\le J_0$ a triple of bases has cost at most $-1/J_0$.

The test for each $J_0$ is decidable. Enumerate the finitely many zero
patterns of the coefficient tests and check their feasibility by
polynomial ideal membership over $\mathbb Q$, adjoining inverses for
nonvanishing requirements. This uses the weak Nullstellensatz. Once a
pattern is fixed, the remaining conditions reduce to Boolean combinations
of rational linear inequalities over the reals. One may split every
finite maximum into cases. Require the original ranks, supports and the
specified pivot minor to be valid throughout.

Here is a detail about the boundary of case 1. If a sequence of
counterexamples to these tests has the best score containing $x$
approaching exactly $\Phi_*-4\eta$, (8) and (9) still hold **at
equality**. Both strict comparisons in their proof used a margin
$8\eta$ versus $4\eta$. In particular (9) follows whenever some basis
containing $x$ has score at least $\Phi_*-4\eta$.

If the search did not stop, choose counterexamples for $J_0$ tending
to infinity. Pass to a subsequence on which the real weights converge
and each rational polynomial zero test in the finitely many coefficient
variables stabilizes. There are only countably many such tests. The
eventually zero polynomials form a prime ideal, by stabilization and
the field property. Its quotient fraction field gives coefficients in
characteristic zero realizing every stabilized test. Ranks, supports
and the chosen pivots are preserved. The limit weights satisfy (6)
and the weak inequality in the preceding paragraph. Thus (9) holds
and (10) gives some finite test of strictly negative cost at the
limit. Its rank tests and the supports of the finitely many selected
vectors are eventually the same in the counterexamples. The costs
therefore converge to that same negative number. This contradicts
failure of the test for all large $J_0$. The finite search terminates.
It requires no uniform error term in the module calculation (10).

### 4.4. Evaluating a finite test

Return to rational coefficients and to actual points. Fix one of the
tests obtained in case 2 and a basis $f_1,\ldots,f_m$ of $W_{N,T}$
from it. Use the vector $X=(e f_j(u))_{j=1}^m$ in (4), with $e$ from
(7). Express each of the three selected bases in this fixed basis.
Their change-of-basis rows are the forms. All these rational coefficients
have controlled heights, since the pivot computations are now of
computably bounded size. The vector $X$ has numerical height $O(p)$.
Outside $S$ the needed bound in (4) follows by writing each $f_j$ as
a finite combination of the generators $u^a B_i$. Its evaluation is
the same combination of $u^a z_i$, integral outside $S$ up to a
common fixed denominator of controlled height.

For each initial vector $u^a B_j$ the assigned cost is an upper bound
on the local base-two logarithm divided by $p$, directly by (7) and
integrality. For a completion vector $f$, the local logarithm of
$e f(u)$ is at most

$$
                         (\nu_v(f)+C_1)p+O(p_0).
$$

Indeed $D_0$ has exponents of absolute value at most $C_0$. In
$D_0(u)$ the two prime exponents of each monomial have absolute
logarithmic weights at most $d C_0 H p$ each. Clearing their common
powers of 2 and 3 and the controlled coefficient denominators bounds
the logarithmic height of $D_0(u)$ by
$4d C_0 H p+O(p_0)$. As it is nonzero, the same bound applies to the
inverse at every place. Use also $h_i\le2$ and the direct triangle
bound for $f$. The chosen $C_1$ suffices. All the $O(p_0)$ bounds here
are computable from the finite test sizes and the coefficient height
bound.

We now have (4) with $\epsilon=1/J_0$. A nonzero rational combination
of the coordinate vectors $f_j$ is a nonzero formal Laurent vector,
since these vectors are an $F=\mathbb Q$ basis. Using their finite
representations in the generators, its evaluation as a relation on
$z$ has a row $a$ with $B a^{\mathsf T}\ne0$. Thus the second progress
step of §3 increases $t$ strictly.

## 5. Termination of the counting recursion

Here are explicit instructions for obtaining a computable upper bound
on a list with $p_{j+1}\ge2p_j$. At each node the input consists of
bounds on the data in §4 and on the controlled heights in units of
$p_0$. The node contains only scales $p\ge p_0$.

* Use the finite search of §4.3 when $t<s$ and $d\ge1$. Enumerate
  the finite lists of monomial tests and vector tests, including the
  possible pivot choices. For $t=s$ only the vanishing pivot test is
  needed. For $d=0$, (6) fails identically.
* Increase one computable cutoff multiplier to cover (6), all uses of
  (5), and the large-scale requirements in §2 for every test. Charge
  at most $1+\lceil\log_2 A'\rceil$ points below this multiplier
  $A'$ times $p_0$. To compute such multipliers it suffices to carry
  upper bounds on logarithmic heights through the indicated rational
  operations. Products and quotients use the sum of the two bounds.
  Addition uses that sum plus one. Matrix inversion can use the finite
  determinant formulas. For sums of a fixed number of monomials one
  adds the logarithm of the number of terms to the largest upper bound
  at infinity. For a common denominator one may sum the heights of all
  denominators. These procedures give integer upper bounds after
  rounding up, with $p_0\ge1$. Any error $A p_0$ against a fixed
  positive margin $\mu p$ can be absorbed using $p\ge 2A p_0/\mu$.
* Partition the remaining points by any applicable test and the
  bounded number of classes supplied in §§2–3. Overlapping classes
  can be assigned in arbitrary order. The number of children can
  be bounded by summing over tests. For each monomial test multiply
  the subspace count by the number of subsets of coordinates and
  the upper bound on the unit solutions for that dimension. Charge
  one point per resulting class, then reduce $d$. After substitution
  some rows can become dependent. Keep a maximal independent set
  containing (2), which is still a nonzero row. At an evaluated point
  (2) is preserved individually with every term as before. For
  each vector test use at most $m$ intervals per subspace and charge
  at most $m-1$ additional marked points per subspace. In each interval
  increase $t$ without changing $d$.
* Obtain the new degree, unit and height bounds using the finite
  operations in §3 and §4.4. For the unit step, enumerate the
  unimodular completions produced by the chosen algorithm for all
  possible primitive exponent differences. The new unit height
  bounds are obtained by summing absolute exponents times the old
  bounds. For the vector step the marked vectors have height bounded
  by a computable multiple of the new reference scale. Take minors
  to bound an annihilator. All other old controlled heights remain
  bounded in units of the new reference scale since it did not
  decrease.

This is a finite-branching recursion on the lexicographic pair
$(d,s-t)$. Its second entry never exceeds the original $s$. A bound
at a node is the sum of its charges and the bounds of all possible
children, using the class multiplicities just described. One may
overcount by taking worst-case integer parameters at every stage.
All dimension and form counts are fixed **before** invoking any
quantitative theorem at that node. In particular we never use the
height of a returned subspace or of a unit-equation solution. This
gives a computable list bound $M(C)$ by summing over the initial
choices of $s$ and the assignment of copies in §1.

For each occupied dyadic interval of $p$ choose one failure. The
even-numbered intervals give a list with successive factors at least
two, and so do the odd-numbered intervals. Thus at most $2M(C)$
dyadic intervals of $p$ are occupied above the initial cutoff. Since
$3p/K\le n\le3p/K+2$, one such interval accounts for at most three
dyadic intervals of $n$ in the retained range. The choice

$$
                           B(C)=6M(C)+1000 K
$$

more than covers the discarded initial range $n<24$ or
$p<(16K)^2$. This proves the claimed uniform count for `Clock`.

## 6. Prefix and infinite-word consequences

The proof of [the finite alternative](PREFIX.md) works separately at
each scale. For $n\ge12$ the dictionary theorem has $m=\lfloor
n/3\rfloor\ge3$. With the stated small start and a simple prefix,
at most $Cn$ factors in the prefix force a high window and a copying
plan of total dictionary cost less than $p/4$. The elementary carry
bound then contradicts `Clock C n` at that very $n$. Thus all such
failures of the prefix complexity target, even with different simple
orbits for different $n$, lie in the same bounded collection of
dyadic intervals. The contribution of the positive integers in
each dyadic interval to the reciprocal sum is at most one.

An unbounded trajectory from any one positive start has no repeated
state. The same estimate applies to it at every scale satisfying the
small-start bound. The **number** of exceptional intervals can be bounded even though
their positions are unknown and the onset of the pointwise inequality
remains ineffective. There is no upper bound here on
the factor complexity of an escaping word that would exclude escape.
