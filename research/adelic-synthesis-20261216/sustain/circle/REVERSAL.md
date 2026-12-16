# Order reversals in a cycle missing three frequency directions

**PROPOSED.** Assume the finite structure proved in [Walsh §§1–4](WALSH.md)
at PR #244, head acbe78c7c8753de832e02fcc4cdd663272e34bc8.
The additional argument below uses **ordinary integer** spacings at
both ends of a run. The missing-frequency case remains open.

## 1. Statement and conventions

Let $x_t$ be a primitive positive integer cycle of shortcut period $M$,
$$
 u_t=x_t\bmod2,\qquad 2x_{t+1}=3^{u_t}x_t+u_t,\qquad
 n=\sum_{0\le t<M}u_t .
$$
Take pairwise coprime divisors $m_A,m_B,m_C>1$ of $M$, put
$P=m_A m_B m_C$ and $L=M/P$. Assume every frequency $k$ with
$\widehat x(k)\ne0$ satisfies $m_i\mid k$ for at least one axis $i$.
Taking $m_A,m_B,m_C$ to be distinct primes gives precisely the absence
of a mode containing their three full prime powers in $M$.

Use the aligned length-$L$ block and runs of Walsh §4. Set $k_0=n/P$
and $Z=L-k_0$, the numbers of odd and even departures per block.
Call $B,C$ the two axes in the signed term of Walsh (9). Include $A$
as a third axis in the conclusions below unless the sign is nonconstant
and $m_A=2$.

* Each included axis has a run reversing the order of two levels.
  Such a run has length at least **nine**. Inequality (2) below also
  charges the two neighboring gaps without that axis. At most one
  included axis occurs in only one run per block.
* If there are two included axes then $Z\ge53$ and $L\ge107$.
  With three included axes, $Z\ge140$ and $L\ge281$.
  In particular the short rational examples of
  [Translates §2](TRANSLATES.md) cannot persist with ordinary integer
  spacings. These thresholds impose no upper bound on $L$.

## 2. Why a reversal is necessary

The table at date $t$ consists of $x_{t+aM/m_A+bM/m_B+cM/m_C}$.
All entries are distinct. At every transition Walsh (9) gives
$$
             X(a,b,c)=U(a)+\sigma(a)(V(b)+W(c)).                 \tag{1}
$$
The sign is fixed throughout, either $1$ or $\pm(-1)^a$ with $m_A$
even. A $B$ run uses only bits depending on $a,b$ and the dependence
on $a$ is through $\sigma(a)$ alone. The corresponding statement
holds for $C$. An $A$ run uses only $a$. Each run includes its
trailing constant dates. Its odd count $r$ is common to all entries.
Since some date varies, $1\le r<\ell$ for its length $\ell$.

For a $B$ pair fix two different levels, keeping $a,c$ fixed.
Take the corresponding difference $d$ of heights. Define $C$ pairs
similarly. Use only $A$ pairs of equal sign, keeping $b,c$ fixed.
Across every run outside the selected axis the two paths have identical
bits, so $d$ is multiplied by the positive number $3^r/2^\ell$.
For each included axis at least one such pair exists. In particular
if the sign is nonconstant and $m_A>2$, each sign class has size
$m_A/2>1$.

Translation by $L$ advances each axis by a generator $s_i$ of its
cyclic group. Indeed $s_i(P/m_i)\equiv1\pmod{m_i}$ by the Chinese
remainder theorem. Suppose no $B$ pair reverses at any run boundary
during this block. Then by (1) the permutation $b\mapsto b+s_B$
preserves the strict ordering of the distinct $V(b)$ if the sign is
constant. This would make it the identity. For a nonconstant sign
it reverses that order since $s_A$ is odd. Its square would then
be the identity, impossible since $m_B$ is odd and exceeds one.
This proves existence for $B$, and the argument for $C$ is identical.

For $A$ with constant sign use the ordering of the distinct $U(a)$.
With a nonconstant sign, failure of all equal-sign pairs to reverse
would make translation preserve the within-class orders of $U$
as it exchanges the two classes. Its square would preserve each order
and would have to fix every level, impossible for $m_A>2$.
Thus each included axis has a reversing pair on one of its own runs.

## 3. The two neighboring gaps

Consider a reversing run of length $\ell$ with $r$ odd departures
and $z=\ell-r$ even departures. Let $R$ count the odd departures
strictly between the preceding run of this axis and this run. Let
$G$ be the total length strictly between this run and the following
run of this axis. Read cyclically, allowing the adjacent copies of
the block. Since different runs are maximal, $R\ge1$ and $G\ge2$.
Exact propagation of the integer differences gives
$3^R\mid d_{\rm in}$ and $2^G\mid d_{\rm out}$.

For a word with odd positions $0\le t_1<\cdots<t_r<\ell$ put
$F=\sum_{j=1}^r 3^{r-j}2^{t_j}$. Its endpoint satisfies
$2^\ell x'=3^r x+F$. The first and last possible choices of all
odd positions give the extremes $3^r-2^r$ and $2^z(3^r-2^r)$.
Subtract the two endpoint equations. Opposite signs give
$$
 \boxed{\quad 3^{r+R}+2^{\ell+G}
 \ \le\ 3^r |d_{\rm in}|+2^\ell |d_{\rm out}|
 \ =\ |\Delta F|\ \le\ (3^r-2^r)(2^z-1).\quad}                   \tag{2}
$$
Consequently $z>(\log_2 3)R$ and $(\log_2 3-1)r>G$.
If this is the only run of its axis per block, $G=L-\ell$,
giving $\ell>L/\log_2 3>L/2$. Two such axes cannot fit.

In fact $z\ge3$, because $2^z-1$ must exceed $3^R\ge3$.
Also $r\ge4$, because $(3/2)^r-1$ must exceed $2^G\ge4$.
For $\ell\le8$ this leaves only $(r,z)=(4,3),(4,4),(5,3)$.
In those cases the upper bounds in (2) are $455,975,1477$,
respectively, below the lower bounds $755,1267,1753$.
For $\ell=9$ only $r=5,6$ pass (2) at $R=1,G=2$.
These last two are local possibilities for the inequality only.

## 4. A sum over all runs

For run $i$ set
$$
 w_i=\frac{(3^{r_i}-2^{r_i})(2^{z_i}-1)}{3^{r_i}2^{\ell_i}}
     =\big(2^{-r_i}-3^{-r_i}\big)(1-2^{-z_i}).
$$
For an inactive included axis $D$, let $R_D(i)$ count the odd
departures since the preceding $D$ run, excluding run $i$, and
$G_D(i)$ the length until the next $D$ run, again excluding run $i$.
Every allowed $D$ difference at entry to $i$ is divisible by
$3^{R_D(i)}2^{\ell_i+G_D(i)}$ by the common bits in the whole gap.
Write $f_D(i)=3^{-R_D(i)}2^{-G_D(i)}$.

For any two included axes, denoted $B,C$ for this paragraph, we claim
$$
             \sum_{i:B} w_i f_C(i)+\sum_{i:C}w_i f_B(i)\ \ge\ 4.   \tag{3}
$$
Fix one allowed pair on each axis and track the two signed differences
$d_B,d_C$ at run boundaries. They can be taken on different entries
of the same table. Divide out the cumulative product of the positive
run multipliers $3^{r_i}/2^{\ell_i}$ and interpolate the resulting
coordinates linearly across each run. During a $B$ run only the first
coordinate moves. Its displacement relative to the absolute second
coordinate is
$$
             \frac{|\Delta F|}{3^{r_i}|d_{C,\rm in}|}
                       \ \le\ w_i f_C(i).                         \tag{4}
$$
There is the symmetric estimate on a $C$ run. Both coordinates
stay fixed on all other runs. The interpolated path never meets the
origin because at least one coordinate stays constant and nonzero.

For $s\ge0$ define $J(s)=s$ for $s\le1$ and $J(s)=2-1/s$ for
$s\ge1$, with $J(\infty)=2$. This is 1-Lipschitz on finite
arguments and $J(s)+J(1/s)=2$ with the endpoint conventions.
Apply it to the ratio of the absolute first and second coordinates.
By (4) its change on any fraction of a $B$ run is at most that
fraction times $w_i f_C(i)$. On a $C$ run use the reciprocal ratio.
Thus from a zero of the first coordinate to a zero of the second
the sum of these fractional costs is at least two.

Choose a reversing $B$ pair and a reversing $C$ pair in one block.
Their interpolated zeros occur on different runs. On the arc between
the zeros use these two pairs. On the complementary arc use the same
pair for the later zero and the translated pair for the earlier zero
one block later. Explicitly subtract $(s_A,s_B,s_C)$ from both
entries of that earlier pair. This preserves the allowed pair type
and reproduces the same endpoint differences one block later, hence
the same fractional zero. Both costs are bounded by the same
$L$-periodic weights, independent of the pairs chosen. Adding the
two arc bounds proves (3).

## 5. Counting even departures

For every $r\ge1$ we have $2^{-r}-3^{-r}\le1/6$ by subtracting
successive terms. Also $1-2^{-z}\le z/2$ for positive integers $z$.
Thus $w_i\le z_i/12$. On every reversing run we have $z_i\ge3$
and $r_i\ge4$, so $z_i/12-w_i\ge3/16$.

With two included axes, (3) and $f_D(i)\le1$ yield
$Z\ge12(4+2\cdot3/16)=52.5$.
With three included axes sum (3) over the three pairs.
For a run of one axis, let $D,E$ be the other axes. If the previous
and next runs have the same axis, the other axis has at least one
intervening odd departure before this run and two intervening steps
afterwards. Hence $f_D(i)+f_E(i)\le 1+1/12$. If those neighbors
have different axes the sum is at most $1/3+1/4$. It follows that
$$
       12\le(13/12)\sum_i w_i,\qquad
       Z\ge12(144/13+3\cdot3/16)=7263/52>139 .
$$
Finally $2^M=\prod_{u_t=1}(3+1/x_t)<4^n$ since the period has at
least three prime factors and the positive cycle is primitive.
Thus $L>2Z$, giving the stated integer bounds.

[check_reversal.py](check_reversal.py) exercises the intercept extrema,
the local threshold, the ordering argument, and the fractional variation
bound. It provides finite tests only. Longer blocks with repeated
reversals remain an open case.
