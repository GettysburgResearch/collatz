# Many odd states above five times the minimum

**PROPOSED written theorem with numerical inputs.** For a primitive
positive odd cycle
$$
 2^{a_i}x_{i+1}=3x_i+1,\quad a_i\ge1,\quad x_i\text{ odd},
 \quad s=\min x_i,\quad z=\log_2 s,
$$
write $p$ for the number of distinct odd states. No hypothesis
on the maximum, on large divisions or on the greatest common
divisor of the clocks is made. The bounds are

| Range of $z$ | Number of distinct odd states |
|---|---|
| $2048\le z\le 2^{21}$ | more than $p/16384$ above $9s/2$ |
| $65536\le z\le 2^{21}$ | more than $p/131072$ above $81s/16$ |

These finite statements leave the unbounded tail open. They use
neither a conjectural irrationality exponent nor a subspace theorem.
We use the four-segment argument of
[PR 228, EXACT_FINITE_FOUR](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/creative/EXACT_FINITE_FOUR.md).
[BLOCKS](BLOCKS.md) gives the new three-grade estimate. For comparison
[the occupation theorem at that head](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/PHYSICAL_OUTLIER_OCCUPATION.md)
gets a fraction above $4.1s$ and covers larger heights. The second
line here rules out even cycles reaching $5s$ if they fail to visit
the still higher range often enough.

## 1. The clock comparison

Set $\gamma=\log_2 3$ and $A=\sum a_i$. Multiplication gives
$$
 0<A/p-\gamma<1/(2s).
$$
The continued-fraction input is as follows. For $q\le 2^b$ and any
integer $a$,
$$
 |a/q-\gamma|>2^{-k}/q^2,\qquad
 (b,k)=(65536,16),\ (50000000,32).                              \tag{1}
$$
Indeed, the next partial quotient at every convergent through
these denominator bounds is at most $2^k-2$ by
[clock_bound.py](clock_bound.py). Use the elementary convergent
error formula and Legendre's criterion for nonconvergents.
Unreduced fractions inherit the bound. Consequently
$\log_2 p>(z-k)/2$ in our ranges, taking $k=16$ through
$z=65536$ and 32 thereafter. If $p>2^b$ this already holds.

The script computes adjacent dyadics enclosing $\gamma$ with Arb
interval arithmetic. It forms a product of matrices
$\left(\begin{smallmatrix}q&1\\1&0\end{smallmatrix}\right)$
with positive integral quotients $q$ by divide and conquer. A block
may be guessed from leading bits. The full inverse product maps **both**
endpoints to pairs $u>v>0$, so reversing the positive Euclidean
steps certifies every quotient in the prefix on the whole interval.
The bottom left entry is the final denominator, checked strictly
above the cutoff to cover the next quotient as well.

The full replay gave the following outputs. The bit count in
the last column is the bit length of the final denominator.

| $b$ | Arb enclosure bits | Common quotients | Maximum quotient | Final bits |
|---|---|---|---|---|
| 65,536 | 131,584 | 38,547 | 59,599 | 65,662 |
| 50,000,000 | 100,000,512 | 29,203,239 | 35,381,579 | 50,000,126 |

Run `python -B clock_bound.py` from this directory with gmpy2
2.3.2 and python-flint 0.9.0. The option `--short` checks only
the first line. Both lines were computed twice with the same
integer and interval algorithms.

## 2. Counting ordinary sources

On a slab $L\le z\le Z$ put
$$
 l=\left\lceil\frac{Z+14}{3G}\right\rceil,\quad
 G=1.584962500721156181453738943947,\quad n=4l,\quad
 h=\lfloor n\gamma\rfloor-Z-2 .
$$
The [short controls](arithmetic.py) give $G<\gamma<G+10^{-30}$
by the atanh series for $\log 2$ and $\log(3/2)$. All required
floors are bracketed using both endpoints.

Use level $j$, rate $r_j$ and constant $f_j$ from [BLOCKS](BLOCKS.md),
with $t=12$ for level one and $15$ for level two. If the claimed
count fails, group the more than $p/2$ launches there by padded
calendar, marks and marked grades. Fix one group. The launch and
the endpoint have **integer** folded labels. With $K=\sum b_i$
over the $n$ dates, the integer $Y_0$ lies in $[4s,8s)$ of length
at most $2^{K-h}$. The replaced tags determine its residue modulo
$2^K$, up to a common translation. To see this without taking
fractional tags modulo integers, subtract two actual recurrences.
The fixed changes cancel. The resulting relation, with $C$
formed from the replaced tags, is
$$
     Y_0-\widetilde Y_0\equiv -3^{-n}(C-\widetilde C)
                                  \pmod {2^K}.
$$
Thus no word specifies two distinct launches. Odd parts recover
the true states from folded labels.

Take four independent segments of length $l$ in the counting
upper bound, dropping restrictions across cuts. On segment
$i=0,1,2,3$ let $m$ be the winding sum from its start to the
end of the entire window, and $v=(i+1)l$. Its contribution to
$-3^{-n}C/2^K$ on the unit circle is the residue
$-3^{-v}C_i\bmod 2^m$ divided by $2^m$. This follows by
concatenation. Floor each contribution in units $2^{-h}$ and
work modulo $2^h$. The sum of four such floors has at most
six possible values for actual launches, since before flooring
the sum lies on one translated arc of length at most $2^{-h}$.

Let $E_i$ count equal sums of two quantized words against two
others from segment $i$, modulo $2^h$. The number of quadruples
with any prescribed total is at most $(\prod_i E_i)^{1/4}$ by
finite Fourier inversion and Hölder, using the fourth powers
of the four Fourier transforms with normalized frequency average.
A collision in $E_i$ gives a signed numerator $D$ and integer $y$
satisfying
$$
 D+3^v y\equiv0\pmod {2^m},\quad
 |y|<2^{m+1-h}\ \ (m>h),\qquad y=0\ \ (m\le h).
$$
Indeed the signed error of two sums of two floors has magnitude
strictly below two units. For $m\le h$ rounding is exact.
For each possible $D$ the number of words in this count is at
most $2^{r_j l+f_j}$ by BLOCKS (1). If the four lists of possible
$D$ have sizes at most $2^{b_i^*}$, we have proved
$$
 \log_2p\le 1+\log_2(6(n+15))+
     n(t+4)2^{-t}+r_jl+f_j+\tfrac14\sum_i b_i^*.                   \tag{2}
$$

## 3. Exact lattice tests

Put $u=\lfloor (4-i)l\gamma\rfloor$ for the current segment,
$r=\lfloor l\gamma\rfloor$, $d=r+1+\operatorname{bitlength}(4l)$.
Then $m\in\{u,u+1\}$ by the calendar. A signed digit sum has
magnitude at most six, and the prefix power of two of length $w$
is at most $2\cdot3^w$. Thus
$$
                  |D|\le4l3^l<2^d,\qquad r+10\le h<r+19.
$$
The latter comparison is checked for every slab.

For the initial segment $v=l$, so $3^v|y|+|D|<2^m$ by these
bounds and $d+2<u$. Hence $3^l\mid D$, giving at most $8l+1$
values. For the last segment $m\le h$ and $D$ is a multiple of
$2^m$, giving at most $1+2^{d+1-r}$ values.

For either middle segment put $M=2^u,\ R=3^v\bmod M$. Each stored
shift $a$ certifies coprime integers $q,w$ with
$$
             2^{u-h-a}\le q\le2^{u-h},\qquad |qR-wM|\le2^h.
$$
These checks use integer Euclidean descent in [lists.py](lists.py).
A neighboring determinant verifies coprimality. No best approximation
property of the output is needed. Write $D+Ry=bM$. Then
$$
     qD+(qR-wM)y=(qb-wy)M,\qquad |qb-wy|<2^{d-h}+4.
$$
The number of possible right-hand coefficients is bounded by
$2^{1+\max(d-h,0)}+9$. For each, $y$ lies in one class modulo $q$
by coprimality. There are at most $1+8\cdot2^a$ such $y$, using
$|y|<2^{u+2-h}$. Each determines $D$ on that line. Take bit
lengths of the resulting list bounds in (2).

[slabs.py](slabs.py) generates a contiguous cover using only the
two stated endpoints and rational comparisons. It checks (2)
strictly below $(L-k)/2$ on every slab, contradicting §1.
The fast mode checks the numerical joins using the two saved
shifts per endpoint. Regenerating those shifts is a separate
calculation.
