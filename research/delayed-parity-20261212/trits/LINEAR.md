# Fractional lift sums with an unknown starting frequency

**PROPOSED written theorem.** We strengthen [CLOCKS](CLOCKS.md)
to include a sum over every nonzero frequency of an odd
modulus R. The modulus can grow exponentially. The quantitative
bound applies at the original starting phase too. Applications
to biased exact counts are in [SOURCES](SOURCES.md).

We use the hypotheses and analytical inputs of CLOCKS,
particularly [PR 231, GAPS][G], [CUTS][U] and [PRESSURE][P].
The proof at $q=1$ uses the endpoint argument of
[TWO_LISTS §2](../renewal/TWO_LISTS.md). The target rate as
a function of the modulus is suggested by
[PROGRESSIONS (4)](../local/PROGRESSIONS.md), which already
gives the corresponding sum norm conclusion at the fair
bias, with additional marks. See also the prior rates
discussed in its §5.

## 1. Statement

Use the notation of [CLOCKS §1](CLOCKS.md). Thus $M=2^L$
is fixed, the independent clocks have law $\pi$, and
$Q_t=3^{r_t}$ for the clock's grade $0\le r_t\le L$.
The grades are nonconstant, and
$\bar b=\mathbb E\log(M/Q)>0$. We use the same digit lists
of size $d_t$ with distinct residues modulo M, squared Fourier
masks $w_t=f_t s_t$, and dyadic test for at least one of
the $s_t$. Let $R\ge1$ be odd. For a clock string
$t_0,\ldots,t_{n-1}$ consider the lifts
$$
   Q_{t_i}x_{i+1}=M x_i+a_i,\quad a_i\in\mathbb Z,\quad
                  -1/2<x_i\le1/2
$$
with the same half-open interval also at n. There are two
starting conventions.

* When $R=1$, use $x_0=0$ and require $a_0\ne0$.
* When $R>1$, sum over all **nonzero** phases of denominator
  dividing R with no condition on $a_0$.

Use the **sum**, without dividing by R,
$$
              Z_n(R)=\sum_{\rm lifts}
                            \prod_{i<n}w_{t_i}(x_{i+1}).
$$
Fix $1\le q<\infty$ with $\mathbb E(Q/d)^{1/q}<1$.
For some $c,\delta>0$, writing $J_0=1+\log R$,
$$
 \boxed{\displaystyle
       \mathbb E\,Z_n(R)^{1/q}
           \ll\exp\big(-c(\log n)\log(n/J_0)\big)
                         \qquad(J_0\le\delta n).}                 \tag{1}
$$
The assertion is uniform on compact subsets of strictly
positive clock laws satisfying the hypotheses, with all
other clock data fixed. The constants need not be effective.
We use the Subspace Theorem and irrationality-type inputs
in the cited arguments.

Here are the two main steps. With high probability, any
sufficiently long multiplicative interval of dates determines
$x_0$ from its jumps and cumulative grades at the jumps.
One can charge the entropy of this initial information to
each of many disjoint intervals. Meanwhile the exit from
a long run with no jumps costs at least a multiple of
$\log n$ on each such interval, counting both jumps and
the cost of changing the clock law.

## 2. Entropies

We allow any joint law of clocks and legal lifts. Put
$$
    u_i=\sum_{j<i} r_{t_j},\qquad P_i=3^{u_i},\qquad
                         Y_i=R P_i x_i.
$$
Then $Y_i$ is integral and
$$
               Y_{i+1}=M Y_i+R P_i a_i .                        \tag{2}
$$
For $R>1$ the $Y_i$ stay nonzero modulo R since
$Y_i\equiv M^iY_0\bmod R$. For $R=1$ the requirement at
zero similarly forces $Y_i\ne0$ for $i>0$, by reduction
modulo $Q_{t_0}$. The depths
$D_i=1+\log(1/|x_i|)$ thus satisfy
$$
              D_i\le J_0+iL\log3
$$
where defined.

A jump is a date $i<n$ with $a_i\ne0$. Let B be the
expected number of jumps and $D_n^{\rm cl}$ the relative
entropy of the clock string with respect to $\pi^n$. At
each date, condition on $x_0$ and the strictly preceding
clocks and labels. Let $p_i$ be the resulting conditional
clock law, and let $H_i$ be the conditional entropy of
$a_i$ after also receiving $t_i$. Write
$K=\sum_{i<n}\mathbb E D(p_i\Vert\pi)$, so
$D_n^{\rm cl}\le K$. The finite variational formula,
conditioning first on the clocks, gives
$$
 \begin{aligned}
 q\log\mathbb E Z_n(R)^{1/q}
      &=\sup F,\qquad
 F=H(x_0,a\mid t)+\mathbb E\sum_{i<n}\log w_{t_i}(x_{i+1})
                                          -qD_n^{\rm cl}\\
      &=H(x_0)+\sum_{i<n}\mathbb E H_i-K
             +\mathbb E\sum_{i<n}\log w_{t_i}(x_{i+1})
                                          -(q-1)D_n^{\rm cl}.
 \end{aligned}                                                     \tag{3}
$$
The second equality for F is the causal chain rule, ordering
$x_0$ first, then at each date clock before label. If there
are no paths of positive weight the estimate is immediate.

We use [GAPS (3),(11)][G], with h denoting lengths of
zero-label runs, including the first and last:
$$
      \mathbb E\sum\log(1+h)\ll B+K+\log n,\qquad
      \sum_{i<n}\mathbb E H_i\le C B+\tfrac12K+C\log n.           \tag{4}
$$
Here and below $n\ge2$. Also the uniform tails in GAPS
(4),(12) and the bound (13) there hold whenever their
hypotheses do. We explain extension to the starting convention
for $R>1$. Use as reference the given initial law, fresh
clocks of law $\pi$ at each step and the same label kernels
conditioned on past, starting phase and current clock.
On unused histories take any legal kernels. The relative
entropy is K. All depths are $O(n)$ since $J_0\le n$.
In GAPS §3 the bound on depth immediately following an
early jump uses only the lift relation and $x_i$ being
small at that jump. The same bound holds at date zero.
Include all jump dates in the integrations of that section
and in the depth charges of (2),(4) there. The part extending
past n still costs $O(\log n)$ since the depths are $O(n)$.
In §6 start scanning at zero, allowing one more entrance
in §2's disjoint interval estimates. Each entrance phase
is known before the next clock. The arguments of §§4–5
are conditional on just such an entrance and apply unchanged.
Finally the depth telescope and entropy code of §7 may start
at zero. These are the only changes to (4) and the indicated
tail estimates.

## 3. Repeated encoding of the initial phase

Take a sufficiently large fixed integer D and use disjoint
intervals $[a,b)$ where
$$
  a=a_*D^i,\qquad b=Da\le n,\qquad
  a_*=\lceil\max(\sqrt n,J_0)\rceil,\qquad i=0,1,\ldots .
$$
Let s be their number. For sufficiently small $\delta$,
$s\asymp\log(n/J_0)$ in the range of (1), and s can be
forced above any fixed constant by shrinking $\delta$.

For $R>1$ we claim
$$
                H(x_0)\ll (B+K)/s+\log n .                      \tag{5}
$$
This holds trivially for $R=1$. For a single interval use the
success condition $R P_b<M^{b-a}$. On success (2) gives
$$
       \left|Y_a+ R\sum_{a\le i<b}a_i P_i M^{a-1-i}\right|
                            \le R P_b/(2M^{b-a})<1/2.
$$
Thus $Y_a$ is determined by rounding a rational number.
Reduce modulo R and invert $M^a$ to get $Y_0$ and hence
$x_0$. The data required are just the jump locations,
labels at jumps and $u_i$ at jumps in this interval.
The locations and cumulative grades can be given by their
successive increments. Each grade increment is at most L
times the corresponding distance. Use a self-delimiting
code for positive integers of cost $O(1+\log(1+h))$ at h,
for example unary binary length followed by the bits.
The number of jumps and first location and grade each
cost $O(\log n)$, and the jump labels use a bounded alphabet.
Thus summing the costs on successes over all intervals gives
expected cost $O(B+K+s\log n)$ by (4).

Give a flag in each interval and on failure supply $Y_0$
itself at cost $O(J_0)$. Under the product clocks failure
has probability $O(e^{-c b})$, since
$\log R+a\log M\le a(1+\log M)<\bar b b/2$
on taking D large. By the two-outcome relative entropy
inequality, failure under the actual law has probability
$O((D_n^{\rm cl}+1)/b)$. These additional expected costs
total $O(s+K)$ since $\sum J_0/b=O(1)$.
Each interval's code suffices by itself to recover $x_0$.
Its expected length in nats therefore bounds the same
$H(x_0)$. Summing these inequalities proves (5).

## 4. A lower cost on every interval

We claim
$$
                            B+K\gg s\log n.                       \tag{6}
$$
Increase D in the definition of the intervals if necessary.
Use the reference law of §2. Conditional on any legal
entrance history at a, we will show
$$
 \Pr_{\rm ref}\big(\text{fewer than }\epsilon_0\log n
                   \text{ jumps in }[a,b)\mid\text{history}\big)
                                  \ll n^{-c_0}                   \tag{7}
$$
for some fixed $\epsilon_0,c_0>0$. Fresh clocks are important
here even though the label laws are unrestricted. The
conditional entropy cost on $[a,b)$ under the actual law
relative to this reference is the expected sum of its causal
clock divergences. Therefore if the event in (7) has actual
probability at least $1/2$ the interval contributes $\gg\log n$
to K by the two-outcome inequality, averaging the conditional
bound. Otherwise it contributes $\gg\log n$ to B. Disjointness
proves (6).

To prove (7), require the total log drift
$\sum\log(M/Q_{t_i})$ to be at least $\bar b/2$ times the
length on **every** subinterval of $[a,b)$ of length at
least $C\log n$. This fails under the reference clocks with
probability $O(n^{-2})$ for large C, by concentration and
a union bound. Suppose there are fewer than
$\epsilon_0\log n$ jumps. There is a zero-label run of
length at least $n^{1/3}$ beginning in $[a,2a)$, by the
pigeonhole principle since $a\ge\sqrt n$. Here we count
a run already in progress at a as beginning there.
At its entrance date e the depth $R'=D_e$ is $O(a)$ by
the denominator bound. On any regular zero run of length
t, depth falls by at least $\bar b t/2$. Thus by taking
D large the run must end in a jump at some $i<b-a$, with
$$
                c n^{1/3}\le R'\le C' a .
$$

Here are the exit estimates used to handle this jump.
Choose the constants $\lambda>0$ and
$0<\alpha<\alpha'<\alpha''<\tau<1/4$ of [GAPS §§4–5][G],
where $\tau$ is denoted by $\delta$ there. At any adapted
entrance with such $R'$, the following conditional bounds
hold under the reference law.

* In the case $D_i\le\lambda\log R'$, except with probability
  $O((R')^{-c})$ the $\lceil\log R'\rceil$ steps starting
  at i contain $\gg\log R'$ jumps, provided these steps are
  observed. This is GAPS §5.
* In the case $\lambda\log R'<D_i\le(R')^\alpha$, except
  with probability $O((R')^{-c})$ one has
  $$
    |M^u x_i-k|\ge e^{-C_2 u}
       \quad\big((R')^{\alpha''}\le u\le (R')^\tau,\ \
                      k\in\mathbb Z,\ 3^L\nmid k\big)             \tag{8}
  $$
  for all integral u, by GAPS §4.

These estimates apply without conditioning on the event of
a long run or the drift test. They bound the probability
of an exceptional exit of the indicated type, from the
specified entrance. To avoid a union bound over all dates,
scan the entrances at a and immediately after each jump,
through at most $1+\lfloor\epsilon_0\log n\rfloor$ entrances.
They are stopping times before the next clock. At each
one with $R'\ge c n^{1/3}$ give the two exceptional tests
their full conditional probabilities, regardless of the
preceding tests. Summing costs $O(n^{-c_1})$ for some
$c_1>0$. There is room for every required continuation
from the long run of interest since $i<b-a$.

We finish the deterministic check outside the exceptional
events. The first case already forces $\gg\log n$ jumps.
In the second case consider any zero run starting at
$v>i$, up to distance $\lfloor(R')^\tau\rfloor$ after i.
Set $u=\max(v-i,\lceil(R')^{\alpha''}\rceil)$. Its length h
is $O(u)$. Otherwise it is regular and extends beyond $i+u$.
The drift over the part from $i+u$ to $v+h$ is at least
$\bar b h/2-u\log M$, giving
$$
      (Q_{t_i}\cdots Q_{t_{i+u-1}})|x_{i+u}|<e^{-C_2 u}
$$
when $h/u$ is large. Expand the lift relation from i.
Since $|M x_i|$ is tiny and $a_i\ne0$, we have
$0<|a_i|<Q_{t_i}$. The integer part of the expansion is
nonzero modulo $Q_{t_i}$ and hence modulo $3^L$, contrary
to (8). This also bounds a run clipped at the stated distance.
Thus to reach distance $\lfloor(R')^\tau\rfloor$ from i
takes $\gg\log R'$ jumps. Indeed starting with distance
$\lceil(R')^{\alpha''}\rceil$ as a lower cutoff, each zero
run and the next jump can increase the maximum of current
distance and this cutoff by at most a fixed factor.

Finally if $D_i>(R')^\alpha$, [GAPS (7)][G] gives
$D_{i+v}\le C_3 v$ for $1\le v\le c_3(R')^\alpha$.
This bound follows from the same nonzero integer expansion,
with $M^v x_i$ still tiny. A zero run beginning at such a
distance v has length at most $O(v+\log n)$ by the drift
test. The same geometric growth argument, this time with
initial cutoff $C\log n$, requires $\gg\log n$ jumps to
reach distance $\lfloor c_3(R')^\alpha\rfloor$.
This rules out all three cases when $\epsilon_0$ is
sufficiently small and proves (7).

## 5. Strict pressure loss

We claim that for s sufficiently large,
$$
                              F\le-c(B+K).                        \tag{9}
$$
If it fails one can take a sequence with $s\to\infty$ and
$F\ge-o(B+K)$. By (5) and (6),
$H(x_0)+\log n=o(B+K)$. Thus (3) and (4) give $K=O(B)$,
and
$$
                  H(x_0)+\log n=o(B).
$$
We can now apply the proof of [CLOCKS (2)](CLOCKS.md),
including the $q=1$ version in
[TWO_LISTS §2](../renewal/TWO_LISTS.md).

For precision, supply the initial phase and the length of
the initial zero run before all dates, at entropy cost
$o(B)$. The latter run need not be marked, since all its
labels are specified. Cases with no jumps have no items.
In the construction from [CUTS §§2–3][U], every item from
the first jump on is treated as there. Their log gap bound
and the entropy bounds needed in [PRESSURE §§2–3][P] hold
by §2. The first occupied position can be encoded at cost
$O(\log n)$, and every marked piece's initial phase is
known from the supplied phase and the past. The prediction
argument [CUTS §1][U] takes arbitrary common starting
phase. The initial run contributes only nonpositive terms
after supplying its length, and can be dropped from the
upper bound. Giving this information adds $o(B)$ to the
upper bound on the causal clock divergence, by the same
mutual information inequality. Consequently [CLOCKS (3)–(4)](CLOCKS.md)
hold for the jump limit with the same extra clock divergence
term and $\Delta=\lim D_n^{\rm cl}/B$ along a subsequence.
The finite component bound of CLOCKS §3 on retained blocks
uses the same marginal divergence and is unchanged.
The strict losses on all components of CLOCKS §4 now give
the contradiction, proving (9).

For compact uniformity the reference estimates use only
fixed clock data, a positive minimum clock probability,
two distinct grades, and a positive lower drift bound.
For (9) pass to a convergent subsequence and use the limiting
clock law in the component arguments, exactly as in
[TILTED §2](TILTED.md). This proves uniformity. Combining
(3), (6) and (9) proves (1).

[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
