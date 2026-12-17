# Four offsets with no exceptional pair at the terminal date

**Proposed written theorem.** Fix a positive odd launch $X$ whose odd
states are distinct. Use
$$
  2^{a_t}x_{t+1}=3x_t+1,\qquad A_t=\sum_{u<t}a_u,\qquad
  C_t=2^{A_t}x_t-3^t X,\qquad Z_t=2^{A_t}x_t/3^t .
$$
Take $0<n_1<n_2<n_3<n_4=N\to\infty$. Suppose each of the three pairs
$(Z_{n_i},Z_N)$, $i=1,2,3$, eventually avoids the zero set of each
fixed nonzero rational polynomial in two variables. The earlier three
coordinates can be algebraically dependent. Under the inputs below,
$$
       \boxed{\quad\liminf_{N\to\infty}
          N^{-1}\log \operatorname{sf}\bigg(\prod_{i=1}^4 C_{n_i}\bigg)>0.\quad}
$$
Here $\operatorname{sf}$ is the product of primes of odd valuation.
In particular [Regular](REGULAR.md) gives the pair hypothesis when
$n_1\to\infty$ and its tail condition holds, including for a limiting
exponential growth rate.

The arithmetic inputs are [rational abc][A], the bounded-degree part
of [VojtaBothDegrees][V] for rational points and [EffectiveSubspace][S]
in degrees at most two. The last two are among the [41 checked
statements][C], and rational abc appears in the [further list][F].
This derivation, especially the geometric translation and treatment
of recurring relations, is separate from those checks. The linear
inequalities in §5 have exact rational certificates. No claim about
the existence of short square relations on an escaping orbit is made.

## 1. Normalizations and matching the odd exponents

All logs are binary. Suppose the conclusion fails and pass to a
subsequence with log squarefree part $o(N)$. Put
$$
 \gamma=\log 3,\quad H_*=\gamma N,\quad d=3691/10000,\qquad
 Y_i=Z_{n_i}/X,\qquad f_i=Y_i-1 .
$$
The $Y_i$ are strictly increasing in the index and converge to a
common $B>1$, by [Regular §2](REGULAR.md) and $n_1\to\infty$.
The latter follows from the pair hypothesis.
In the rest of the proof a weight is a log divided by $H_*$ in the
limit, passing to subsequences as needed. Write
$$
 L_i=\lim n_i/N,\quad H_i=\lim \log x_{n_i}/H_*,
 \quad K_i=\lim A_{n_i}/H_*=L_i-H_i,\quad
 m_{ij}=\lim-\log(Y_j-Y_i)/H_*\qquad(i<j).
$$
The log weight of $C_{n_i}$ is $L_i$. We have
$$
 \begin{gathered}
 0\le L_1\le L_2\le L_3\le L_4=1,\quad 0\le H_i\le d L_i,
 \quad K_1\le K_2\le K_3\le K_4,\\
 0\le m_{ij}\le H_i,\qquad m_{ij}\ge H_j-d(L_j-L_i),\qquad
 m_{ij}=\min_{i\le s<j}m_{s,s+1}.                              \tag{1}
 \end{gathered}
$$
Indeed $1-1/\gamma<d$ and $x_{t+1}+1\le(3/2)(x_t+1)$. The
increment of $Z_t$ is $Z_t/(3x_t)$, so $m_{ij}$ is also the limiting
minimum log weight of states on $[n_i,n_j)$, by positivity and a
factor at most $N$ in summing.

At each prime write the four orders of the offsets as $2b_i+\delta_i$
with $\delta_i\in\{0,1\}$. Pair the indices with $\delta_i=1$ in any
order, leaving at most one unmatched. Write $e_i$ for the weight of
$\prod p^{b_i}$ and $q_{ij}$ for the weight of the product of primes
where $i,j$ were paired. The unmatched primes have weight zero. Thus
$$
 0\le e_i\le H_i,\qquad
 L_i=2e_i+\sum_{j\ne i}q_{ij},\qquad
 0\le q_{ij}\le L_j-K_i-m_{ij}\quad(i<j).                         \tag{2}
$$
We put $q_{ij}=q_{ji}$. To see the first bound, rational abc for
$3^{n_i}X+C_{n_i}=2^{A_{n_i}}x_{n_i}$ gives radical weight at least
$K_i$, since the common gcd is at most $X$. Every $b_i$ is at most
the excess over the first copy of its prime. For the last bound the
gcd divides the odd integer
$3^{n_j}X(Y_j-Y_i)/2^{A_{n_i}}$, by the offset composition formula.

## 2. The pair inequalities and the diagonal

By the two-variable forest estimate from [Regular §5](REGULAR.md),
using the star at $X$ for the finite offset orders,
$$
             e_i+e_4+q_{i4}\le H_i+H_4-m_{i4}\qquad(i<4).       \tag{3}
$$
More precisely the left side is at most the weight of
$C_{n_i}C_N/\operatorname{rad}(C_{n_i}C_N)$, which is bounded above
as stated. The proof of that estimate before inserting the tail
condition applies directly here. At infinity the diagonal gives
$m_{i4}$ and at two and three the costs are $H_i+H_4$.

If $B$ is algebraic and $|B-Y_i|\le 2^{(-c+o(1))H_*}$ for a
constant $c>0$, subtract a further $c$ on the right of (3).
Indeed include the minimal polynomial of $B$ in the first variable
in the boundary. At infinity wedge its logarithmic differential with
that of $Y_4-Y_i$. The first coefficient has weight at least $c$
by simplicity of the root. The extra finite truncated contacts are
paid by the same sections argument as in [Regular §5](REGULAR.md).
Changes of coordinates by the fixed factor $X$ cost $O_X(1)$.

Since $H_i+H_4-m_{i4}\le d$, the sum of the three slacks in (3)
is at most
$$
                \Delta=3d-1-\sum_{i=1}^4 e_i .                  \tag{4}
$$
Here we used the matching equality (2) at the last index.

## 3. Two square roots and removal of dependent rows

Use positive real roots
$$
  T^2=\frac{f_1 f_2 f_3}{f_4},\qquad
  U^2=\frac{f_3 f_4}{f_1 f_2},\qquad
  u=\frac{L_1+L_2+L_3-1}2,\qquad v=\frac{L_3+1-L_1-L_2}2.
$$
Both roots generate the same field $F$ of degree at most two. Its
log discriminant is $o(N)$ since their square class is represented
by a divisor of $3\operatorname{sf}(\prod C_{n_i})$. Their respective
log absolute values at places over three have weights $u,v$ because
the offsets are prime to six. Outside two and three we can clear
denominators of $T$ at cost $e_4$, and of $U$ at cost
$b=e_1+e_2+q_{12}$. These are upper costs. Indeed each even pair
in a denominator costs at most one prime, and unmatched odd orders
cost $o(N)$ over all primes. For $U$, two odd denominator orders
paired with two numerator orders cancel. Fixed powers of $X$ cost
$O_X(1)$ throughout. The same costs work when multiplying a root by
any bounded-degree monomial in $Y=(Y_1,Y_2,Y_3)$.

Define
$$
 \begin{gathered}
 M=m_{14},\quad E=H_1+H_2+H_3-m_{12}-m_{23},\\
 Q=\min(2K_1,K_4),\qquad P=\min(3K_1,K_4),\qquad
 W=\min(m_{34},2M),\\
 S=Y_1+Y_2+Y_3,\quad
 P_1=1-S/2,\quad P_2=P_1+S^2/8-\sum_{i=1}^3Y_i^2/4,\quad
 P_\infty=(Y_1+Y_2)/2-1 .
 \end{gathered}
$$
A gain $g$ for a row means its log absolute value has upper weight
$-g$. At any place over two, with a suitable sign $\sigma$ for each
root, the following rows have at least the indicated gains.
$$
 \begin{array}{c|c}
 T-\sigma,\ U-\sigma& K_1\\
 T-\sigma P_1,\ U-\sigma(1+(Y_1+Y_2-Y_3)/2)&Q\\
 T-\sigma P_2&P
 \end{array}                                                    \tag{5}
$$
Indeed $v_2(Y_i)=A_{n_i}$ are strictly increasing, so
$v_2(T^2-1)=v_2(U^2-1)=A_{n_1}$ exactly. Choose the closer sign.
Squaring the polynomials in (5) agrees through the indicated Taylor
orders after setting $Y_4=0$. The factor of two in passing back to
a square root costs $O(1)$ in the log.
At infinity choose the sign $\tau$ making the root positive. Then
$\tau U-1$ gains $M$ and $\tau T-P_\infty$ gains $W$, using the
difference of the arithmetic and geometric means of $f_1,f_2$
and the ratio $f_3/f_4$.

Here is our rule for using these gains when a coordinate list has
fixed linear relations. Restrict further to either a fixed field
$F$ or pairwise distinct quadratic fields. Use the coefficient
field $k=F$ in the fixed case, $k=\mathbb Q$ in the varying case.
Pass to a diagonal subsequence deciding each fixed polynomial identity
over $k$ in the variables under consideration. In a given list of
formal coordinates let $R$ be the space of fixed linear relations
holding eventually. Choose a basis of coordinates modulo $R$.
At each place separately, express $R$ in the chosen local row basis
and discard a set of pivot rows of $R$. Thus the retained rows give
independent linear forms on the quotient, with a choice from fixed
finite lists.

For the full list add up the upper log weights of all the local rows
at two, three and infinity, with one denominator cost for each
coordinate. At split places take the degree-weighted average. In
passing to the quotient subtract the corresponding total for the
discarded rows, including their share of the denominator costs.
**The resulting upper bound cannot be strictly negative.**

Indeed after clearing denominators outside two and three, the
coordinate vector is integral there. Its absolute logarithmic
projective height is $O(N)$. If it is $o(N)$ along a subsequence,
a strict saving is impossible by the product formula after dividing
the forms by any nonzero coordinate. The product of the coordinate
norms over the test places before this division has log at least the
projective log height, and the ratios have log heights $o(N)$.
All retained forms are nonzero eventually by the choice of quotient.
Otherwise take a subsequence with height $\gg N$. Dividing the
local values by the vector norms saves at least the dimension times
the projective height. Thus a negative total gives the extra fixed
positive exponent in [EffectiveSubspace][S], with its integer
parameter chosen sufficiently large. The height threshold there is
$O(1+\log|\operatorname{disc}F|)=o(N)$ because all form lists are
fixed and the finite places lie over two and three. We obtain a
nonzero dependence of bounded absolute projective height over $F$.
By Northcott some fixed dependence recurs, over $k$ since distinct
quadratic fields have rational intersection after normalizing one
coefficient to one. This contradicts the quotient choice. Dimension
one uses just the product formula. This argument uses absolute
weights, dividing the log of the product in [S] by $[F:\mathbb Q]$.

## 4. Four preliminary inequalities

The two-coordinate lists $(1,T)$ and $(1,U)$ have no recurring
dependence by the exact orders of $T^2-1,U^2-1$. Use (5) at two,
the raw coordinates at three, and at infinity use $\tau U-1$ for
the second list. We get
$$
                     2e_4+u-K_1\ge0,\qquad 2b+v-K_1-M\ge0.      \tag{6}
$$
The two lists $(1,Y_1,Y_2,Y_3,U)$ and $(1,Y_1,Y_2,Y_3,T)$ give
$$
            5b+v+E-Q-M\ge0,\qquad 5e_4+u+E-Q-W\ge0.             \tag{7}
$$
For the full cost at two keep the $Y_i$ with gains $K_i$, and use
the second line of (5) for the root. At three keep all coordinates,
with respective $Y_i$ costs $L_i$. At infinity use the rows
$1,Y_3,D_1=Y_1-Y_2,D_2=Y_2-Y_3$ and the indicated root row. It
remains to prove the discarded total is nonnegative.

A relation on $1,Y_1,Y_2,Y_3$ has zero constant term by the limit at
two and coefficient sum zero by the real limit. A relation involving
only two $Y_i$ would force equality. Thus there is at most one
independent such relation, and it uses all three. Its orders force
$A_{n_2}-A_{n_1}=O(1)$ and $n_3-n_2=O(1)$ by the least order at
two and three respectively. Hence $L_1=L_2=L_3$ and $K_1=K_2$.
When this is the only relation, discard $Y_1$ at two, $Y_3$ at three,
and $D_1$ at infinity. The discarded total is nonnegative by (1).

Consider a relation expressing the positive real root as
$a+\sum b_iY_i$. Use the fixed real embedding giving this root.
Its image at any place over two forces $a=\sigma=\pm1$. This also
applies if different signs were allowed initially. Write $c_i$ for
the three linear coefficients of its expansion in (5). The root
is not constant. Let $r$ be the last nonzero $b_i$ and $s$ the
first disagreement of $b_i$ with $c_i$.

* For $U$, $\sum b_i=(1-\sigma)/B$ whereas the $c_i$ are
  $\sigma(1,1,-1)/2$. No nonempty initial sum of these $c_i$
  can equal the required sum. Hence $s\le r$. Discard $Y_s$ at
  two, $Y_r$ at three and the root row at infinity. The last
  gain is $M\le H_s$.
* For $T$, $\sum b_i=1-(1+\sigma)/B$ and all $c_i=-\sigma/2$.
  If $\sigma=-1$, the only possible agreement up through $r$
  would give $T=P_\infty$, impossible because
  $T<\sqrt{f_1f_2}\le P_\infty$. In this case $s\le2$ and at
  infinity $D_s$ is an available pivot, since the coefficients
  of $P_\infty$ first differ from $b_i$ there. Its gain is at
  most $H_s$. If $\sigma=1$, agreement up through $r$ requires
  $r=1$ and $B=4/3$. This would give $T=1-Y_1/2>1/3$, contrary
  to $T<P_\infty<B-1$. So again $s\le r$. At infinity discard
  the constant row, since the constant term differs from that
  of $P_\infty$.

When there is no other relation, the discarded sum is at least
$L_r-K_s-H_s\ge0$. If the earlier relation also exists, discard
two $Y$ rows at each of two and three. This is possible at two
because $\sum(b_i-c_i)\ne0$ in every case above, while the earlier
coefficients sum to zero. At three it follows because the root
is not constant. At infinity discard $D_1$ and the root row.
The total before denominator costs is at least
$2L_3-K_1-K_3-H_1-H_3=0$. For a conjugate real embedding apply
the same argument to the conjugated relation with its root made
positive. This proves (7).

## 5. A finite rational calculation

Equations (1), (2), (3), (6), (7) imply the following strict
inequalities.
$$
 \begin{aligned}
 14e_4+4u+6E&<P+3Q+4W,\\
 \Delta&<M/2,\qquad L_1<L_3,\qquad L_3<3K_1/2+M,\\
 K_3&<Q,\qquad
 L_3<Q\quad\text{if }K_1=K_2\text{ or }K_2=K_3,\\
 2K_3+dL_3&<2L_1+e_4,\\
 K_2+K_3+d(L_2+L_3)&<L_1+L_3+e_4 .                             \tag{8}
 \end{aligned}
$$
Run [check_quartic.py](check_quartic.py) next to
[quartic_cert.json](quartic_cert.json) with ordinary Python 3.
The checker expands four choices for the minima $Q,W$ and six
orders of the three consecutive gaps for (1). For $P$ test both
arguments on the right. In each branch a certificate subtracts a
nonnegative rational combination of the hypotheses from the
proposed positive difference. The residual has a strictly positive
lower bound using $L_4=1$ and $0\le x\le1$ for every variable.
The 240 checks use exact rational arithmetic. The optional
regeneration flag uses a numerical optimizer only to find witnesses.
The smallest checked margin is greater than $0.000999$.

## 6. Restrictions on a relation of degree two

Use the fourteen formal coordinates consisting of all monomials
through degree two in $Y$ and $T$ times each monomial through
degree one in $Y$. Every fixed relation has the form
$$
                  R=A(Y)+T(c+L(Y)),
$$
with $\deg A\le2$ and $L$ a homogeneous linear polynomial. In
this and the next section $R$ may also denote a single relation
in the space from §3. The polynomials and the constants are over
the coefficient field $k$.

**Every relation vanishes identically on $Y=(t,t,t), T=t-1$.**
Otherwise the nonzero specialized polynomial, of degree at most two,
vanishes at $B$. Its value at $Y_1$ has absolute value at most
$2^{(-M+o(1))H_*}$, using the actual relation and the gaps between
the four $Y_i$. Thus $B$ is algebraic and
$|Y_1-B|\le2^{(-M/2+o(1))H_*}$. By §2 the first pair slack is at
least $M/2$, contradicting (4), (8).

**A nonzero relation must have a nonzero quadratic part in $A$.**
Indeed suppose $A$ is affine. The diagonal identity implies
$$
           A=c+J(Y),\qquad J(1,1,1)=-c,\qquad L(1,1,1)=0
$$
with $J$ linear homogeneous. There is no affine relation on the
$Y_i$ alone, by §4 and $L_1<L_3$.

If $c=0$, both $J$ and $L$ are linear combinations of $D_1,D_2$.
A nonzero relation gives $T=-J/L$. The projective height of the
pair $(D_1:D_2)$ has upper weight $L_3-K_1-M$, using denominator
$3^{n_3}X$, common order at least $A_{n_1}$ at two, and the real
bound on both differences. This bounds the height of $T$ up to
$O(1)$ as well. Yet $T^2-1$ has height of weight at least $K_1$
by its exact order at two. This contradicts (8).

If $c\ne0$, the sign at two must be $-1$. Thus
$J-L+cS/2$ evaluated at $Y$ has gain at least $Q$ at every
place over two by (5). Its coefficient sum is $c/2$, so the real
limit is nonzero. Its three-cost is at most $L_3$ with bounded
costs away from these places, whence $Q\le L_3$ by the product
formula. Now (8) implies $K_1<K_2<K_3<Q$. The earliest nonzero
coefficient in that linear form gives its exact gain, a contradiction.

## 7. The fourteen rows

At three use the original coordinates. At two keep the polynomial
block and replace $T,TY_i$ by
$$
             T-\sigma P_2,\qquad Y_i(T-\sigma P_1).
$$
At infinity use polynomial monomials in $Y_3,D_1,D_2$ and the rows
$$
          (\tau T-P_\infty)\cdot(1,Y_3,D_1,D_2).
$$
The total upper cost for the full lists, including the denominator,
is
$$
                   14 e_4+4u+6E-P-3Q-4W<0.                     \tag{9}
$$
Indeed the degrees in each $Y_i$ sum to five in the polynomial
block and one in the other block. At infinity the polynomial
gain is $5(m_{12}+m_{23})$ and the other block gains at least
$4W+m_{12}+m_{23}$. The inequality follows from (8).

Here is the rank count showing that discarding relation pivots
cannot repair (9). Fix the real embedding with positive root and
a place over two. Let $\mathcal R$ denote the relation space of
dimension $r$. The following arguments concern formal row
coefficients in the displayed local bases.

At two the polynomial part of a relation is
$$
                   A+\sigma cP_2+\sigma L P_1.
$$
Its constant term vanishes by the limit at two. The map to its
linear and quadratic parts together is injective on $\mathcal R$.
Otherwise the relation would have the form
$$
             c(T-\sigma P_2)+L(T-\sigma P_1).
$$
On the formal diagonal, the constant term for $\sigma=1$, or the
linear term for $\sigma=-1$, forces $c=0$. The remaining expression
cannot be a nonzero relation since $T-\sigma P_1$ has a nonzero
real limit and there is no linear relation in $Y$.

Let $r_2$ be the rank of the linear part of that polynomial at two.
At infinity every relation vanishes on the formal diagonal. Write
$V=T-P_\infty$ in this embedding. Let $r_\infty$ be the rank of
the coefficients of the terms linear in $D_1,D_2,V$, allowing
coefficients in the span of $1,Y_3$. Those rows have gains at
most $dL_3$ in our list of bounds. All remaining rows that occur
have gains at most $d(L_2+L_3)$, since there is no $V^2$.

Let $\mathcal B$ be the joint kernel of these two linear parts,
of dimension $b_0\ge r-r_2-r_\infty$. Each of its elements has
the shape
$$
              R=Q_0(D_1,D_2)+(T-P_\infty)L_0(D_1,D_2),
$$
with $Q_0,L_0$ homogeneous of degrees two and one. Two rank facts
are useful.

* Its quadratic part at two vanishes when $Y_1=Y_2=Y_3$. Indeed
  for $\sigma=1$ the zero linear part forces $L_0=0$. For
  $\sigma=-1$ the quadratic part is $Q_0+Y_3 L_0/2$.
  In particular projection onto all quadratic terms except $Y_3^2$
  is injective on $\mathcal B$.
* The projection of the original $A$ onto quadratic terms involving
  $Y_3$ is injective on $\mathcal B$. If those terms are all zero,
  the coefficient of $D_2^2$ in $Q_0$ must be zero, by inspecting
  $Y_3^2$. The remaining coefficient of $Y_3$ in the quadratic part
  is a linear combination of $Y_1-Y_2$ and $Y_1+Y_2$, respectively
  from $D_1D_2$ and the $D_2$ term of $L_0$. Both coefficients must
  vanish. The putative relation is now divisible by $D_1$ and its
  quotient is a relation excluded in §6, since $D_1\ne0$.

Choose discarded pivots at each place as follows.

* At three use $r$ original quadratic rows of $A$, possible by §6.
  Choose at least $b_0$ involving $Y_3$, by the second rank fact.
  Their total cost is at least
  $2rL_1+b_0(L_3-L_1)$.
* At two take $r_2$ linear rows first. On their kernel choose at
  least $b_0$ quadratic rows other than $Y_3^2$, by the first rank
  fact, then complete using quadratic rows. The total gain charged
  is at most
  $2rK_3-r_2K_3-b_0(K_3-K_2)$.
* At infinity use $r_\infty$ first-order pivots and complete in
  second order. The total gain is at most
  $r d(L_2+L_3)-r_\infty dL_2$.

These bounds hold with the place multiplicities in §3. For clarity,
a fixed quadratic coefficient field gives a relation space invariant
under conjugating the coefficients and changing the sign of $T$,
because $T$ changes sign and $Y$ is rational. Hence the ranks and
pivot weights at conjugate places agree, including when two splits
(the roots tend to signs at two). In varying quadratic fields the
fixed relation space over $\mathbb Q$ splits into its polynomial
and $T$ parts, so it is likewise invariant under this sign change.
The estimates therefore use compatible ranks at all places.

Since $K_3\ge d L_2$ and $r_2+r_\infty\ge r-b_0$, the discarded
total including denominators is at least
$$
 \begin{split}
 &(r-b_0)(2L_1+e_4-2K_3-dL_3)\\
 &\quad+b_0\big(L_1+L_3+e_4-K_2-K_3-d(L_2+L_3)\big)\ \ge0
 \end{split}
$$
by (8). Thus even after passing to the quotient (9) is strictly
negative. This contradicts §3 and proves the proposed theorem.

The use of genericity is confined to §2 for the three terminal
pairs. The argument does not show that every such pair is generic
on arbitrary subsequences.

[A]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/AbcConjecture.lean
[V]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean
[S]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean
[C]: https://math.mit.edu/~drew/alpoge-anon-claude/index.html
[F]: https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html
