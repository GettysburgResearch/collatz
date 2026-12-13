# Three consecutive dilations are algebraically independent

**Proposed written theorem.** For a binary sequence satisfying
$f(Tn)=f(n)$ off a finite set, let
$F=\sum_{n\ge1} f(n)X^n$ and $k=\overline{\mathbb F}_2$.
If F is transcendental over $k(X)$, then
$$
                        F(X),\quad F(X^3),\quad F(X^9)
$$
are algebraically independent over $k(X)$. By
[the automaticity criterion](AUTOMATIC.md) this applies in
particular to any nonconstant exact label of the positive
Collatz graph. It does not prove that the graph is connected.

The new point here is how to treat **positive** exponents in a
formal deformation. Ternary rotations bound the transcendence
degree of a field of individual coefficients. We control the
inseparable degree of an endomorphism of that field by counting
inverse steps. Once this degree is one, a shift into a fixed
finitely generated field allows a height argument. No common
finite field of definition of the power series in t is assumed.

## 1. A criterion for an arbitrary length

Use [algebraic slopes](ALGEBRAIC_SLOPES.md), including the
[arc construction](FROBENIUS_ARC.md). Suppose the first dependent
initial segment ends at index d, with primitive relation as in
§3 there. Keep the notation for its used indices j, including
zero, and the maximal powers $2^{b_j}$ dividing the corresponding
exponents. We show that the following three conditions cannot
all hold, with $\lambda=p/h$ the slope of that construction:
$$
 \begin{split}
        &1<\lambda<\gamma=\log_2 3,\\
        &b_j+\lambda j\ \ge b_0\quad\text{for all used }j,\\
        &(d-1)(2h-p)\le 1.                                        \tag{1}
 \end{split}
$$
More generally we prove an inequality in (10) below.

This gives the theorem. The extremes in algebraic slopes exclude
$d=1$, and for $d=2$ the only possible reduced slope in $(1,2)$
has $p=3,h=2$. The tie for the minimum of $b_j+\lambda j$ must
use indices zero and two, since the middle value, if present,
is a half-integer. All conditions in (1) follow.

Put $P=2^p$, $\ell=3^h$. Set $W=X^{1/m}$ for the m prime to six
from algebraic slopes §5, and $L=k((W))$. Write
$$
  \Xi_{i,x}(t)=[X^x]R_i(X,t),\qquad x\in m^{-1}\mathbb Z,\quad i\ge N.
$$
Here one first takes the coefficient separately at each t-degree.
Let $\theta$ on $k((t))$ take the P-th **root of each coefficient**
and fix t. We also use its extension to series with a fixed binary
power denominator in the t-exponents. The identities there give
$$
 \Xi_{i+h,x}=(\theta\Xi_{i,x})^P,\qquad
 \Xi_{i,2x}=\Xi_{i,x}^2,\qquad
 \Xi_{i+1,2x+1}=\Xi_{i,3x+2}^2.                                   \tag{2}
$$
By [the growth bound](ARC_GROWTH.md) and
[the negative exponent argument](ARC_POLES.md), all negative
odd support lies in $(-1/3,0)$. Odd means the numerator in units
of $1/m$ is odd. In particular
$$
             Z_i=DF+D R_i
$$
has only finitely many possible negative W-exponents. We may
view it in $k((t))((W))$ with t-integral coefficients.
At each odd address the coefficient is $\Xi_{i,x}$ plus an
element of $k$. At even addresses it is zero. Some odd coefficient
is nonconstant by (2) and the nonvanishing of the arcs.

## 2. The field of coefficients

Set $c_e=\lfloor\lambda e\rfloor$ for all $e\ge0$.
Use just the h phases $0\le e<h$ and define
$$
        z_{e,x}=\Xi_{N+e,x}^{1/2^{c_e}},\qquad
        K_* = k(\theta^j z_{e,x}: j\ge0,\ 0\le e<h,\ x\in m^{-1}\mathbb Z).
$$
All these elements lie in $k((t^{1/2^C}))$ with $C=c_{h-1}$.

We have $\operatorname{trdeg}_k K_*\le d$. Indeed the rotations
of $\sigma^i Z_i$ for all $i\ge N$ together generate a field of
transcendence degree at most d over L. They are images under
$\Phi$ of rotations of $DF_i$ by algebraic slopes §5.
Polynomial identities over A pass to these series in the W-adic
ordering since the series have lower bounds in both exponents.
The residue field at W has transcendence degree at most d over k:
algebraically independent residues of W-units give independent
lifts over L by dividing any relation by its least W-power and
reducing. Every individual coefficient of $\sigma^i Z_i$ is in
this residue field. Project its exponent class modulo a power
of three larger than its distance from the lowest exponent,
using rotations, and divide by the indicated W-monomial before
reducing. The rotations available on W include all such roots
since $(m,3)=1$. Thus by (2) every generator above has some binary
power in the residue field. This proves the assertion.

The next fact, proved in §§3–4, needs only the first two lines
of (1). There is a finite list A of nonzero $z_{e,x}$ at odd
addresses such that
$$
                   K_*=k(\theta^j A:j\ge0).                        \tag{3}
$$
Here and below the letter A for this list is local to this note.
In fact every $z_{e,x}$ at a positive address is a **polynomial**
of degree at most $C_1(1+x)$ over k in
$$
   \theta^j B,\qquad 0\le j\le C_2\log(2+x),                        \tag{4}
$$
where B is A together with a fixed finite list of nonzero
rational functions of a bounded number of forward shifts of A. Constants in these estimates are fixed
before choosing a path or applying any further power of $\theta$.

## 3. A separable coefficient recursion

For $i=N+e$, after a shift of the relation in algebraic slopes,
$F_i^{2^{b_0}}$ is separable algebraic over the field of the
later $F_{i+j}^{2^{b_j}}$ and the algebraic base field. Here
separable refers to the nonvanishing partial derivative in the
separate power, proved in §3 there. Replacing every F by DF
preserves this separability assertion. Indeed each old quantity
is separable over its replacement by
$DF_i=F_i+F_i^2+E_i$ with $E_i$ algebraic, and conversely the
replacement belongs to the field of that old quantity and the
base. Apply $\Phi$ to a polynomial relation with nonzero partial
in the first power after clearing denominators. This is legitimate
for $i\ge N$ and the derivative stays nonzero by reduction at
$t=0$.

Use $V=W^{3^i}$ as the space variable, writing $Z_i(V)$ to mean
the series Z with W replaced by V. The resulting relation is
between
$$
               Z_{i+j}(V^{3^j})^{2^{b_j}}                           \tag{5}
$$
over $k((V))$. If necessary expand coefficients in the finite
basis of $k((W))$ over $k((V))$ and take one component with
nonzero partial. Apply the automorphism of the perfect closure
of the t-coefficient field taking $2^{b_0+c_e}$-th roots,
**fixing V**. Denote the resulting series by $U_j(V)$, including
$j=0$. We have a polynomial equation for them over $k((V))$,
still with nonzero first partial. The nonconstant coefficients
of $U_0$ at exponents $2^{b_0}mx$ are $z_{e,x}$ up to addition
of constants, at odd x. For $j>0$ put $e'=e+j\bmod h$ and
$a=\lfloor(e+j)/h\rfloor$. At exponent $3^j2^{b_j}mx$ the
corresponding coefficient of $U_j$ is, up to a constant,
$$
          (\theta^a z_{e',x})^{2^{b_j+c_{e+j}-b_0-c_e}}.           \tag{6}
$$
This uses $c_{e+j}=c_{e'}+pa$. The exponent on the right is
an integer, since
$c_{e+j}-c_e\ge\lfloor\lambda j\rfloor\ge b_0-b_j$.
Also
$$
                    3^j2^{b_j}>2^{b_0}\qquad (j>0).                \tag{7}
$$

Here is the needed cost form of the implicit recursion. For a
polynomial relation on Laurent series $U_0,U_1,\ldots$ over
$k((V))$ with nonzero first partial, choose a sufficiently
large integer l and write $U_j=U_j^{<l}+V^l H_j$, with the
superscript denoting truncation to exponents below l. If the
partial has order v, divide the substituted equation by
$V^{l+v}$. The coefficient of $H_0$ is a unit of order zero.
Other linear coefficients may have negative order if their
partials have smaller order. To avoid this, for $j>0$ truncate
instead at $l_j=l+c$ with c fixed sufficiently large and put
$l_0=l$. Indeed all the partials evaluated on any such
truncations have a fixed lower bound on their orders, and
the first has order v for large l. Every term nonlinear in
the H has coefficients divisible by V for l large, by the
same lower bound for the finitely many higher partials.
The constant term is integral since the actual $H_j$ are
integral and solve the equation.

Divide by the **leading scalar** of the first linear coefficient,
and move all but $H_0$ to the other side. The new coefficient
of the linear $H_0$ on the right is divisible by V. Every scalar
coefficient in this formula is a polynomial of bounded degree
in the fixed prefixes and one inverse of a nonzero polynomial
in them. The bound is independent of the V-index, since the
original equation was polynomial of fixed degree. In the
recursion for $[V^n]H_0$, each monomial uses at most $O(n+1)$
such scalar factors. Its later-variable factors $[V^u]H_j$,
$j>0$, have u summing to at most n. In detail every expansion
node with any child $H_0$ costs at least one V-degree, the
degrees of all children together never exceed the parent's,
and the branching is bounded by the polynomial degree. There
are at most n nodes of positive cost and at most $O(n+1)$
leaf nodes. This proves the bounds, also when some series have
negative initial order before truncation.

## 4. Closing the recursion at linear degree

Choose the list A to include the entries for all the fixed
prefixes in every phase, omitting zeros. In (6) the prefixes
can use a bounded number of forward shifts. Include the
required inverse scalars in B. These rational expressions use
only a bounded number of forward shifts of A.

Here are details of the degree induction. Give phase e weight
$w_e=2^{\lambda e-c_e}$. We claim degree at most $D w_e n$
for $z_{e,n/m}$ with $n>0$ odd, with a fixed D. Include finitely
many small entries in A as needed. By the preceding recursion
applied at index $2^{b_0}n-l$, the scalar contribution costs
at most $C_3 n$ in ordinary total degree, including the bounded
powers from all prefixes. Each remaining factor
$[V^u]H_j$ uses (6) with index $n'=mx'$ given by
$$
                     3^j2^{b_j}n'=u+l_j.
$$
Factors which are just constants can be ignored. The other
indices satisfy $n'<n$ for large n by (7), with
$n'\le\eta n$ for a fixed $\eta<1$ after increasing the small
cutoff. By induction their costs before accounting for the
fixed shifts $l_j$ are governed by
$$
  \frac{2^{b_j+c_{e+j}-b_0-c_e} w_{e'}}{3^j2^{b_j}}
                =\frac{w_e}{2^{b_0}}\left(\frac{2^\lambda}{3}\right)^j.
                                                                    \tag{8}
$$
Fix $\epsilon>0$ so small that
$(1+\epsilon)2^\lambda/3<1$. For $u$ large use
$u+l_j\le(1+\epsilon)u$. For all smaller u include their
finitely many entries in A and count them in $C_3 n$, increasing
$C_3$ independently of D. Since the sum of the u is at most
$2^{b_0}n$, the induction closes for large enough D. Along a
chain of successive substitutions only $O(\log(2+n))$ shifts
are used, since each new index is at most $\eta n$ and each
step uses bounded shifts. Even addresses follow by powering
their odd parts, with the same linear bound and no new shifts.
Negative odd addresses belong to a finite list, and negative
even addresses are powers of these. This proves (3) and (4).

## 5. Inverse paths and inseparable degree

For each entry $z=z_{e,y}$ of A follow one forward odd step from
y to $y'=(3y+1)/2$. This is a **positive ternary unit**, including
when y is negative, since then $-1/3<y<0$. We may first shift
the phase by h to leave room for the forward step. By
[uniform inverse excess](INVERSE_EXCESS.md), starting at $y'$
there are legal inverse paths with exactly $qh+1$ odd steps
and total length $a+1$ where for all sufficiently large q
$$
              a\le (2h-\epsilon_0)q,\qquad
              x\le C_4\,2^a/\ell^q,                             \tag{9}
$$
with x the final address and $\epsilon_0>0$ absolute for this
choice of h. Concatenate the bounded blocks there, stopping
immediately after the specified odd count. Only the last
block can cost a bounded loss in excess, and a positive
proportion of q blocks is used. Inverse even steps double
and inverse odd steps send u to $(2u-1)/3$. The upper bound on
x follows without a lower bound. A negative endpoint is odd
and supported by (2), hence confined to $(-1/3,0)$. The
inseparable degree estimate only uses membership in the field.
For the height argument in §6 we will choose longer paths with
positive endpoints.

By (2) the endpoint value satisfies
$$
              z_{e,x} =
                       (\theta^{-q} z)^{2^{a-pq}} .
$$
Indeed the $qh+1$ inverse odd steps have increased the phase
by $qh+1$ after one forward odd step, and the net number of
squarings relative to the original value is a. The initial
extra phase shift h, if used, cancels by (2).
Negative exponents on two here signify roots in the perfect
closure.

Consequently $K_*/\theta K_*$ is finite purely inseparable:
it is generated by the finite list A, whose sufficiently high
powers lie in $\theta^q K_*\subset\theta K_*$ by the formula
(for $a<pq$ the element itself lies there). More precisely
write $[K_*:\theta K_*]=2^z$ with z now an integer, and
$[K_*:K_*^2]=2^r$, $1\le r\le d$. The upper bound follows by
the usual product-basis argument over the perfect field k as
in [algebraic slopes §1](ALGEBRAIC_SLOPES.md). For the lower
bound choose a nonconstant element of least possible binary
divisibility of its t-exponents in $K_*$, measured in units
of $1/2^C$. This exists by the common denominator. Its image
under any $\theta^q$ still has this least divisibility and
is not a square in $K_*$.

Let $b(q)$ be least with $K_*^{2^{b(q)}}\subset\theta^q K_*$.
It suffices to put the corresponding powers of A there, since
$\theta$ preserves $\theta^q K_*$. The inverse paths give
$b(q)\le\max(0,(2h-p-\epsilon_0)q)$ for q large.
The nonsquare just found in $\theta^q K_*$ has degree
$2^{b(q)}$ over $K_*^{2^{b(q)}}$: a smaller binary power lying
in that field would make the element a square. Hence
$$
       qz\le(r-1)b(q),\qquad z<(d-1)(2h-p)\quad(d\ge2).           \tag{10}
$$
This uses the tower law and $[K_*:\theta^q K_*]=2^{qz}$.
The third condition of (1) now gives $z=0$.

## 6. Why degree one cannot occur

In fact $z=0$ is impossible under just the first two conditions
of (1). Use (3) and $\theta K_*=K_*$ to choose a finite L such
that $\theta^{-1} A\subset E=k(A,\theta A,\ldots,\theta^L A)$,
increasing L to include all entries of B in E. Thus
$\theta^{-1} E\subset E$. This is the direction needed below.
There is no requirement that $\theta E\subset E$.

Use a function field height H on E, trivial on k, with
$H(a^m)=m H(a)$ for positive integers m, $H(1/a)=H(a)$,
and $H(a)\ge1$ for $a\notin k$. For a polynomial in a finite
list of arguments of degree D over k, the height of its value is
at most D times the sum of the heights of those arguments.
For instance take a normal projective model and sum pole
orders with divisor degrees in a projective embedding. These
rules follow from the valuation inequality, equality of the
degrees of zeros and poles of a rational function, and the
constancy of functions regular everywhere on a projective
integral variety. Set $H(0)=0$.

For $s\ge0$ put $D_s=\max_{u\in A}H(\theta^{-s}u)\ge1$.
By (4), $\theta^{-s}B$ has heights
bounded by a constant times $\max_{0\le v\le s}D_v$ whenever
s exceeds a fixed threshold. This just uses the fixed rational
expressions for B, with their finitely many forward shifts.

Fix q large and take paths as in §5 with positive endpoint and
$a=O(q+1)$, dropping the upper bound on a in (9). For each
$u=z_{e,y}\in A$, shift the endpoint identity by $\theta^{-s}$.
Compute $\theta^{-s}z_{e,x}$ by (4). Since $\log(2+\max(x,0))=O(q+1)$, all terms
used belong to E once $s\ge C_5(q+1)$. We get
$$
 H(\theta^{-s-q}u)
 \le C_6(q+1)\big(2^{pq-a}+(P/\ell)^q\big)
                   \max_{0\le v\le s}D_v .                        \tag{11}
$$
This is valid even when $a<pq$, by putting the binary power
on the opposite side.

The height argument uses a different path from the short one
needed for (10). We need $a-pq$ to increase linearly. To ensure
this, choose $qh+1$ successive
inverse odd steps, each preceded by a bounded number of
doublings so that the odd output is positive, larger than the
input before the doublings and a ternary unit. For a positive
unit y, choose the total number g of steps of that block with
$2^g y\equiv4\bmod9$, possible in any six consecutive values
since two generates the units. Start the range at a fixed
integer $g_0>\gamma+1$ large enough that $(2^{g_0}-3)/m>1$.
Then $(2^g y-1)/3>y$ for $y\ge1/m$. These paths have
$a=O(q+1)$ and $a\ge\gamma h q$. Thus (11) gives
$$
       D_{s+q}\le 2 C_6(q+1)(P/\ell)^q \max_{0\le v\le s}D_v .
$$
Choose q once so that the multiplier is less than one. This
bounds the entire sequence by its maximum on a finite prefix,
by induction. Now let s tend to infinity for any fixed large q
and use this global bound, then let q tend to infinity. The
result contradicts $D_{s+q}\ge1$.

This proves (1) and the three-dilation theorem. More generally,
whenever the first two conditions hold, the coefficient field
must have
$$
                    1\le z < (r-1)(2h-p)
$$
with $r\le d$. If $r=1$ the tower inequality in (10) already
forces $z=0$. The conclusion for arbitrary d remains open.
