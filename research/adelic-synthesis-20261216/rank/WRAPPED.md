# A fourth-power erasure bound from wrapped arithmetic progressions

**Proposed theorem.** This strengthens the erasure exponent of
[Profile](../PROFILE.md) when the rank is at most a small fixed
fraction of the tested dimension. It allows differing error masks and
different prime-power precisions. The leading constant for the height
comparison at very small ranks is better in Profile. No upper
construction from non-descent is known.

## 1. Statement

Use $3n$ distinct positive shortcut states with
$$
  2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2,\qquad
  \log_2 x_0\le n/16 .
$$
Let $A(i,j,k)=x_{i+j+k}$ on $0\le i,j,k<n$ and
$H=\log\max_{t<3n} x_t$ with natural log. Take an integer
$l\ge10^6$, $r_* = \lfloor l/10^6\rfloor$, and $n\ge C l^2$
for a sufficiently large absolute constant C. Suppose no periodic
tail of primitive period at most $2^l$ starts by $n/6+l$.

For each selected prime p, choose a depth $a_p\ge1$ and a fit
to A with at most $r_p\le r_*$ slices, in any of the models of
[Budget §1](../BUDGET.md). Write $\epsilon_p$ for the failed fraction.
For an absolute constant K we have
$$
 \boxed{\quad
  \sum_p a_p(\log p)\bigl(3/4-K l^4\epsilon_p\bigr)_+
                 \le H+\tfrac12\log l .\quad}                    \tag{1}
$$
The best fit and depth may be chosen separately for each prime,
with at most one depth charged per prime. For any characteristic-zero
fit with slice rank at most $r_*$ and failed fraction $\epsilon$,
$$
                          K l^4\epsilon\ge 3/4.                   \tag{2}
$$
In particular on any fixed escaping orbit the required
characteristic-zero slice rank is
$$
                  \gg\min\{\sqrt n,\epsilon^{-1/4}\}
$$
for $0\le\epsilon<1$, omitting the second term for exact fits.
Take $l=10^6 r$ for a candidate rank $r\ge1$ and use the trivial
size alternative if $n<C l^2$. Also, prime powers admitting fits
with at most r slices and $\epsilon_p\le c r^{-4}$, for sufficiently
small absolute c and $n\ge C(10^6r)^2$, have log lcm at most
$2(H+\tfrac12\log(10^6 r))$ under the same no-tail assumption.
The constants here are chosen for the proof rather than for numerical use.

## 2. Sum classes and their arithmetic cost

Use l distinct integer offsets $d_a$, $0\le a<l$, a common sign
$s\in\{1,-1\}$, and lists $i_a=i_0+s d_a$, $j_b=j_0+s d_b$.
A sum class is a distinct *integer* $z=d_a+d_b$.
Call it light if it has at most $r_*$ ordered representations.
For a list of third coordinates k the observed sum matrix has one
row $x_{i_0+j_0+s z+k}$ per class. We only use lists where the
number L of light classes is less than $.22l$.

Suppose a fit with at most $r\le r_*$ slices is completely successful
on this box, with any number of third coordinates. Over a field,
the sum matrix has rank at most
$$
                            L+r_3\le l/4 ,                        \tag{3}
$$
where $r_i$ are the numbers of slices singling out each leg and
$\sum r_i\le r$. Over $\mathbb Z/p^a$ the matrix factors through
that many coordinates. The latter means a product of two matrices
over this ring having the stated inner dimension.

Indeed over a field let U and V be the annihilators of the first-
and second-leg singled-out vectors. Their codimensions are at most
$r_1,r_2$. For $u\in U,v\in V$ contract using the class coefficients
$$
                        w_z=\sum_{d_i+d_j=z}u_i v_j .
$$
Every resulting row is in the span of the $r_3$ third-leg vectors.
The class vectors w span a space of codimension at most L.
To see this take any vector y in its annihilator. The matrix
$B_{ij}=y_{d_i+d_j}$ vanishes as a bilinear form on $U\times V$,
so has rank at most $r_1+r_2$ by using adapted bases. If y is nonzero,
take its least nonzero integer sum z. Order the pairs representing z
by increasing first offset, equivalently decreasing second offset.
The corresponding first and second indices are separately distinct.
On these rows and columns B is triangular with diagonal $y_z\ne0$,
since the sums strictly above that diagonal are smaller than z.
Hence z has at most $r_1+r_2$ representations and is light.
Restriction to the light classes is therefore injective on this
annihilator. This proves the codimension bound and (3).

For the residue ring, lift each of the first two lists of singled-
out vectors to $\mathbb Z_{(p)}$ and saturate its span, by taking
the intersection of its rational span with the local lattice.
This is a direct summand of dimension at most $r_i$, by elementary
divisors over the local PID. Use integral annihilator bases for
these summands. Their reductions modulo p have the required
dimensions, and their contractions over the ring still kill all
slices of the first two types. By the field argument the resulting
class coefficient lists have a minor of size at least
$\#\{z\}-L$ invertible modulo p, hence invertible modulo $p^a$.
Solving for those pivot rows expresses all sum rows in terms of
at most L other sum rows and the $r_3$ third-leg vectors. This
gives the factorization without any inference about ranks of arbitrary
triangular matrices over a ring.

For a rational fit with arbitrary denominators on failed cells,
work only on the wholly successful box. Its entries lie in
$\mathbb Z_{(p)}$. Saturate the singled-out rational spaces on all
three legs and extend integral bases. Entries outside all three
selected coordinate slabs vanish over the rationals, hence also
locally. Assign each remaining coefficient to one slab containing
it and collect by its singled-out index. This gives a decomposition
over the local ring with no increase in counts, which can now be
reduced. If the original fit is over an extension field of
characteristic p at depth one, the rank of the matrix of true
residues over the prime field equals its rank over the extension.

## 3. Two permitted shapes of the lag lists

For ordinary consecutive offsets $d_a=a$ the number of light classes
is at most $2r_*$. For the second shape take a prime
$$
          n/500<T<n/250,\qquad
          1/2000\le\alpha=q/T\le1/1000
$$
with q integral. Such T exists by Bertrand's postulate for large n,
and there are $\gg n$ choices of q. We have $T>2l$.
Use $d_a$ equal to the least nonnegative residue of $qa\bmod T$.
They are distinct. Define $d_v$ by the same formula for every
$0\le v\le2l-2$.

For $v=a+b$ the two possible integer sums are $d_v$ and $d_v+T$.
Different v give disjoint pairs because $T>2l$. There are
$h_v=\min(v+1,2l-1-v)$ consecutive choices of a. They split
according as $d_a\le d_v$ or $d_a>d_v$, giving the lower and upper
sum respectively.

If $h_v\ge l/100$ and $.01\le d_v/T\le.99$, both integer sums have
more than $r_*$ representations. Indeed any 2001 consecutive values
of $\{a\alpha\}$ meet every circle interval of length $.01$.
Starting at the first value and taking $\lfloor1/\alpha\rfloor$
further steps covers one circle with gaps at most $\alpha$, and
uses at most 2001 values. Thus each of the two alternatives occurs
at least $\lfloor l/200100\rfloor>r_*$ times in this case.

The v with $h_v<l/100$ account for at most $.04l$ classes.
For the other possible exceptions group v by $\lfloor v\alpha\rfloor$,
giving at most $.002l+1$ groups. In each group the fractional values
increase by at least $1/2000$, and at most 42 of them lie in the two
edge intervals of length $.01$. These v account for at most
$84(.002l+1)$ classes. Consequently throughout the permitted interval
of q we have
$$
                  L\le .04l+84(.002l+1)<.22l .                   \tag{4}
$$

## 4. A weighted integer minor

Give every cell of A a nonnegative cost with mean $\mu$. We claim
that there are two lag lists of one of the above shapes, and l
distinct third coordinates, such that the sum matrix has rational
rank l and the **entire** list box has cost
$$
                               \le K l^5\mu .                     \tag{5}
$$
Take $R=l-1$ and suppose there is no such witness.

As in [Rigidity §2](../RIGIDITY.md), average consecutive lag lists
with initial offsets in $[0,n/64]$. Choose them so the total cost of
all l-squares over the third register is at most $C_0l^2\mu n$.
Discard third coordinates on which the square costs more than
$B l^3\mu$, losing at most $(C_0/B)n/l$ dates, none when $\mu=0$.
Rank at least l on the remaining columns would give l independent columns
of total box cost $\le B l^4\mu$, a contradiction for $K\ge B$.
Thus a dependence on the first l rows gives an order
$1\le d\le R$ recurrence with nonzero end coefficients as in
Rigidity §2, losing only the discarded dates in $[n/10,9n/10]$.
The degree-zero case is impossible by positivity.

Let $F_t=(x_t,\ldots,x_{t+d-1})^t$, T' the invertible companion
matrix, and $Y_t=(T')^{-t}F_t$. Put $I=[n/8,3n/4]$ rounded inward.
The number
$$
         U(h)=\#\{t\in I:Y_{t+h}\ne Y_t\},\qquad 0\le h\le n/32
$$
changes by at most $(C_0/B)n/l$ in each step. We prove that the range
$$
                 \delta n/l\le U(h)\le 2\delta n/l                \tag{6}
$$
is impossible for a sufficiently small absolute $\delta>0$.

Suppose (6) holds. As in [Rigidity §3](../RIGIDITY.md), take one
rational linear functional nonzero on each nonzero vector
$F_{t+h}-(T')^hF_t$ for $t\in I$. Its scalar output f has exactly
$U=U(h)$ nonzeros in I. Each derived cell $f(i+j+k)$ on the smaller
cube of side $\lfloor4n/5\rfloor$ uses the same linear combination
of at most $2d$ original cells, by shifts only in k between zero
and $h+d-1$. This fits in the original cube. Charge each such cell
the sum of the original costs at all shifts used, without scaling by
the coefficients. The aggregate derived cost is $\le2d\mu n^3$ by
injectivity per shift.

Pick t uniformly from the U nonzeros and choose the sign s toward
the longer side of I from t. Independently choose q uniformly
in the interval of §3. Conditional on t choose a uniform triple
$i_0+j_0+k_0=t$ in the smaller cube at distance at least $n/50$
from its faces in each coordinate. There are $\gg n^2$ such triples
as in Rigidity §3. Use the lists
$$
                  i_a=i_0+s d_a,\qquad j_b=j_0+s d_b,
                    \qquad k_e=k_0-2s d_e .
$$
All indices fit, since $2T<n/50$.

For the determinant test use **only** $a=b$. Order both rows a
and columns e by increasing $d_a,d_e$. If $d_a>d_e$, the date
$t+2s(d_a-d_e)$ is in I. Modulo T it equals $t+2s q(a-e)$.
For each fixed nonzero $a-e$ this residue is injective in q.
There are at most $2l-2$ possible nonzero differences and at most U
residues of nonzero dates in I. Thus the probability of any nonzero
strictly below the diagonal is
$$
                       O(lU/n) < 1/3                              \tag{7}
$$
for small enough $\delta$. The diagonal consists of $f(t)\ne0$.
It is unnecessary to control the other entries of the derived cube
by (7). The long q interval, independent of l as a proportion of n,
saves a factor l here.

For fixed q and any one of the $l^3$ list positions, a given derived
cell has at most two preimages in the choice of the initial triple
and t, one for each possible sign. Thus the expected total cost is
$$
                O\left(\frac{l^3\cdot 2d\mu n^3}{U n^2}\right)
                         \le C_1 l^5\mu/\delta .                  \tag{8}
$$
Choose $K\ge4C_1/\delta$. By Markov and (7) we can have both a
triangular derived matrix with nonzero diagonal and total list-box
cost at most $K l^5\mu$. If $\mu=0$ this cost statement is automatic.
Each derived column on the tested rows is a linear combination of
original columns at the same rows. By multilinearity some choice of
one original column per derived column has nonzero determinant.
Those l original columns are distinct, and the rows $2d_a$ are
distinct integer sum classes. Each chosen column was charged at
**every pair** of lag positions, so the entire original box obeys
(5). This contradicts the assumed absence of a witness.

## 5. Preserving a quadratic run at the larger error threshold

Choose $\delta$ small enough for (7) and for this step, then B large
enough that $C_0/B<\delta/2$, and K large enough for all preceding
requirements. The increments of U cannot cross (6), so
$U(h)<\delta n/l$ throughout. Splitting any longer lag inside I into
at most 40 short ones and summing over pairs shows that some fixed
vector V equals $Y_t$ except at $O(\delta n/l)$ dates in I.
All these constants are absolute.

Each good date now gives **d consecutive** equalities of x with the
trajectory $y_t$ given by the first coordinate of $(T')^t V$. Indeed
the next $d-1$ coordinates are its future scalar values by companion
form. The union of the intervals $[t,t+d-1]$ from the good dates
has size at least $n/2$ and at most
$1+O(\delta n/(l d))$ components, since a new component needs
at least d missing starts. In particular one component has length
at least $(d+1)(d+2)/2+1$, by $l\ge d$, $n\ge C l^2$ and a
sufficiently small $\delta$. This use of the whole vector is
essential when the error in the number of dates is $O(n/l)$.

As in [Rigidity §4](../RIGIDITY.md), the branch product
$(2y_{t+1}-y_t)(2y_{t+1}-3y_t-1)$ vanishes identically on the
two-sided recurrence by its shift dimension. The first and last
agreements in I can be taken at $s'\le n/6$ and $e'\ge2n/3$.
A wrong branch cannot return to an integer, so the intervening
ordinary segment agrees throughout. The continuation argument there
gives a periodic tail starting by $n/6+d$ with period at most $2^d$.
This contradicts the hypothesis of §1 and proves (5).

## 6. The common height payment

For (1) restrict first to any finite set of primes with positive
parentheses. Give a cell cost equal to the sum of $a_p\log p$ over
these primes failing there. Thus $\mu=\sum_p a_p(\log p)\epsilon_p$.
Take the box from (5) and a nonzero integer determinant of order l
on its sum rows. If $b_p$ of its columns have at least one failed
cell at prime p, then
$$
          \sum_p a_p(\log p)b_p\le K l^5\mu .
$$
On the other columns apply (3). After restoring each failed column
with a rank-one correction, the determinant matrix factors modulo
$p^{a_p}$ through at most $l/4+b_p$ coordinates. Lifting the
factorization to integers and expanding gives
$v_p(\det)\ge a_p(3l/4-b_p)$, harmless when the right side is
negative. Sum over p and use Hadamard's bound
$\log|\det|\le l(H+\tfrac12\log l)$. Divide by l and take the
supremum over finite sets to obtain (1).

For a characteristic-zero fit take the indicator of the failed cells
as the cost. Deleting each contaminated column loses at most
$K l^5\epsilon$ columns, and all remaining columns are independent
over the field by the integer minor. By (3) at most $l/4$ can
remain. This proves (2). No claim is made that a trajectory which
fails to descend must have any such fit.

## 7. One charge per depth

The independent layer version of [Profile §3](../PROFILE.md) also
applies here. Allow a separate fit of at most $r_*$ slices at each
$(p,a)$, with error fraction $\epsilon_{p,a}$. Then
$$
 \sum_p \log p\sum_{a\ge1}
       (3/4-Kl^4\epsilon_{p,a})_+\le H+\tfrac12\log l.
$$
Indeed restrict to a finite selection with positive parentheses,
charge each failure $\log p$, and use (5) once. At each chosen depth a,
(3) bounds the count of Smith orders below a by $l/4+b_{p,a}$ where b
counts contaminated columns. Sum the complementary counts and use
Hadamard as in §6, then take the supremum over finite selections.
