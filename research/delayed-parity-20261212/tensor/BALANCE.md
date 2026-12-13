# A single delayed parity count by balancing two collisions

**PROPOSED written theorem.** Work with the shortcut
$T(x)=(3^b x+b)/2$, where $b=x\bmod 2$. Write $q_j$
for the number of odd departures in the first j steps.
All logs are binary. Put
$$
 \gamma=\log 3,\qquad \alpha=1/\gamma,\qquad
 \epsilon=10^{-7},\qquad g=.07570 .
$$
For an integer L take $N=\lfloor41L/25\rfloor$.
On every interval I of $2^L$ consecutive positive integers,
$$
  \boxed{\displaystyle
    \#\{x\in I:\gamma q_N(x)\ge N-\epsilon L\}
                        \ll 2^{(1-g)L}.}                          \tag{1}
$$
The bound is uniform in the translation and ineffective.
**There is no test at any earlier date.** With the transfer
and additional inputs of [FLOOR](../slopes/FLOOR.md), g
also applies there to the ordinary minimum, simple trajectories
and maximal precursor bounds. Indeed the barrier through
$2L$ in FLOOR §1 includes this date. Individual exceptional
trajectories remain open.

For prior work on the single final count see
[Lyapunov Weaver, rStation Collatz 28 v3, §8.3,
(R17)](https://rstation.ai/problems/collatz/papers/28/v3),
which gives a power improvement for a sufficiently small
positive proportional delay. See also
[Lyapunov Weaver and Fourier Wren, rStation Collatz 110 v1](https://rstation.ai/problems/collatz/papers/110/v1)
on certified block moments. Our proof uses the classical
rational S-adic Subspace Theorem in
[SEPARATED](../slopes/SEPARATED.md), the ternary fourth
moment in [MOMENTS](MOMENTS.md), and the new binary
difference bounds in [SORTED](SORTED.md).
It extends [TEN](TEN.md) by using two collision counts
and fractional choices of local moments. A rounding
argument preserves the arithmetic constraints on **every
prefix**, even when some of the initial grades are small.

## 1. Contributions and a separation bound

Write $m=N-L$. Fix a small $\delta>0$ and partition the
N dates into a bounded number of pieces of length at most
$\delta L$, for L sufficiently large. Further subdivide
each piece at a minimum of
$$
                         \Delta(j)=\gamma q_j-j
$$
on its full interval including both endpoints. Drop empty
subpieces. From now on call these subpieces the pieces.
Freeze the positions, grades, and designation of each
piece as before or after its chosen minimum. The number
of possible classes is polynomial in L for fixed $\delta$.

For piece i of length $l_i$ and grade $h_i$ beginning at
date $j_i$, let $r_i=q_{j_i+l_i}$ be the cumulative grade
through its end. Use the intercept and rise
$$
 D_i=\sum_{t<l_i} b_t 2^t 3^{h_i-q_{t+1}(\text{piece }i)},
 \qquad R_i=\Delta(j_i+l_i)-\min_{j_i\le j\le j_i+l_i}\Delta(j)
$$
with local parity bits $b_t$. Set $s_i=\gamma h_i-l_i$.
Before the minimum we have $s_i\le0$ and $R_i=0$.
After the minimum we have $s_i\ge0$ and $R_i=s_i$.
These facts use only local word data. For each piece
allow all words with its prescribed data and these rise
properties. Their intercepts are in $[0,l_i 2^{l_i+R_i}]$
and distinct modulo $2^{l_i}$ by [FOURTH §2](FOURTH.md)
and [PROFILE §1](PROFILE.md).

Using least nonnegative representatives, set
$$
   V_i=[-2^{j_i}3^{-r_i}D_i]_{2^N},\qquad
   U_i=\lfloor V_i/2^L\rfloor\bmod2^m .
$$
The exact affine composition law gives $x=\sum_i V_i\bmod 2^N$.
Hence $\sum_i U_i$ has boundedly many possible residues
for $x\in I$. Indeed the carry from all low digits is
bounded and $\lfloor x/2^L\rfloor$ has at most two values.
Fix a residue. The word tuple determines at most one
starting integer in I.

We need a slight extension of [TEN (4)](TEN.md).
For a collection A of pieces take $l(A)=\sum_{i\in A}l_i$
and similarly for R. Assume
$$
              \sum_{i\in A:\ i\le j} l_i\le\gamma r_j+uL
                     \qquad(j\in A),\quad u\ge0 .
$$
For a given pair difference of $\sum_{i\in A}U_i$ modulo
$2^m$, the number of tuples of **integer** intercept
differences $t_i=D_i-D'_i$ is at most
$$
                 2^{R(A)+(l(A)-m)_++uL+o(L)} .                 \tag{2}
$$
Here $v_+=\max(v,0)$. The loss $uL$ is charged just
once, independently of the number of pieces.

To see this, choose an arbitrarily small $\zeta>0$.
Assign bin exponents $e_i\in[0,l_i]$ by deleting the
first $(u+\zeta)L$ units of the list of lengths in A
and keeping at most the next $(m-\zeta L)_+$ units.
An exponent zero means singleton integer bins. Otherwise
use consecutive bins of length at most $2^{e_i}$.
Their product count has log at most
$R(A)+(l(A)-m)_++(u+2\zeta)L+o(L)$.
Every prefix ending at a positive exponent has sum of
exponents at most $\gamma r_j-\zeta L$.

Within one product bin, equality of the prescribed
difference residues gives
$$
          v+\sum_{i\in A}2^{j_i}3^{-r_i}z_i=0\bmod 2^N ,
                  \qquad |v|\ll 2^L
$$
for an integer v and differences $z_i$ of the two
intercept differences in the same bin. This follows by
undoing the floors. As in [TEN §3](TEN.md), the nonzero
displayed terms other than v have distinct 2-orders in
the date ranges of their pieces, all strictly below N.
Thus for $v=0$ all $z_i$ vanish. For $v\ne0$ apply
[SEPARATED (4)](../slopes/SEPARATED.md) first at three
to any nonempty subset of the changed pieces. Its last
index j has $e_j>0$, so the 3-adic magnitude of its sum
is at least $3^{r_j}/\prod |z_i|$ times $2^{-o(L)}$
over the subset, hence exceeds one. No such sum can
cancel v. At two the same input using v for the largest
required lower bound gives magnitude at least
$2^{-L-\sum e_i-o(L)}$, impossible when some piece
changes. This uses $R(v)\le |v|\,|v|_2$ for the outside
prime factor of v as in SEPARATED. Let $\zeta$ tend to
zero to obtain (2).

## 2. Local moment choices

Let $P_i(t)$ count ordered word pairs on piece i with
integer intercept difference t. A local choice consists
of a number $c_i\in[0,1]$ and a price $p_i$ satisfying
$$
 \log\|P_i\|_{1/c_i}
            \le -(1-c_i)(l_i+R_i)+2p_i+O(1).                    \tag{3}
$$
Use the ordinary counting norm, with the maximum norm
at zero. Empty lists can be discarded. A convex combination
of choices on the same list is again a choice, by log
convexity of the norm in its reciprocal exponent.

The additional local requirement for our argument is
$$
                     w_i=(1-c_i)l_i\le 2\gamma h_i .             \tag{4}
$$
When $h_i/l_i\ge\alpha/2$, (4) holds automatically.
We describe the prices first on these **regular** pieces.

Use a binary bias p, power k and rate $\lambda$ from
[SORTED (1)](SORTED.md). With $c_i=1/k$ a valid price is
$$
   -l_i\log(1-p)-h_i\log\frac p{1-p}
            +\frac{l_i}{2k}\log\lambda+\frac{1-1/k}{2}R_i .     \tag{5}
$$
Indeed modulo $2^{l_i}$ the intercept is the starting
residue multiplied by the fixed unit $-3^{h_i}$.
Multiplying the modular pair counts by the square of
the common word probability bounds them by $Q_{l_i}$
up to permutation. Reduction can only increase the
power sum of the nonnegative counts. This proves (3)
by SORTED as in [SIXTH §2](SIXTH.md).

On pieces after a minimum, the ternary estimate of
[FOURTH §2](FOURTH.md) with $p=.627,\ \lambda=1.00209$
gives $c_i=1/2$ and price
$$
    -l_i\log(1-p) -h_i\left(\log\frac p{1-p}
                                      -\tfrac14\log\lambda\right).
                                                                    \tag{6}
$$
Here $l_i+R_i=\gamma h_i$, so the factor $3^{-h_i}$
in the additive energy supplies the whole required length.

For a piece with $h_i/l_i=x<\alpha/2$ use
$$
                c_i=1-2\gamma x,\qquad
      p_i=\tfrac12[(1+c_i)H_2(x)+(1-c_i)]l_i                   \tag{7}
$$
with binary entropy $H_2$. This gives equality in (4).
Here $R_i=0$, the list size W satisfies $W\le2^{l_iH_2(x)}$,
and $\|P_i\|_1=W^2,\ \|P_i\|_\infty\le W$ by distinctness.
Interpolation gives (3).

## 3. Two groups with balanced projections

Suppose (3)–(4) hold, writing $w(J),p(J)$ for sums over
a group J. Assign the pieces in chronological order
to two groups, each time choosing the group of smaller
current total w. By induction the two prefix totals differ
by at most $\delta L$. Thus in either group J the w of
every prefix through j is at most
$$
                         \gamma r_j+\delta L/2                  \tag{8}
$$
by (4). This argument permits completely interlaced groups.

We also need a probability distribution on subsets G of J
with $\Pr(i\in G)=c_i$, such that **every** complement
$A=J\setminus G$ of positive weight has
$$
 \left|\sum_{i\in A:\ i\le j} l_i-
                \sum_{i\in J:\ i\le j} w_i\right|\le\delta L
                         \quad\text{for all }j.                 \tag{9}
$$
Start with the probability interval $[0,1]$ and zero
discrepancy. At the next piece i choose for inclusion in
A the fraction $1-c_i$ of points with smallest current
discrepancy, breaking ties by interval order. Add $l_i$
there and subtract $w_i$ everywhere to update the signed
difference in (9). The mean stays zero. The range of
values has width at most the larger of its old width and
$l_i$ since only the lowest part was increased. Thus
(9) holds and the finite set of outcomes has the required
probabilities.

For the group's counting measure $\rho_J$ on residues of
$\sum_{i\in J} U_i$ let $E_J=\sum_y\rho_J(y)^2$.
Let S be the set of tuples of integer intercept differences
arising in these collisions. Fixing the coordinates on G
fixes the difference of the $U_i$ sums there up to boundedly
many possibilities by the floor formula. Consequently the
number of companions on A is at most
$$
          2^{R(A)+(w(J)-m)_++(5/2)\delta L+o(L)} .              \tag{10}
$$
Indeed (8)–(9) permit (2) with $u=3\delta/2$, and
$l(A)\le w(J)+\delta L$.

Write $\theta_G$ for the probability weights of the
subsets G. Start with $E_J\le\sum_{t\in S}\prod_{i\in J}P_i(t_i)$.
Take out the maxima at $c_i=0$. For the rest apply Hölder
with weights $\theta_G$ to the products
$\prod_{i\in G}P_i(t_i)^{1/c_i}$. Their weighted geometric
mean is the required product since
$\sum_{G\ni i}\theta_G=c_i$. For each G sum its product
over S by (10) times the product of the local power sums.
This gives
$$
 \begin{aligned}
 \log E_J &\le
    \sum_{i\in J}\big[\log\|P_i\|_{1/c_i}+(1-c_i)R_i\big]
             +(w(J)-m)_++\tfrac52\delta L+o(L)\\
 &\le 2p(J)-m+(m-w(J))_++\tfrac52\delta L+o(L).                 \tag{11}
 \end{aligned}
$$
In particular the rise costs cancel at the level of
the chosen norms. In a binary price (5) there is still
a local rise term to handle.

Let $d=9/41$. Cauchy–Schwarz on the two group sums
bounds the number of solutions to the prescribed residue
condition by the product of the two $E_J^{1/2}$.
The total w equals $N-\sum_i c_i l_i$ and the group
totals differ by at most $\delta L$. Also $N-2m=2L-N
\ge dN$. Hence the log count is at most
$$
            -m+\sum_i p_i+
               \tfrac12\left(\sum_i(c_i-d)l_i\right)_+
                         +3\delta L+o(L).                       \tag{12}
$$


## 4. Fitting the prices

We show that on the event of (1) the price and positive
part in (12) can together be bounded by
$$
                   bN+\epsilon L,\qquad b=.95382.                \tag{13}
$$

First remove the pieces with $x<\alpha/2$ from (7).
For each such piece
$$
             p_i+\tfrac12(c_i-d)_+l_i\le b l_i .
$$
If $c_i\le d$, use $H_2(x)\le\log(3/2)+x<.903$
by the tangent at $1/3$. Otherwise the left side per
unit length is $(1-\gamma x)H_2(x)+(1-d)/2$.
The tangent at $1/5$ gives
$H_2(x)\le\log(5/4)+2x<.322+2x$, and
$(1-1.58x)(.322+2x)\le1/2$ by maximizing the quadratic.
This proves the assertion. On the remaining regular pieces
we still have $\sum s_i\ge-\epsilon L$ because all removed
pieces have negative $s_i$.

For the regular pieces use this table of upward bounds
on the price in the form $B l_i-S s_i$. Rows 1–4 use
(5) on pieces before the minimum. Row 5 uses (5) after
the minimum, and row 6 uses (6) there.

| Row | p | $1/c_i$ | B | S | z |
|---|---|---|---|---|---|
| 1 | .55 | 32 | .96935 | .18266 | .1616 |
| 2 | .57 | 24 | .96112 | .25656 | .3756 |
| 3 | .58 | 20 | .95792 | .29381 | .4834 |
| 4 | .60 | 12 | .95302 | .36908 | .7013 |
| 5 | .645 | 6 | .95098 | .12686 | |
| 6 | .627 | 2 | .95048 | .47227 | |

The comparisons follow by substituting
$h_i=\alpha(l_i+s_i)$ in (5)–(6), using the rates of
SORTED in (5). For example row 5 subtracts $5/12$
from the slope $\alpha\log(p/(1-p))$ since $R_i=s_i$.
S is rounded up for the first four rows and down for
the last two.

A profile j, $1\le j\le4$, uses row j on every regular
piece before a minimum and a mixture of rows 5 and 6
on every piece after one, with weight $z_j$ on row 6.
In each profile
$$
                   (1-z_j)S_5+z_j S_6\ge S_j.
$$
Thus the slope term in the price sum is at most
$-S_j\sum_{\rm regular} s_i\le\epsilon L$.
This remains true for every convex combination of profiles.

Let t be the fraction of the regular length after minima.
For profile j define the pair of average c and average B
by
$$
  (x_j(t),y_j(t))=
   (1-t)(c_j,B_j)+t\big[(1-z_j)(1/6,B_5)+z_j(1/2,B_6)\big],
$$
where $c_j$ denotes the reciprocal of the power in row j.
If there is no regular length there is nothing to prove.
For $0\le t\le .99$ some convex combination has average
c at most d and average B at most b. Here are the
finite comparisons verifying this.

* The $x_j$ are increasing in j, and $x_1(.99)\le d$.
  If $x_4(t)\le d$ take profile 4, since $y_4(t)< b$.
* Otherwise choose adjacent profiles with
  $x_j(t)\le d\le x_{j+1}(t)$ and interpolate to average d.
  For each j the quadratic
  $$
       (x_{j+1}-x_j)b-(x_{j+1}-d)y_j-(d-x_j)y_{j+1}
  $$
  is positive on the interval between the two crossings
  of d. This is checked at the endpoints and any interior
  minimum by [check_sorted.py](check_sorted.py).

If $t>.99$, use row 5 alone after the minima and use
$c_i=1,\ p_i=l_i$ on the other regular pieces. This
last choice follows from $\|P_i\|_1\le2^{2l_i}$ and has
slope zero. The average c is at most $.01+.99/6<d$
and the average price before slope terms is at most
$.01+.99 B_5<b$. This completes (13) by subadditivity
of the positive part.

Combining (12)–(13) and including all polynomially many
frozen classes gives an upper log count
$$
             L-(1-b)N+(\epsilon+3\delta)L+o(L).
$$
Since $(41/25)(1-b)-\epsilon=.0757351$, take for instance
$\delta=10^{-6}$. This proves (1). The use of a very
large fixed number of pieces makes no claim about
practical onset.

## 5. Finite inputs

Run both commands here with Python 3.11+ and a C++17
compiler supporting 128-bit integers.

~~~sh
python3 -B check_fourier.py
python3 -B check_sorted.py
~~~

The first [control](check_fourier.py) includes the ternary
fourth moment. The second [control](check_sorted.py)
checks [SORTED](SORTED.md), the prices and all scalar
comparisons in §4 by integer or rational arithmetic.
Binary logarithms use the rational bounds in MOMENTS.
The computations do not verify the asymptotic argument
or the Subspace Theorem input.
