# Exact identities across translated cuts

**PROPOSED written result.** Use the same shortcut map, hypotheses,
normalization, finite instructions and destination union $D$ as in
[Windows §§1–3](Windows.md). The main conclusion of this note is
an **exact** obstruction to
$$
                   |D|\le P([0,1]\setminus D).                    \tag{1}
$$
The construction uses the rational Subspace Theorem and the
independence of different monomials at one real grade proved in
[Windows §4](Windows.md#4-charging-all-the-high-intervals-at-once).
The finite cut bound uses the dimension form of the pair law in
[Synthetic arithmetic cohomology I, §3.2, Proposition 3.9](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf). Here we pair the start
and end of the **whole** path even when it has arbitrarily many low
returns. We keep track of relations among the formal generators
*before* identifying their numerical values.

## 1. A finite-dimensional cut bound

Start with input labels $b_s$ and pairs $L_i,R_i$ of rational
sequences integral away from 2 and 3, all of bit height $O(N)$.
Use the stabilized local logs of Windows §2. Suppose
$$
           R_i=L_i+\sum_s a_{is}b_s,\qquad a_{is}\in\mathbb Q.
$$
Let $F$ be the free rational vector space on **symbols**
$\mathbf b_s,\mathbf L_i$. Define $\mathbf R_i$ by the same
formula in $F$. Write $K$ for the kernel of evaluation to sequences
modulo eventual equality. Zero and duplicate inputs are allowed.

Give each path index left and right bounds $l_i,r_i$ and each
label bounds $l_s,r_s$, satisfying
$$
 \begin{array}{ll}
 \lambda_\infty(L_i)+\lambda_3(L_i)\le l_i,
       & -\lambda_2(R_i)\ge r_i,\\
 \lambda_\infty(b_s)+\lambda_3(b_s)\le l_s,
       & -\lambda_2(b_s)\ge r_s .
 \end{array}
$$
We will use $l_i\le r_i$ and $l_s\ge r_s$.
For every cut $u$ let $F_-(u)$ be spanned by the left symbols
$\mathbf L_i,\mathbf b_s$ with $l<u$, and $F_+(u)$ by the
right symbols $\mathbf R_i,\mathbf b_s$ with $r>u$. Then
$$
 \boxed{\displaystyle
  \sum_i(r_i-l_i)\ \le\ \sum_s(l_s-r_s)+
               \int \dim(K\cap F_-(u)\cap F_+(u))\,du .}           \tag{2}
$$

**Proof.** Choose a basis of evaluated left symbols minimizing
the sum of $l$, and of evaluated right symbols maximizing the sum
of $r$. Use the former basis at **both** infinity and 3, and
the latter at 2. By the Subspace Theorem argument in Windows §2,
$\min\sum l-\max\sum r\ge0$. There is no requirement that three
different filtrations share a basis. Greedy basis selection thus
gives
$$
  \int\left(\dim\overline{F_-}+\dim\overline{F_+}
                         -\dim(F/K)\right)\,du\le0,
$$
with bars denoting images modulo $K$. The integrand is at least
$$
  \dim F_-+\dim F_+-\dim F-\dim(K\cap F_-\cap F_+),
$$
by applying the dimension formula to $K\cap F_-$ and $K\cap F_+$.
Each of the two full symbol lists is a basis of $F$, since the
change is triangular. Hence integration gives (2). The last term
in (2) is a joint kernel, not a sum of two separate rank defects.

## 2. The exact obstruction

Repeat the finite unfolding of Windows §3 on $[0,N)$, without
trimming any heights. We obtain finitely many intervals partitioning
the path. They can be described using two kinds of references.

* An ordinary piece is copied from a disjointly subdivided portion
  $[a,b)$ of the complement of the destination union. The same
  reference may be used many times, including its original occurrence.
  Even an all-even reference is retained. Its input is $U_b-U_a$.
* A short-period piece uses a repeating parity word of period
  $o(N)$ from a diagonal instruction, perhaps after translations.
  At the actual endpoints $a,b$ of the occurrence, use the two
  labels $-M_a z_a,M_b z_b$ for the periodic rational phases.
  They sum to the increment. Multiply all sequences by a common
  clearing factor as in Windows §3. Such a piece can occur only
  in $D$ and its interior has positive limiting height.

Here integer endpoints depend on $N$. Write $[A,B]$ for their
scaled limiting interval. If an ordinary piece occurs at $[p,q)$,
the multiplier taking its input to the actual increment is
$H=M_p/M_a$, a product of the instruction ratios. Throughout
the piece
$$
               M_{p+j}=H M_{a+j}.                               \tag{3}
$$
For an unshifted occurrence take $H=1$.
Cuts added in subdividing the reference are also made in each
occurrence. All lengths, numbers of pieces and products are
understood after the finite extractions in Windows §3.

Use representatives of the boxes $F_R$ of monomials modulo
eventually constant ratios from Windows §4, writing $m=2^{d_m}3^{-e_m}$
and $\beta_m=\lim d_m/N$. Distinct representatives always mean
distinct classes. The precise conclusion is the following.

**Exact cut theorem.** If (1) fails, in some fixed box there
are a nonempty finite set of distinct representatives $m$,
nonzero *fixed* rational numbers $c_m$ and a nonempty open interval
$J$ such that for all sufficiently large $N$ on the subsequence and
all integers $k$ with $k/N\in J$,
$$
 \boxed{\qquad
  \sum_m c_m\,m M_{k-D_m}
           \big(x_{k-D_m}-z_{m,k}\big)=0 .\qquad}                \tag{4}
$$
Here $D_m=d_m+O(1)$ is an integral shift with fixed integer adjustment to align the reference phases. Each $k-D_m$ lies in the interior of a single fixed occurrence for
that representative. Put $z_{m,k}=0$ in ordinary pieces and use
the corresponding rational phase in short-period pieces.

For the ordinary terms group representatives by their **common
reference piece and class of $mH$**. In each group $G$, take a
representative $n_G$ of that class. Then
$$
              \sum_{m\in G}c_m(mH/n_G)=0 .                       \tag{5}
$$
The ratios in parentheses are fixed positive rationals. Moreover
the terms of **maximal real grade** $w=\max_m\lambda_\infty(m)$
must involve at least two different positive components of $f$,
at dates $u-\beta_m$ for $u\in J$ after shrinking $J$.
Consequently they satisfy the arithmetic and geometric restrictions
of Windows §§1 and 5.

**Immediate use.** In the absence of diagonal instructions every
group has at least two members. A single two-member group alone
is impossible. Thus there must be at least three terms referring
to one common word or at least two groups of simultaneous matches.
To see the two-member exclusion, (3)–(5) give
$$
                      U_p/H=U_{p'}/H'
$$
at the starts of the matched pieces, using equality of the
scaled partial increments (choose each occurrence at the same
reference phase). Hence $x_p=x_{p'}$. If $p=p'$ as actual dates,
the two representatives are the same class. Otherwise simplicity
fails. The same argument excludes an isolated one-term
short-period identity, since a positive integer following that
rational phase for more than a period would repeat.

For example, take **one** macroscopic copy instruction, anywhere
in the path, of limiting displacement of magnitude at least
$1/2$. There are at most two powers of the ratio active on any
open interval of cuts because $0<u-\beta_m<1$. Thus (1) holds
without any height profile hypothesis. More generally the same
argument applies in the absence of diagonal instructions whenever the map $m\mapsto\beta_m$ is injective
on the quotient group and the spacing is at least $1/2$.
For one instruction of any nonzero displacement the same conclusion
holds if the source and destination interiors are disjoint and the
length is no larger than the displacement. Indeed the only possible
nontrivial groups then pair a source with its destination. Their
supports in the cut coordinate are translates of the source interval
by integer multiples of the displacement, disjoint up to endpoints.
The point of (4) is the *simultaneous* requirement for several
instructions. A dependence among differences at unrelated cuts
does not suffice.

## 3. Proof of the exact cut theorem

Use one pair $m U_0,m U_N$ for each $m\in F_R$. The bounds can
be taken as $l_m=\beta_m$ and $r_m=\beta_m+1$, since $x_0$
has subexponential size. Each ordinary input, labeled by its
reference piece and by a class $n\in F_{R+D_0}$, is
$n(U_b-U_a)$. Here $D_0$ is a fixed bound on all instruction
products in the unfolding, as in Windows §4. Take
$$
         r_s=\beta_n+A,\quad
         l_s=\beta_n+B+f(B)-\min_{[A,B]}f .
$$
These bounds follow from the step sum and the local logs in
Windows (10). Use the stated bounds even when the label evaluates
to zero. For a short-period piece use two separate inputs for
each $m$, multiplied by $m$ and with $l_s=r_s$ respectively
$\beta_m+A$ and $\beta_m+B$. This follows from the bit heights
of the periodic phases, since the real log of $M_a$ is $-f(A)$
and its ternary log is $A+f(A)$. Omit neither label if it is zero.
All symbols are distinct except for the intentional sharing of
the ordinary inputs.

Use in $F$ the exact expansion
$$
             \mathbf R_m=\mathbf L_m+\text{sum of the piece symbols}.
$$
The coefficient of a translated ordinary input is $mH/n$ for
the representative of its class, a fixed rational on the stabilized
subsequence. Short-period labels appear with coefficient one.
Thus (2) gives
$$
 |F_R| \le |F_{R+D_0}|\big(1-|D|+P([0,1]\setminus D)\big)
                  +\int\dim(K\cap F_-\cap F_+)\,du .              \tag{6}
$$
If (1) fails we can fix the box size with the integral strictly
positive. In fact its value divided by $|F_R|$ is bounded below
by the excess in (1) up to an arbitrarily small tolerance.

Choose a nonzero vector in the joint kernel on an interval avoiding
the finitely many cut boundaries and translated piece endpoints.
Shrink this interval to have closure inside the same cell.
Comparing its two formal expressions shows that a coefficient $c_m$
on $\mathbf L_m$ must equal the one on $\mathbf R_m$, and it vanishes
unless $\beta_m<u<\beta_m+1$. Once these coefficients are known the
label terms are forced because the two sets of permitted labels
are disjoint ($r_s\le l_s$). Hence not all $c_m$ vanish.

The left expression is the sum, with coefficients $c_m$, of the
initial symbols plus all completed increments up to the cut, with
the initial negative endpoint of a short-period piece included if
it is current. To verify this, an occurrence of an ordinary label
has translated time interval exactly
$[\beta_n+A,\beta_n+B]$ by (3). A completed label has $r_s<u$
and cannot appear in the right expression except inside
$\mathbf R_m$. Its full expanded coefficient must therefore occur
on the left, possibly zero when also forbidden there. A future
label has $l_s>u$ and cannot appear on the left. A current label
is forbidden on both sides as a separate input. Its total
coefficient in the expansion must vanish, which is exactly (5).
The same reasoning at the two endpoint coordinates applies to
short-period labels.

Evaluate the left expression. An ordinary current term starts
with $m U_p$. By (5) and (3) we may advance **every occurrence
in a group by the same number of steps** without changing the sum.
Choose the reference date $k-d_{n_G}$ and advance to its occurrence
at $k-d_{n_G}+p-a$, so $D_m=d_{n_G}-p+a$. Since $mH/n_G$ is
constant, $D_m-d_m$ is constant. On a short-period piece, the
current value $m M_p(x_p-z_p)$ is invariant throughout the piece
by the branch recurrence. Take $D_m=d_m$ there. We have proved
(4), with the common clearing integer canceled.

Finally, a maximal-grade term occurs at positive limiting height.
For short periods this was already observed. In an ordinary group,
(3) and the common multiplier class say that
$$
               \lambda_\infty(m)-f(u-\beta_m)
$$
is constant over the group. Maximal grade therefore gives maximal
height in that group. It has at least two distinct occurrences
because an occurrence can use a given class only once. At a
common interior reference position there is a positive remaining
fraction of the same parity word. Distinct departing integers
there differ by a multiple of the corresponding power of two.
The maximal limiting height is therefore positive, uniformly on a
smaller interval.

For the top terms, the short-period subtraction is exponentially
smaller by that positivity. All terms of smaller grade in (4) are
also exponentially smaller. If every top term were in one
positive component, take a closed interval in that component
containing all their scaled dates at one interior cut. The $U_i$
can all be replaced by one of them with exponentially small error
by the step sum on this interval. This contradicts the real
independence of the different representatives at one grade
(Windows §4). There must be at least two components, proving the
last assertion. Intersect the interval with a smaller open interval
if necessary to keep the components fixed.

## 4. Affine centers of the instructions

There is a shorter algebraic consequence, including diagonal
instructions. Let $K_0$ be the field generated over $\mathbb Q$
by the actual $R_i$ after stabilization. One can work in an
ultraproduct of the rational fields along a nonprincipal ultrafilter
on this subsequence. For each original instruction from $s$ to
$t$ write
$$
      V_i=U_t-R_i U_s=M_t(x_t-x_s),\qquad
      Z_i=V_i/(1-R_i).
$$
Actual dates are meant. Neither denominator nor numerator is zero,
by unique factorization and distinctness. These are centers in the
following sense. At every common phase $j$,
$$
         U_{t+j}=R_i U_{s+j}+(1-R_i) Z_i .
$$
In the diagonal case the rational periodic realization gives
$Z_i=M_t(x_t-z_t)$. Indeed the two actual positions are one period
apart and the periodic rational phases there agree. Subtracting
their recurrences gives $M_t(x_t-z_t)=M_s(x_s-z_s)$, which yields
the formula for either sign of the shift.

**Affine criterion.** If (1) fails, then
$$
                     0\in\operatorname{aff}_{K_0}\{Z_i\}.        \tag{7}
$$
For an ordinary occurrence, composition of the displayed affine
changes gives
$$
            U_p=H U_a+\sum_i A_{p,i} Z_i,\qquad
                           \sum_i A_{p,i}=1-H .
$$
For a short-period leaf the residual $M_p(x_p-z_p)$ is a linear
combination of centers with coefficient sum one. This follows
from the same composition ending at a diagonal instruction, since
the preceding translations transport $M z$ by their multiplier
and the terminal residual equals the diagonal center. Substitute
these formulas in the relation at the piece starts in §3.
The $U_a$ terms cancel by (5). For the same reason the remaining
coefficients of the centers sum to
$\sum_m c_m m$, nonzero by S-unit independence of distinct
representatives. In that independence argument unequal real
grades cause no problem, since the top grade already cannot
cancel. Dividing by this sum proves (7).

Equivalently, (1) follows if some $K_0$-linear functional on the
span of the centers sends them all to one. This includes **any
one instruction**, regardless of overlap and displacement, and
any family with a common center. It permits linearly dependent
centers, for example several copies of the same nonzero center.
The one-instruction bound also follows by the one-comparison
method of [PR 232](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/COPY_DIFFERENCES.md)
when applied with its stated budgets. The advantage here is the
joint affine test and the location restriction (4)–(5).

## 5. A quantitative restriction on the low return

Let $G$ be the group of instruction monomials modulo constant
ratios, and let $G^0$ be its subgroup with real log zero.
These are finitely generated free abelian groups, since a positive
rational sequence whose nonzero integer power is eventually constant
is itself eventually constant.

**Rank-one alternative.** Suppose (1) fails and $G^0$ has rank
at most one. Then its rank is one. Along a further subsequence
there are two distinct positive components and two fixed interior
dates therein with an intervening ordinary state satisfying
$$
                          x_i\le N^{C}                              \tag{8}
$$
for a fixed finite exponent $C$. The two dates are obtained as
limits of the earliest and latest top-grade dates of the exact
cut relation. In particular this case is impossible on any escape
growing faster than every power of the date. The constant can
depend on the extracted relation and is ineffective here.

**Proof.** Use a fixed interior cut in (4). The top terms involve
distinct components and their multiplier ratios lie in $G^0$,
so the rank is at least one. Choose an actual monomial $B_N$ for
a generator of $G^0$, of the form $2^{d}3^{-e}$ with
$|d|+|e|=O(N)$. Up to fixed rational factors and one common
multiplier, the top monomials are distinct integer powers of $B_N$.
Drop all lower-grade terms and the periodic subtractions, using
the exponential gap from §3. After division by the common
multiplier and multiplication by an integer power of $B_N$ we have
$$
            \left|\sum_{j\in I} b_j B_N^j U_{i(j)}\right|
                 \le 2^{-\eta N}
$$
for some $\eta>0$, with a fixed finite $I\subset\mathbb Z_{\ge0}$
and $b_j\in\mathbb Q^*$. Here $i(j)$ are the top dates.
We give the useful strengthening that the polynomial lower bound
below requires only that the **ratios occurring at the top**
generate a rank-one subgroup.

For $P(X)=\sum b_j X^j$, there exists $A<\infty$ with
$$
       |P(B_N)|\ge N^{-A}\sum |b_j| B_N^j                       \tag{9}
$$
eventually. Outside a compact subinterval of the positive line
the extreme terms give this directly. In a compact subinterval
near any fixed positive root $\xi$ of $P$, apply the classical
[Baker–Wüstholz lower bound](https://doi.org/10.1515/crll.1993.442.19)
to $d\log 2-e\log 3-\log\xi$, omitting a zero logarithm.
It is nonzero eventually by nonconstancy and stabilization
(irrational $\xi$ cannot equal a rational $B_N$).
Factoring the polynomial, with multiplicities, proves (9).

Write $U_-$ and $U_+$ for the lifts at the earliest and latest
top dates. Positivity gives $1\le U_-\le U_{i(j)}\le U_+$.
Replace the lifts by $U_-$ and use the triangle inequality and
(9). Since $B_N=2^{o(N)}$ with reciprocal also $2^{o(N)}$, we get
$$
         U_+/U_- -1\ge \tfrac12 N^{-A}.
$$
But the log of this ratio is bounded above by a constant times
$N/\min x_i$ on the intervening segment, by the step product.
This proves (8). The extreme dates may be in the same component
only if all intermediate top dates are too, which was excluded
in §3. Both endpoints are exponentially high, so the small state
is strictly between them. On a fixed escape these times are a
positive fraction of $N$.

In particular, for an escape growing faster than every polynomial,
a failure of the linear word bound of Windows §1 requires **at
least two multiplicatively independent balanced monomials** modulo
constants at the top cut. Rank refers to actual sequences, not
to their limiting real log weights. There is no assertion that an
escaping path must grow at this rate. A cycle may very well have
polynomial-sized low states.

## 6. Finite example and remaining gap

The orbit of **27** has $x_0=27,x_{15}=155,x_{30}=283$. These
values form an arithmetic progression of difference $128$. The
three seven-bit words there agree and their next bits differ
between the middle and the two extremes. With the three
multipliers $1/M_0,1/M_{15},1/M_{30}$ and coefficients $1,-2,1$,
the translated identity holds all the way through those seven
steps. This is a finite example of cancellation satisfying the
shared-label constraint, not a counterexample to an asymptotic
bound.

The argument rules out a two-state equality on a single ordinary
reference. A signed relation among three distinct integer states
with coefficients summing to zero is arithmetically possible.
The theorem needs such coefficients fixed across growing scales,
or simultaneous cancellations involving several references.
There is no exclusion of all such configurations. The integral in
(6) requires a positive amount of this behavior if (1) fails by
a fixed amount. No conclusion about convergence follows from the
finite replay in [check_cuts.py](check_cuts.py).
