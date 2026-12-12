# Radical of a binary form along two synchronized odd trajectories

**Proposed conditional theorem.** The local theorem uses the
[moving binary forms theorem in the December 11 abc preprint](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L166-L201)
over number fields of bounded degree. This is an unverified external
assumption. We use normalized absolute logarithmic heights and divide
all logarithms and counts by $\ln 2$ when converting from natural units.
Write $R(a)=\prod_{\ell\mid a}\ell$ for the radical of a nonzero integer,
using positive rational primes.

Take *any* two paths of positive odd integers
$$
  2^{a_t}x_{t+1}=3x_t+1,\qquad 2^{b_t}y_{t+1}=3y_t+1
$$
with positive integral exponents. They may coincide. We test only
dates with $s\le x_t,y_t<4s$. Neither path has to stay in this range
between tests. Write $H=\log_2 s$ and $g_t=\gcd(x_t,y_t)$.

**Window theorem.** Given $d\ge1$ and $\delta>0$, there are
$\lambda>0$ and B such that for all large s the following holds.
Fix any nonzero squarefree homogeneous integral form F of degree d
with coefficients of absolute value at most $s^\lambda$. Assume
$F(U,1)$ has **no positive rational root with reduced numerator
and denominator both coprime to six**. On any interval of
$\lfloor H\rfloor$ consecutive dates, all but at most B of the
tested dates have $F(x_t,y_t)\ne0$ and
$$
 \boxed{\displaystyle
 R(g_t)^d\ R\big(F(x_t/g_t,y_t/g_t)\big)>|F(x_t,y_t)|s^{-\delta}.}              \tag{1}
$$
If $F(U,1)$ has no positive **real** root, the right side of (1)
can be replaced by $s^{d-\delta}$ after reducing $\lambda$.
The constants are uniform in both paths and in the choice of F,
which is fixed over the tested interval. For example take
$F=U^d+V^d$ for any d, or $\prod_{j=1}^k(U+jV)$ for fixed k.
Even for coincident trajectories the common factor term matters.

**Cycle consequence.** Use [NONCONCENTRATION, part 4](NONCONCENTRATION.md)
with all its further inputs, including the stated period lower bound
and Theorem A of the Vojta preprint. Take primitive odd cycles of
period p, minimum $s\to\infty$, with $o(p)$ states at least $4s$.
For every fixed d and $\epsilon>0$, some $\lambda>0$ works uniformly
for all the above forms without positive real roots, of height at most $s^\lambda$ and
**all** $0<h<p$ we have
$$
 \#\{i:R(F(x_i,x_{i+h}))\le s^{d-\epsilon}\}=o(p).                  \tag{2}
$$
In particular every fixed power sum $x_i^d+x_{i+h}^d$ has
logarithmic radical $(d+o(1))\log s$ outside a vanishing fraction
of dates, uniformly in the shift. The difference quotient
$(x_i^d-x_{i+h}^d)/(x_i-x_{i+h})$ has the corresponding exponent
$d-1$ for $d>1$. The factor $U-V$ itself is excluded.

Indeed apply (1) with $\delta=\epsilon/2$, discarding the dates
with either state outside the range or $g_i\ge s^{\epsilon/(2d)}$
and using homogeneity. The local loss is $O(1+p/H)$ per lap.
Both (1) and (2) bound exceptions per choice of the form. They do
not bound the union as F varies.

## 1. Freeze the relative clock

Work on a shorter interval of length at most $cH$ with $0<c<1/4$
to be chosen. Partition into a bounded number of such intervals
to recover (1). Start the clock at its first tested date and
denote the states there by $x,y$. For subsequent offsets write
$$
  2^{A_t}x_t=3^t x+C_t,\qquad 2^{B_t}y_t=3^t y+E_t,
  \qquad A_t=\sum_{j<t}a_j,\quad B_t=\sum_{j<t}b_j .
$$
Here $C_t/3^t=\sum_{j<t}2^{A_j}/3^{j+1}$, and likewise for E.
Thus $0\le C_t/2^{A_t}\le (3/2)^t-1=o(s)$ even across large
halvings. At tested offsets
$$
      A_t=t\log_2 3+O(1),\qquad B_t=t\log_2 3+O(1).
$$
It follows that $D=A_t-B_t$ takes boundedly many values, and
$A_t,B_t,\log(1+C_t),\log(1+E_t)=O(cH+1)$ at these offsets.
It suffices to work with one fixed D.

Over $\mathbb Q$ factor the primitive part of F into distinct
primitive irreducible forms $f_j$, of degrees $e_j$ summing to d.
Their coefficients have logarithmic size $O_d(\lambda H+1)$
by the elementary factor-height bound (dehomogenize after
removing any factor V and use multiplicativity of Mahler measure).
For each factor choose a field K of degree $e=e_j$ and a linear form
$L(U,V)=uU+vV$ as follows.

* For V use $K=\mathbb Q$ and $L=V$.
* Otherwise put $a=f_j(1,0)\ne0$, choose a root $\alpha$ of
  $f_j(U,1)$, and use $K=\mathbb Q(\alpha)$ and
  $L=aU-\beta V$, where $\beta=a\alpha$ is integral. Its monic
  minimal polynomial is $a^{e-1}f_j(U/a,1)$ and
  $N_{K/\mathbb Q} L=a^{e-1}f_j$.

The conjugates of u and v have absolute value at most
$2^{O_d(\lambda H+1)}$ by a root bound. The log field
discriminant is $O_d(\lambda H+1)$ by the polynomial discriminant
and the index formula. We can discard the offset zero. Later
pairs are coprime to six in each coordinate so the forms never
vanish there.

## 2. Count distinct translates over K

Let $P=2^{\max(-D,0)}$ and $Q=2^{\max(D,0)}$. In K put
$$
 Z=Pux+Qvy,\quad W_t=PuC_t+QvE_t,\qquad
  3^t Z+W_t=P\,2^{A_t} L(x_t,y_t).                                  \tag{3}
$$
For any two tested offsets $i<j$ with this D the quantities
$W_i/3^i,W_j/3^j$ are distinct. In fact their difference, up to
a nonzero scalar, is
$$
                       u C_{i,j}+v E_{i,j},
$$
where $C_{i,j},E_{i,j}$ are the positive integer intercepts of
the words from i through $j-1$ restarted at zero. This follows by
subtracting the two normalized sums and using $P2^{A_i}=Q2^{B_i}$.
Each intercept is odd by its first term and is a unit at 3 by
its last term. Equality would give exactly a forbidden root.

Fix $m\ge2$ and take **any m** such offsets T. The integral binary form
$$
            G(U,V)=V\prod_{t\in T}(3^t U+W_t V)
$$
is squarefree. Write $H_0=1+(c+\lambda)H$. The logarithmic
height of G is $O_{d,m}(H_0)$. For every t in T we have
$$
    \log |f_j(x_t,y_t)|\le e\,h(Z)+O_d(H_0),\qquad
                   h(Z)\le H+O_d(H_0).                            \tag{4}
$$
Indeed (3) gives $h(L(x_t,y_t))\le h(Z)+O_d(H_0)$ and
the log absolute norm of a nonzero algebraic integer is at
most its degree bound e times the height. Use the norm formula
above for a factor other than V, with $|a|\ge1$. For V the norm is just $y_t$. The upper bound follows directly from Z
and the archimedean bounds for u and v. In particular (4)
allows an exceptionally small conjugate of L.

Let $J_{j,t}$ denote the sum of $\log N\mathfrak p$ over the
prime ideals of K dividing $L(x_t,y_t)$, without multiplicity or
degree normalization. Apply the cited theorem at $(Z:1)$ with
degree $m+1$, field degree bound d, and tolerance $1/2$.
The point is off the divisor by (3). After multiplication by e
the truncated count is at most $e+\sum_{t\in T}J_{j,t}$.
In fact the integral coordinates are primitive, and dividing
out local content of the coefficients of G can only remove
primes from the support of $G(Z,1)$. The additional prime
ideals over two cost at most e. Thus
$$
 \begin{split}
   \sum_{t\in T}J_{j,t}
      &\ge (m-3/2)e\,h(Z)-O_{d,m}(H_0)\\
      &\ge \sum_{t\in T}\log |f_j(x_t,y_t)|
                   -\tfrac32 e H-O_{d,m}(H_0).
 \end{split}                                                        \tag{5}
$$

## 3. Go back to rational primes

At each selected t write $X=x_t/g_t,\ Y=y_t/g_t$.
We claim
$$
   \sum_j J_{j,t}\le d\log R(g_t)+\log R(F(X,Y))
                                  +O_d(1+\lambda H).              \tag{6}
$$
Any one rational prime $\ell$ contributes at most $d\log\ell$,
since the sum of residue degrees in K is at most e. Charge
this for primes dividing $g_t$. Also charge this for the fixed
bad primes of F dividing any leading a, discriminant of the
monic polynomial of $\beta$, or pairwise homogeneous resultant
of distinct primitive factors. These nonzero integers have
logarithmic size $O_d(1+\lambda H)$ by their determinant
formulas.

At a remaining prime the primitive pair $(X:Y)$ reduces to
a projective point. At most one factor can vanish there by
the resultants. For a factor other than V the coordinate Y
must be a unit and a contributing prime ideal must satisfy
$\beta\equiv aX/Y$. The residue is in the prime field, so
there is at most one such ideal, of residue degree one.
Here we used that $\mathbb Z[\beta]$ is the full order
locally, by our discriminant exclusions. For V the assertion
is immediate. A contribution therefore costs just $\log\ell$,
and only when $\ell\mid F(X,Y)$. This proves (6).

Summing (5) over j, including the possible content of F at a
total cost $O_{d,m}(H_0)$, and applying (6), we find
$$
 \sum_{t\in T}\log
  \frac{|F(x_t,y_t)|}{R(g_t)^d R(F(x_t/g_t,y_t/g_t))}
           \le \tfrac32 d H+O_{d,m}(1+(c+\lambda)H).               \tag{7}
$$
Choose $m\delta>2d$, then c and $\lambda$ sufficiently small.
No m failures can occur with the same D. This proves (1).

If the form has no positive real root then
$|F(x_t,y_t)|\ge s^d\,2^{-O_d(1+\lambda H)}$. Indeed on
$[1/4,4]$ the distance to a nonpositive root is at least $1/4$,
and nonreal conjugate roots are separated from one another by
$2^{-O_d(1+\lambda H)}$ using the nonzero discriminant and
the elementary root bound. Apply (1) with $\delta/2$ and reduce
$\lambda$ to absorb this loss. This proves the stronger assertion.

## 4. What the field extension buys

For $F=U^2+V^2$ use $Z=Px+iQy$, adjusting the sign of i if needed.
The translates in (3) are Gaussian integers. At a split prime
the two possible residues of i could each contribute a full
$\log\ell$. Both can occur at one date only if the prime
divides **both** coordinates, apart from the fixed bad primes.
For a primitive pair the truncated Gaussian count therefore
yields a rational radical of size at least $s^{2-\delta}$ outside the stated exceptions, even though one
affine parameter suffices. The same calculation for an arbitrary
irreducible factor uses a field of degree e. Counting the rational
prime once per conjugate without the argument in (6) would lose
the degree gain.

For the related one-path argument over the rationals see
[PR 235, MARKS](https://github.com/GettysburgResearch/collatz/blob/cad2f6e5bc92f0611c4d84a3629be2c9c457f41d/research/orbit-arithmetic-20261212/marks/MARKS.md).
This proof uses a different common parameter for each factor
and each relative clock. It gives no saving on the number of
trajectories and supplies no contradiction to the existence
of a cycle.
