# A reverse conditional entropy obstruction on the odd gaps

**Explore · PROPOSED · written proof for review.** We use the
finite-place Subspace Theorem in the block separation step, as
in [PR 264, Channel §§3–5](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/cycle-pressure/Channel.md).
For the application to growing cycles we state separately the
Diophantine input that puts them above the required count threshold.

[PR 266, Adjacent](https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Adjacent.md)
already obtains an exponent $.4989$ for prescribed adjacent pairs
on a sufficiently long fixed multiple of the height scale. Here
we obtain exponent $.4969$ on **two** height scales, allow arbitrary
opposite-parity pairs chosen using the upcoming gaps, and bound the
uncertainty in a gap **after its parity and a positive multiple of
the height scale of future gaps are known**. The latter observation
does not follow just from positive entropy of the pair indices.

The key is to let a trit convolution increase an $L^p$ norm by
a small amount. Keeping that loss permits a larger separation
between the input and output exponents. Only the **parity** of a
fresh gap enters a fresh trit, so the remaining information in the
gap can use its actual conditional law. We account for that
information explicitly.

## 1. Statements

Use binary logs, $\gamma=\log 3$, $n=\lceil\log_3 M\rceil$,
and the ordinary positive odd trajectory
$$
       2^{g_i} x_{i+1}=3x_i+1,\qquad \pi_i=g_i\bmod2.
$$
Let $M\to\infty$ and assume
$$
                   M\le x_i\le M^{1+o(1)}\qquad(0\le i\le2n) .  \tag{43}
$$
The upper bound is uniform. There is no common orbit hypothesis.

**Count.** At each date $i<2n$ prescribe a pair of positive
integer gaps of opposite parity. The pair may depend arbitrarily
on $i,M$ and the next $r=r(M)=o(n)$ gaps, using just the available
ones at the end. Use the same rules for all starts. Allow $o(n)$
failures per start, in arbitrary locations. Then, eventually,
$$
              \#\{x_0\text{ satisfying these tests}\}\le M^{.4969}.
                                                                    \tag{44}
$$
In particular this applies to $g_i\in\{1,2\}$ away from rare
exceptions. A fixed horizon $\lceil(11/7+\epsilon)n\rceil$
with $\epsilon>0$ small also suffices in place of $2n$.

**Entropy.** Take a probability law of starts satisfying (43).
Assume its gap windows are stationary on the available range
and
$$
                   H(x_0)\ge(1/2-o(1))\log M .
$$
For **every** $r=o(n)$, one has
$$
       \liminf H(g_0\mid\pi_0,g_1,\ldots,g_r)>.0035 .             \tag{45}
$$
In particular a small fixed $c>0$ exists for which the same lower
bound $.0035$ holds eventually with $r=\lfloor c n\rfloor$.
Otherwise choose counterexamples for $c$ tending to zero and use
(45) on the resulting sequence. The constants are not asserted
to be effective. Uniform sampling on a primitive cycle with
odd minimum $M$, odd maximum $M^{1+o(1)}$ and odd period
$K\ge M^{1/2-o(1)}$ fits the assumptions.

**Cycle qualification.** To get the period hypothesis just from
growing cycles of the specified height ratio, it suffices to assume
$\|K\gamma\|\ge K^{-1-o(1)}$, as used in
[PR 264, Cubes §5](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Cubes.md).
Indeed $0<\sum g_i-K\gamma=\sum\log(1+1/(3x_i))\ll K/M$
over one lap. The arithmetic counting and entropy statements
above do not use this extra input. No bound on the height ratio
of every cycle, or on all escapes, is deduced.

## 2. A three-entry norm inequality with a loss

Set
$$
 b=10/7,\quad q=10/3,\quad a=b/q=3/7,\quad
 \lambda=1-a=4/7,\quad C=203/200 .
$$
On three points with uniform probability measure, let $P$ take
a vector to the three pairwise means. We have
$$
                       \|Pf\|_q\le C\|f\|_b .                   \tag{46}
$$
Here is a finite certificate. Take absolute values and normalize
the maximum to one. On the grid with spacing $1/K_0$, $K_0=256$,
the smaller constant $10141/10000$ suffices by the integer checks
in [check_trit_norm.py](check_trit_norm.py). After permuting
and using homogeneity the vector is $(K_0,i,j)$ with
$K_0\ge i\ge j\ge0$. The tenth power of the norm ratio is
$$
 \frac{3^4\big((K_0+i)^q+(K_0+j)^q+(i+j)^q\big)^3}
 {2^{10}(K_0^b+i^b+j^b)^7}.
$$
The script takes upper integer bounds for the numerator powers
and lower bounds for the denominator powers after scaling by
$2^{24}$. It checks all $33153$ cases by cross multiplication.

For interpolation, round each entry to adjacent grid values
with its original mean, obtaining a random vector $V$.
For $u,v\ge0$,
$$
 v^b-u^b-bu^{b-1}(v-u)\le |v-u|^b
$$
by integrating the Hölder estimate on $t^{b-1}$.
At most two entries change. Thus
$$
 \|Pf\|_q\le\mathbb E\|PV\|_q
    \le(10141/10000)(\mathbb E\|V\|_b^b)^{1/b}
    \le(10141/10000)(1+2K_0^{-b})^{1/b}\|f\|_b.
$$
Use $K_0^{10}>2700^7$ to obtain (46).

For a uniform reference trit law $u$ write $D$ for relative
entropy in bits. Let $U,W$ be arbitrary dependent variables,
$U$ one trit, and choose a reference $Q$ on $W$ such that
$Z(W)$ is uniform on two different trits. Then
$$
 D(U-Z(W)\Vert u)\le
        aD(U\Vert u)+b\mathbb E D(W\mid U\Vert Q)+b\log C.     \tag{47}
$$
Indeed for a real function $f$ apply the entropy variational
bound first at fixed $U$, with test $f(U-Z)/b$ under $Q$.
The remaining term $b\mathbb E\log P(2^{f/b})(U)$ is at most
$$
      aD(U\Vert u)+a\log\mathbb E_u(P(2^{f/b}))^{b/a}
       \le aD(U\Vert u)+b\log C+\log\mathbb E_u2^f
$$
by (46). Translation or permutation of the trits preserves
the bound. Take the supremum after subtracting the last term.

## 3. Preparing the variable gaps

Uniformly on any subinterval of the available dates,
$$
                G_{s:t}=\sum_{s\le i<t}g_i
                         =\gamma(t-s)+o(n)                       \tag{48}
$$
by telescoping and (43). For a block $[s,t)$ of $m=t-s$
gaps its integer offset is
$$
      Z=\sum_{i=s}^{t-1}3^{t-1-i}2^{G_{s:i}},
             \qquad 2^{G_{s:t}}x_t=3^m x_s+Z .
$$
In particular $0<Z\le3^m2^{o(n)}$ by (48).

Fix $\lambda<\tau<1$. Split the first $n$ gaps into a fixed
large number $J$ of nearly equal blocks. Record their totals
as $S$. The cost $H(S)$ is $O_J(\log n)$ by (48). Put
$W=(g_0,\ldots,g_{n-1})$. Even without assuming distinct
terminal states,
$$
                     H(W\mid S)\ge H(x_0)-o(n).                   \tag{49}
$$
Indeed $W$ determines $x_n\bmod 3^n$, which by (43) leaves
$2^{o(n)}$ possibilities, and each $x_n$ then gives one $x_0$.

For positions with a full context define
$$
       r_i=H(g_i\mid\pi_i,g_{i+1},\ldots,g_{i+r}).
$$
In any estimate involving the last $r$ positions of a block
we may instead use $H(g_i)$ at those positions, with total
cost $o(n)$ across all $J$ blocks. There are $o(n)$ such
positions and $\sum_i\mathbb E g_i=O(n)$. For a set of
$d=o(n)$ positions the entropy sum is $O(d\log(2+n/d))$
by comparison with geometric laws of the corresponding
means, then Jensen. The same convention applies to incomplete
contexts at the end of the full experiment.

Conditional on each $S$, use as reference a product over
blocks. Within a block read chronologically backwards. At each
letter choose parity uniformly, then draw the gap according to
its **actual** conditional distribution given $S$, that parity
and the letters already read in this block. On null conditions
use any positive gap of that parity. This defines a reference
$Q$ without requiring the sampled totals to equal $S$.
The true law has finite divergence from it. The cross entropy
at each letter is one plus the actual conditional entropy
after the parity. Thus with $R_1=\sum_{i<n} r_i$,
$$
   \mathbb E_S D(W\mid S\Vert Q)
       \le n+R_1-H(x_0)+o(n).                                   \tag{50}
$$

For the trit calculation in a block of fixed recorded total
$G=G_{s:t}$, write $w_1,\ldots,w_m$ for its gaps in reverse.
Modulo $3^m$ the actual offset is
$$
       Z\equiv 2^G\sum_{j=1}^m 3^{j-1}
                              2^{-w_1-\cdots-w_j}.
$$
Use this formula with **the same fixed $G$** on every reference
word. Given the earlier letters, the only new contribution at the
next trit is a known unit times $2^{-w_j}$ modulo three. It is a
fair two-point choice under the reference. For any trit vector
$U$ of length $m$ with arbitrary dependence on the actual
block $W_0$, one gets
$$
 D([U-Z]_{3^m}\Vert u_m)
   \le aD(U\Vert u_m)+b\mathbb E D(W_0\mid U\Vert Q_0)
                                             +mb\log C,          \tag{51}
$$
where $u_m$ is uniform and $Q_0$ the block reference.
Apply (47) successively in order of increasing trit, conditioning
on earlier trits of $U$ and earlier letters. These data fix the
lower output digits and the translation at the new digit.
Their conditional divergences bound the output divergence above.
With unit weights the two sums on the right form the joint
divergence from $u_m\times Q_0$ by the interleaved chain rule.
The part from $U$ is at least $D(U\Vert u_m)$ and has the
smaller coefficient $a<b$. This proves (51), also for any
conditional input law with the same reference.

## 4. The observation under replacement

Write $D$ temporarily for the offset of the first $n$ gaps.
For integer $N$ define
$$
   f(N)=[[2^{-G_{0:n}}N]_{3^n}]_{2^t},\qquad
     t=\lfloor\tau\gamma n\rfloor
$$
using least nonnegative residues. Fix $S$ throughout this
step. The offset has the form $T+vZ$ for the current block,
with $v$ fixed by the totals and $T$ determined by the other
data $V$. This remains true after replacing any earlier
processed blocks. Let $U$ be a fresh independent uniform
integer on $[0,3^m)$ and set
$$
                       F=f(T+vU),\qquad B=[U-Z]_{3^m}.
$$
Given $B$ and $f(T+vZ)$ one recovers $F$ at cost $o(n)$.
Indeed the lift of $U-Z$ costs $o(n)$ by the integer offset
bound for the actual block. Knowing the lift makes the inner
translation known up to a wrap, for which one bit suffices.
As $B$ is uniform, applying (51) conditionally on $F$ gives
$$
 \begin{aligned}
 H(f(T+vZ))&\ge H(F\mid B)-o(n)\\
 &\ge(1-a)H(F)+aH(F\mid U)
      -b\mathbb E D(W_0\mid V\Vert Q_0)-mb\log C-o(n)\\
 &\ge\lambda H(f(T+vU))+(1-\lambda)H(f(T))
      -b\mathbb E D(W_0\mid V\Vert Q_0)-mb\log C-o(n).
 \end{aligned}
$$
Here $U$ is fresh so $I(W_0;U,F)\le I(W_0;V)$. For the last
line undo the known inner translation at cost one wrap bit.

Iterate with activation probability $\lambda$ in each block,
replacing the offset by a fresh $U$ if active and by zero
otherwise. At each step the unprocessed choices have their
original marginal and are independent of the fresh data.
The conditional deficits sum to exactly the joint divergence
from the product reference, in reverse chain-rule order.
The accumulated loss from (46) is $nb\log C$.

For any $\eta>0$ with $\lambda+\eta<\tau$, an active length
in $[(\lambda-\eta)n,(\lambda+\eta)n]$ has probability at
least $1-O(1/(J\eta^2))-o(1)$. For each such list, the new
observation is injective on the independent active digits
for sufficiently large $n$ with $J$ fixed. This is precisely
the step in [Channel §5](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/cycle-pressure/Channel.md)
using the finite-place Subspace Theorem. To check applicability,
read the blocks from the right, with cumulative lengths
$s_j$ and cumulative totals $C_j$. Each term in the inner
residue is $3^{s_{j-1}}2^{-C_j}U_j$ with
$0\le U_j<3^{s_j-s_{j-1}}$. By (48),
$C_j=\gamma s_j+o(n)$, so every real summand is $2^{o(n)}$.
These are exactly the facts used in the separation argument.
Alternatively replace the individual exponents of each block
by any balanced list of ones and twos with its recorded total.
For fixed $J$ this is possible for large $n$ by (48).
Distribute the twos by rounding their cumulative proportions
down. This preserves all the displayed coefficients and satisfies
Channel's interval hypothesis uniformly, including at block joins.

Combining (50) and the activation argument, and averaging over
$S$, gives in the limit $n\to\infty$, $J\to\infty$,
$\eta\downarrow0$ in that order,
$$
 H(f(D)\mid S)\ge\lambda\gamma n
            -b(n+R_1-H(x_0))-nb\log C-o(n).                     \tag{52}
$$
Precisely, with $J,\eta$ fixed add a loss
$O((\eta+1/(J\eta^2))n)$ before taking limits.

## 5. The opposite side and the constants

The next $\lceil\tau n\rceil$ gaps determine $x_n$ modulo
$2^{t-o(n)}$ by the forward affine equation and (48), at
cost $o(n)$ to fill any remaining bits. Since
$x_n\bmod3^n$ is the inner residue for $f(D)$ and
$\lfloor x_n/3^n\rfloor$ costs $o(n)$, these data recover
$f(D)$. By reading the future word backwards, revealing
a parity bit and then using the conditional entropy of the gap given the
parity and the letters already read,
$$
         H(f(D)\mid S)\le\tau n+R_2+o(n),\qquad
                 R_2=\sum_{n\le i<n+\lceil\tau n\rceil}r_i.
$$
Together with (52) this gives, for each fixed $\tau>\lambda$,
$$
  \frac{H(x_0)}n
  \le 1+\log C-\frac{\lambda\gamma-\tau}{b}
                +\frac{R_1}n+\frac{R_2}{bn}+o(1).               \tag{53}
$$

For (44) take the uniform law on the prescribed starts. Both
entropy sums are $o(n)$. Indeed, encode all failed positions
and the gaps there, after which the remaining gaps are known
from their parity and prescribed pair given the next $r$ gaps.
In detail, the sum of the marginal entropies of the failure
flags is $o(n)$ by concavity. With $p_i$ the failure probability
at date $i$, the sum of $p_i H(g_i\mid\text{failure at }i)$
is $O(d\log(2+n/d))$ with $d=\sum_i p_i=o(n)$ by the same
geometric bound as above. Let $\tau\downarrow\lambda$.

For (45) the sums divided by their lengths equal the common
conditional entropy up to $o(1)$ by stationarity and the
boundary estimate. Again send $\tau\downarrow\lambda$.
With $\lambda/b=2/5$, the integer certificate checks
$$
 \frac{1+\log C-(2/5)(\gamma-1)}{\gamma}<.4969,\qquad
 \frac{\gamma/2-1-\log C+(2/5)(\gamma-1)}{1+2/5}>.0035.
$$
These establish the two assertions.

The remaining possibility is substantial uncertainty in the
gap beyond its parity even after the upcoming gaps are known.
The argument here does not preclude that behavior in a
positive integer cycle. Its count applies to diameter
$M^{1+o(1)}$, and the height hypothesis cannot simply be
removed.
