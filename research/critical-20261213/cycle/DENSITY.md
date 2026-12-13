# A positive frequency of large valuations under an upper growth bound

**PROPOSED, ineffective.** On ordinary positive odd states write
$2^{a_i}x_{i+1}=3x_i+1$ with $a_i\ge1$. For every sufficiently
large $p$ and every path of $p$ distinct such states,
$$
 \boxed{\qquad
 \max\bigg(\#\{0\le i<p:x_i>p^{2.001}\},\
           \#\{0\le i<p:a_i\ge3\}\bigg)>10^{-11}p .
 \qquad}                                                        \tag{1}
$$
Count the outgoing valuation of the last state. The starting state
can vary. In particular (1) holds on an entire primitive cycle.

On any escape satisfying only $x_i=O(i^\alpha)$ for $\alpha<2.001$,
the odd dates with division by at least eight have positive lower
density. This holds on each late interval $[p,2p)$ too, by starting
there. A few divisions by arbitrarily large powers of two cannot
replace that positive frequency. We impose no lower envelope.

We use the classical rational Subspace Theorem, an exact finite
check below, and the six-piece argument of [TWOS](TWOS.md).
The change is to let the resolution depend on the final height.
This makes a large drop in a piece affordable through the height
**regained** elsewhere. We count only how often $a_i\ge3$.
The estimate permits frequent large valuations or a high orbit.

## 1. A window and its cumulative exponents

Write $\gamma=\log_2 3$, $\eta=10^{-4}$, $\tau=2^{-18}$ and
$$
 l=\lceil(\log_3 H)/4\rceil,\qquad n=6l,\qquad N=64001 n .
$$
We prove there are at most $H^{.4995}$ distinct endpoints of
$N$ consecutive odd steps with all $N+1$ states distinct and
at most $H$, and at most $\tau n$ valuations $\ge3$. First take
$n$ steps with these conditions and require in addition
$$
           \min_{0\le i\le n}x_i\ge 2^{-\eta l}y,\qquad y=x_n.     \tag{2}
$$

Put $k=\lceil\log_3 y\rceil$, $D=(4l-k)\gamma$, and read backwards
with $b_j=a_{n-j}$, $B_t=\sum_{1\le j\le t} b_j$, $h_t=B_t-\gamma t$
including $B_0=h_0=0$. Since $x_i$ are distinct positive integers,
$$
 h_t=\log_2(x_{n-t}/y)+\sum_{i=n-t}^{n-1}\log_2(1+1/(3x_i)),
 \qquad -\eta l\le h_t\le D+O(\log l).                          \tag{3}
$$
In particular $B_n<3n$ for large $l$. Mark the positions with
$b_j\ge3$. Freeze their positions and values, at cost at most
$2^{46\tau n}$ for large $l$. For $r\le\tau n$ marks the number
of choices is at most $\binom nr\binom{3n}r$ by the total bound,
and $\binom mr\le(em/r)^r$ gives the claim after summing.

On piece $i=0,\ldots,5$ from $u=il$ to $v=(i+1)l$, choose
$t$ minimizing $h$ there, including both ends, and put
$$
    R_i=h_v-h_t,\qquad F_i=h_u-h_t,\qquad
    C_i=\sum_{j=u+1}^v3^{j-u-1}2^{B_v-B_j}.
$$
In forward time $R_i$ measures the drop to the low point and
$F_i$ the recovery, up to the correction in (3).
Freeze $k$ and on every piece $t,B_u,B_t,B_v$ at polynomial
cost. In the independent counts for a piece retain only words
compatible with the frozen data, including the minimum condition.
We have $0<C_i\le l3^l2^{R_i}$ and
$$
        y\equiv\sum_i3^{il}2^{-B_{(i+1)l}} C_i\pmod {3^n}.
$$
This is the ordinary affine recurrence read in reverse. The
word determines $y$ since $y\le3^k\le3^{4l}$.

For $k\le3l$ the first $k$ reversed letters determine $y$
modulo $3^k$, hence exactly. After marking this costs at most
$2^{3l}$ possibilities and already gives the required bound.
Assume henceforth $k>3l$, so $D<\gamma l$. Replace $C_5$ by
its least nonnegative residue modulo $3^l$, leaving the displayed
congruence and every piece residue modulo $3^l$ unchanged.

## 2. Projection at the final scale

Reduce each summand to its least nonnegative residue, divide
by $3^k$ and round down. The sum of the rounded integers has
boundedly many possibilities modulo $3^{n-k}$. Separate the
six indices into two groups of three, chosen in §4. Take
$D'=D+\eta l+O(\log l)$ large enough to bound all $R_i$
and $h_n$ using (3). Define for $j<r$
$$
 Q_{jr}=
 \begin{cases}
 R_j&r=j+1,\\
 (R_j+R_r-D')_+&r\ge j+2,
 \end{cases}
$$
where $s_+=\max(s,0)$. In a collision of two rounded sums within
one group, write $d_i$ for the difference of the two $C_i$.
When one difference is fixed, the other two, indexed by $j<r$,
have at most
$$
                       2^{Q_{jr}+4\eta l}                       \tag{4}
$$
possibilities for large $l$.

Otherwise partition the ranges for $d_j,d_r$ into respectively
$\lceil 2^{Q_{jr}+3\eta l/2}\rceil$ and
$\lceil 2^{3\eta l/2}\rceil$ intervals of equal length along each
axis. Subtract representatives for two distinct pairs in a common
box, using $d_i$ now for the new differences. Undoing the floors
gives
$$
 z+T_j+T_r\equiv0\pmod {3^{6l}},\qquad
 T_i=3^{il}2^{-B_{(i+1)l}}d_i,\quad z\in\mathbb Z,\quad |z|\ll 3^k,
$$
$$
 |d_i|\ll l3^l 2^{R_i-\mathbf1_{i=j}Q_{jr}-3\eta l/2}.
$$
Use the smaller actual range for piece 5 in this partition,
so $|d_5|<3^l$. We also have $|d_i|<3^{2l}$ by (3),
$R_i\le D+\eta l+O(\log l)$ and $D<\gamma l$. If $r=j+1$,
the extra shrink by $Q_{jr}=R_j$ gives $|d_j|<3^l$ as well.
Thus among nonzero $T_i$ the 3-orders are distinct with gaps
growing linearly in $l$ if both are present, and all lie below
$6l$. At least one is nonzero, so $z\ne0$. Moreover, in the
ordinary absolute value
$$
 |T_i|\ll l 2^{-\min_{il\le t\le(i+1)l}h_t-3\eta l/2}
        \le l2^{-\eta l/2}
$$
up to an absolute constant, by (3).

Apply the rational Subspace Theorem to the nonzero coordinates
among $z,T_j,T_r$, clearing powers of two. Use coordinate forms
at infinity and two. At three replace the $z$ coordinate by the sum.
The product of the absolute values is at most
$$
  3^{-6l}|z|\prod_{d_i\ne0}|d_i|.
$$
When both differences are nonzero this is
$2^{-2\eta l+O(\log l)}$, or smaller, since $3^k=3^{4l}2^{-D}$
and $Q_{jr}\ge R_j+R_r-D'$. For a single nonzero difference
use $R_i\le D'$ to obtain exponential decay as well.
The integer vectors have height at most $2^{O(l)}$, tending to
infinity since $|T_i|/|z|\to0$ for each remaining $T_i$.
The theorem puts them in finitely many proper rational subspaces.
No fixed nontrivial relation is possible for large $l$. A relation
involving $z$ contradicts these size ratios, and a relation between
the $T_i$ contradicts their separated 3-orders. This proves (4).

## 3. A third moment with two biases

Let $P_i(d)$ count ordered pairs on piece $i$ with difference
$d$ in the frozen class. We prove
$$
 \log_2\sum_d P_i(d)^3
 \le r_i l-6\lambda F_i\,\mathbf1_{i>0}+30M_i+O(1),\qquad
 r_0=3.060,\quad r_i=3.185\ (i>0),                              \tag{5}
$$
where $\lambda=\log_2(23/20)>1/5$ and $M_i$ counts marks in
that piece. For an empty histogram use the corresponding upper
bound without taking its logarithm.

For a stretch of free letters let the probabilities of 1 and 2
be $u/(u+v),v/(u+v)$ respectively. Use $(u,v)=(23,20)$ up to
the minimum of $h$ on pieces $i>0$. Elsewhere use $(1,1)$.
Marks are fixed. The cost in negative binary log probability
of an actual letter is at most
$$
   h_*+\log_2(u/v)(b-\gamma),\qquad
   h_*=\log_2(u+v)-(2-\gamma)\log_2u-(\gamma-1)\log_2v .
$$
This is equality for $b=1,2$, and nonnegative at each mark.
The drift up to the minimum is $-F_i$.

Equality of the three pair differences implies their equality
modulo $3^l$. After removing the common terminal power of two
the six independent words contribute sums of the form
$$
       Y=\sum_{j=1}^l3^{j-1}2^{-b_1-\cdots-b_j}\pmod {3^l}
$$
with local indexing. We bound the probability of the latter
two congruences by
$$
       O(1)\,2^{30M_i}\prod_{\text{all dates of piece }i}R(u,v),
 \qquad R(1,1)=.13020,\qquad R(23,20)=.13035 .                  \tag{6}
$$
Here the product includes marks. For both laws the checker proves
$$
        6h_*+\log_2 R(u,v)<
           \begin{cases}3.060&(1,1),\\3.185&(23,20).\end{cases}
$$
Indeed use $\gamma<1.585$ and raise to power 1000 after
exponentiating. Dividing (6) by the lower bound on each sextuple's
probability proves (5).

### The finite check of (6)

Test agreement of three pair sums up to prescribed offsets, allowing
any 3-adic unit coefficient on each of the six copies. This includes
differences by using negative units. Group the six coefficients
in three pairs. Record the coefficients modulo 27 as powers of two
with exponents modulo 18. Record also the two target differences
of the first and second pair sums from the third, modulo 9.
Common unit multiplication, pair permutations and swaps within
pairs preserve the test after transforming targets. Normalize
the coefficient exponents by these operations to the least
lexicographic tuple. A minimizing shift makes one exponent zero,
so six shifts suffice. Retain all $9^2$ target pairs for each
normalized row.

For one choice of the six letters, subtract each letter from
its coefficient exponent. The resulting coefficients are the
ones for the tails, since $Y=2^{-b_1}(1+3Y')$. Write $a,b$ for
the two differences of pair sums of these new coefficients modulo
27. Normalize the tails by adding shift $s$ to the exponents
and permuting pairs, with $p_i$ the old index of new pair $i$
for $i=0,1,2$. If the new recorded targets are $r_0,r_1$,
put $t_{p_0}=r_0,t_{p_1}=r_1,t_{p_2}=0$. The corresponding old
targets modulo 27 are
$$
             (a,b)+3\cdot 2^{-s}(t_0-t_2,t_1-t_2).
$$
For fixed letters these 81 lifts are distinct. A lift not reached
fails already modulo three. One can start with full 3-adic lifts
of the given data, dividing the residual targets by three at each
surviving step. Thus tracking two extra digits is valid right
through the end.

For each law the checker finds an array $V$ with integer entries
in $[1,10^8]$. For **every** lift of each recorded target it
checks
$$
        \sum_{\text{surviving letters}}\Pr(\text{letters})
                          V(\text{new state})
                \le R(u,v)\,V(\text{old state}).
$$
It forms the sums at the 27-by-27 level and takes the maximum
over lifts. At a mark, use the trivial factor $10^8$ instead
of $R$, costing at most $2^{30}$ extra. Iteration in expectation
proves (6), with constant loss for removing the weights on the
at most two stretches. This argument uses only a finite counting
law on words.

Compile [check_density.cpp](check_density.cpp) with a C++17 compiler
supporting 128-bit integers. The check uses integer arithmetic.
The arrays are found by rescaled iteration, and the final
inequalities are checked directly. Each unscaled sum is bounded
by $10^8\cdot43^6<2^{60}$ using distinct lifts. No convergence
assumption on the iteration is needed. Our replay with
`g++ -O3 -std=c++17 check_density.cpp -o check_density`
and `./check_density` returned 47170 coefficient rows and 15993
lift tables. It passed at iterations 16 and 41 for the respective
laws, with minimum weights 4741453 and 306857.

## 4. Paying for the drops

Take all six unordered pairs of indices in the same group, three
in each group. For one group the collision count is at most
$\sum_{\mathbf d}\prod P_i(d_i)$ over the occurring triples.
Hölder bounds this by the product of the three cube roots of the
moments in (5), times the cube roots of the three projection
costs (4). Cauchy between the two groups bounds the number of
word tuples giving a fixed rounded total by the geometric mean
of these collision bounds.

We can always choose the groups so that
$$
 \frac16\sum_{\text{pairs }j,r}Q_{jr}
 \le \frac15\left(\sum_iR_i-D'\right)_+
 \le \frac15\sum_i F_i.                                         \tag{7}
$$
The last step uses $\sum_i(R_i-F_i)=h_n$. For the first, scale
to $D'=1$ and try the even and odd groups. Let $A\ge B$ be their
two totals of $R_i$. In a group of total $s$ the three charges
sum to at most $\max(0,s-1,2s-3)$, by considering how many are
positive. In particular two positive charges share a coordinate
of size at most one. These bounds give a combined charge at most
$\frac65(A+B-1)_+$ when $A\le2$ or $B\ge1$. A violation thus
requires $B<1$ and $2A-3>\frac65(A+B-1)$, or
$A>2.25+1.5B$.

In that case switch to $\{0,3,4\},\{1,2,5\}$ when the even
total is larger, or $\{0,1,4\},\{2,3,5\}$ when the odd total
is larger. Every adjacent pair starts with an index of the
smaller original group. There is only one pair from the larger
original group, of charge at most one. Every other charge is
at most the mass of an incident smaller-group index, so their
sum is at most $2B$. Now $1+2B<\frac65(A+B-1)$, proving (7).

The recovery $F_0\le\eta l$ because $h_0=0$. The other recoveries
are paid for by the negative term in (5). Combining the bounds
with the frozen data cost gives a binary log count at most
$$
 \left(\frac{3.060+5\cdot3.185}{6}
          +4.2\eta+51\cdot6\tau\right)l+O(\log l)
                 < .4995\cdot 4\gamma l
$$
for all large $l$, with a strict linear margin. Here $4\eta$
comes from (4) and $\eta/5$ from $F_0$.

For $N$ steps, go back at most $n$ dates to a state smaller by a
factor greater than $2^{\eta l}$ whenever possible. Fewer than
64000 moves are possible since $\log_2 H\le4\gamma l$.
The last state reached has a preceding $n$-window meeting (2).
Its at most $N+1$ possible forward images cost only a logarithmic
factor. This proves the stated endpoint bound.

## 5. From windows to (1)

Take $H=p^{2.0015}$, so $H^{.4995}=o(p)$. Put
$r=\lfloor .0005\log_2p\rfloor$. Of the $p-N$ complete windows
discard the first $r$. Any remaining window meeting a state
above $H$ contains, after extending it $r$ dates to the left,
at least $r+1$ states above $p^{2.001}$ since $x_{i+1}\le 2x_i$.
Each such state is charged at most $N+r+1$ times, and
$(N+r+1)/(r+1)<10^9$ for large $p$. Each mark is charged at
most $N$ times, so windows with more than $\tau n$ marks number
at most $64001/\tau<2\cdot10^{10}$ times the total marks.
If both counts in (1) were at most $10^{-11}p$, more than half
the windows would remain. Their endpoints are distinct, contrary
to the endpoint bound. This proves (1).
