# Reading nearly one input bit per odd state, past the initial binary horizon

**PROPOSED written theorem.** Use the positive shortcut map
$T(x)=x/2$ for even x and $(3x+1)/2$ for odd x. Let X be
uniform on $[N,2N)$ with $N=2^L$, and write
$z_0(X),z_1(X),\ldots$ for its successive odd states, including
the starting integer if odd. Use binary logs. For $0\le d\le L$
read the vector
$$
             H_p(X)=\left(\left(\frac{z_j(X)}p\right)\right)_{0\le j<d}
$$
of Legendre symbols at a **single** prime p. Take p uniform
among primes in $[P,2P]$ with $P=2^{16L^2}$. The prime is public.
In particular we measure discrepancy at each p separately.

Let Y be **any** deterministic observation of X, fixed before
the choice of p. It may change with L. Put
$$
  B(X)=\#\{x\in[N,2N):Y(x)=Y(X)\},
$$
and let $D_p$ be the total variation distance of $(Y,H_p)$
from the law with the **same** Y and d independent fair
signs independent of Y. Zero symbols count as discrepancies.
For any fixed $A>0$ there exists $C=C(A)$ such that with
probability $1-O_A(L^{-A})$ over p we have
$$
 \boxed{\begin{aligned}
   \Pr(\log B<d-C\log^2 L)-O_A(L^{-A})&\le D_p\\
   &\le \Pr(\log B<d+C\log^2 L)+O_A(L^{-A}).
 \end{aligned}}                                                    \tag{1}
$$
Thus a single p works simultaneously for all d and any
specified polynomial number of observations, by increasing A.
It would be false to allow choosing the observation after p,
for example by taking $Y=H_p$.

The first L odd states typically extend to about $2L$
shortcut steps. No word of that length was presumed fair.
[The earlier affine test](README.md) works for a much
smaller prime, with a different number of revealed parities.
Here the main cost is the prime size. The argument combines
[RADICAL](RADICAL.md), including its input from Tao,
with quadratic reciprocity and the classical lower bound
$\#\{p\in[P,2P]\}\gg P/\log P$. Averaging over odd moduli
circumvents any need for a prime number theorem in large
arithmetic progressions. In particular the new proof over
finite polynomial rings is not an assumption.

## 1. Consequences

* With no observation, all but $O_A(\log^2 L)$ of the L
  available bits can be read as jointly fair signs with error
  $O_A(L^{-A})$. Section 5 shows that **some diverging loss
  is necessary**. [RANK](RANK.md) sharpens the statement
  to every diverging loss for convergence in probability.
* Even conditional on the first k shortcut parities, use
  any $d\le L-k-C\log^2 L$, since $B=2^{L-k}$ exactly.
  One may also retain any side observation with at most
  $2^h$ values by decreasing d by $h+O_A(\log L)$.
  Indeed the fraction of inputs in cells smaller than
  $2^{L-k-h}L^{-A}$ is then at most $L^{-A}$.
* One may record the complete trajectory from date
  $n\ge6L$ onwards and its odd count by that date.
  For $d\le L-C\log^2 L$, $D_p\to0$ in probability
  over p, uniformly for all such n. This includes
  the eventual meeting component of X.
* At the critical date take
  $\gamma=\log 3,\ \mu=1-\gamma/2$ and
  $(L-\mu n)/\sqrt L\to t\in\mathbb R$.
  If $Y=(Q_n(X),T^nX)$ or just $T^nX$, and
  $d=L-a\sqrt L+o(\sqrt L)$ for fixed $a>0$, then
  in probability over p,
  $$
       D_p\longrightarrow
             \Pr\left(t+\frac{\gamma}{2\sqrt\mu}G>a\right),
                 \qquad G\sim\mathcal N(0,1).                     \tag{2}
  $$
  Indeed $L-\log B$ is the information of Y, so
  [RECOVERY (2)](../trace/RECOVERY.md) and continuity
  at positive a give (2). Thus taking a gap from L
  much larger than $\sqrt L$ gives independence from
  the whole critical output. The estimate leaves the
  actual marginal distribution of that output unknown.

For the third claim, apply [RADICAL §§1–2](RADICAL.md) with
floor $Y_0=L$. With probability $1-o(1)$ the path hits
$[1,L]$ by date $6L$. In detail, require an upper proportion
$0.51$ of odd steps on every tested block, which costs $o(1)$
by the same binomial tail argument. Before the stopped width
this gives $s_j\le L-(1-0.51\gamma)j+O(\log L)$ by taking
whole blocks and at most one incomplete block, and
$6(1-0.51\gamma)>1$. The date of first passage, grade and
state then take $O(L^3)$ values and determine the output at
$6L$. Discarding the $o(1)$ exceptional mass, the same
cell count proves the claim at $6L$. Every later recorded
output is its deterministic image, so there is no union
over unbounded dates.

## 2. What a square forces at the first selected state

Fix a large accuracy exponent D. Except for $O_D(L^{-D})$
of the starts, the following conditions hold simultaneously
for $0\le j<L$. Write $t_j$ for the shortcut date of $z_j$,
so $Q_{t_j}=j$.
$$
 \begin{gathered}
 t_j\le j/0.44+O_D(\log L),\qquad
         2^{L/10}<z_j<2^{2L},\\
             0\le z_j-3^j2^{-t_j} X\le L^{O_D(1)}.                 \tag{3}
 \end{gathered}
$$
Each $z_j$ is the product of an integer at most
$2^{O_D(\log^2 L)}$ and at most $O_D(\log L)$ distinct primes,
each of valuation one and absent from all $z_i$ with
$j<i<L$.

Here are details. Use [RADICAL](RADICAL.md) with floor
$2^{L/10}$. In its block test also require at least $0.44$
odd proportion, again at the stated cost. Up to the first
hit of the floor, partition from the start into the same
blocks with a possible partial last block of length
$O_D(\log L)$. Thus every such date t has
$t\le Q_t/0.44+O_D(\log L)$. If $Q_t\le L$ this forces
$s_t\ge L-(1/0.44-\gamma)L-O_D(\log L)>L/10$, so the
first hit has $Q_t>L$ by channel support. The same support
and [RADICAL (5)–(6)](RADICAL.md) prove (3).

For the count of prime factors, in a channel of width
$W=2^s$ in RADICAL (1), sum the divisibility tests for
integers $v\le\sqrt{2W}$ coprime to three. After dividing
by the channel binomial weight the sum is at most
$$
       \sum_{v\le\sqrt{2W}}(v^{-1}+3^{m(s)}/W)\ll s .
$$
A state with b distinct prime factors has at least
$2^{b-2}$ such divisors, by pairing complementary divisors
of its radical with three omitted. Hence by
[RADICAL (4)](RADICAL.md) and summation over unit bands,
$b=O_D(\log s)$ at all these dates up to an exceptional
$O_D(L^{-D})$ mass. Here $L/10-4\le s\le 2L$ on the
paths already retained. RADICAL parts 2–3 give the
remaining prime assertion.

Let $\mathcal G$ denote the good starts just specified.
Fix $x\in\mathcal G$ and any nonempty subset
$S\subseteq\{0,\ldots,d-1\}$, and let $j=\min S$.
Then
$$
   \#\left\{x'\in\mathcal G:
       \prod_{i\in S}z_i(x)z_i(x')\text{ is a square}\right\}
                 \le 2^{0.8j+O_D(\log^2 L)} .                    \tag{4}
$$
Indeed every prime retained at $z_j(x')$ must divide
$\prod_{i\in S}z_i(x)$, since it has exponent one at
the first selected state on its own path and zero at
later selected states. The available pool has at most
$2L^2$ primes by (3). Choosing $O_D(\log L)$ of them
and the remaining small part gives at most
$2^{O_D(\log^2 L)}$ candidate integers for $z_j(x')$.
For each candidate and each of $O(L)$ possible dates
$t_j$, (3) places $x'$ in an interval of length at most
$$
             L^{O_D(1)}2^{t_j-\gamma j}
                   \le L^{O_D(1)}2^{0.8j}.
$$
This proves (4). Its exponent is strictly below one,
which will absorb the sum over the possible first indices.

## 3. A quadratic second moment over a public prime

For any complex weights $a_x$ supported on $\mathcal G$
and each nonempty S, set $Z_S(x)=\prod_{i\in S}z_i(x)$.
Then
$$
    \mathbb E_{p}\left|\sum_x a_x
                          \left(\frac{Z_S(x)}p\right)\right|^2
             \le 2^{0.8\min S+O_D(\log^2 L)}\sum_x|a_x|^2 .       \tag{5}
$$
In fact dominate the nonnegative sum over p by the sum
over **all odd integers** $m\in[P,2P]$, using Jacobi symbols,
then divide by the prime count. On expanding the square put
$R=Z_S(x)Z_S(x')\le2^{4L^2}$. If R is a square, bound the
inner sum trivially. Such ordered pairs have degree at most
(4) at each x and each $x'$. The inequality
$2|a_xa_{x'}|\le |a_x|^2+|a_{x'}|^2$ bounds their total cost
by the right side of (5), absorbing the prime-density factor
$O(\log P)$.

For nonsquare R, $\left(\frac Rm\right)$ on odd m,
extended by zero on even m, is periodic with period $8R$
and has zero complete sum. By reciprocity one can sum
over an odd prime factor of odd exponent with m fixed
modulo eight and the other prime powers. When the only
odd exponent is that of two, use the nontrivial character
modulo eight. Hence each remaining pair contributes
$O((\log P)2^{4L^2}/P)$ before its weight. Summing costs
at most a further factor $2^L$ times $\sum_x|a_x|^2$ by
Cauchy–Schwarz. This proves (5).

## 4. Recovering total variation

On any label cell of size b use the weights $1/b$ on
its good starts and zero elsewhere. For good starts all
tested integers are smaller than p, so (5) applies to
the Walsh coefficients exactly. There are $2^{d-j-1}$
nonempty masks with first index j. By
[README (9)](README.md) the expected squared sum norm
of the difference between the pushforward of the good
subprobability in this cell and the uniform sign law
of the same mass is at most
$$
  b^{-1}2^{O_D(\log^2 L)}
          \sum_{j=0}^{d-1} 2^{d-j-1}2^{0.8j}
                          \ll b^{-1}2^{d+O_D(\log^2 L)} .        \tag{6}
$$
The proof also works for any probability law supported
on $\mathcal G$ by replacing $1/b$ by its sum of squared
point masses.

Take $D>A+2$ in §2. For cells with
$\log b\ge d+C\log^2 L$ the right side in (6) is smaller
than any fixed inverse power of L on taking C large.
Average the sum norm over the cells, charge the original
total bad mass just once and use Markov's inequality on
the good comparison. Smaller cells cost at most their
total probability. For the reverse inequality a cell
of size b can supply at most b sign patterns, giving
distance at least $(1-b2^{-d})_+$. This proves (1).

## 5. A fixed loss of bits can fail even with no extra information

For any fixed nonnegative integer h and $d=L-h$, the
distance with trivial Y is bounded below by a positive
constant depending on h, even at the best prime.
Choose $K>2^{h+1}$ fixed. For every odd $y\equiv1\pmod3$
in $[N/4^{K+1},2N/4^{K+1})$ the K odd integers
$$
                 v_a=(4^a y-1)/3,\qquad 1\le a\le K
$$
are positive and below N for large L. Each determines
a unique start in $[N,2N)$ by multiplying by a power
of two, and its next odd state is y. All starts so obtained
are distinct, since their first and second odd states
recover $v_a$ and y. For a fixed y they have at most two
different **nonzero** sign vectors, with the same tail
from the second odd state onwards. Under the comparison
each nonzero pattern is allowed mass $2^h/N$ and patterns
with zeros are allowed no mass. Thus the total excess is
at least $(K-2^{h+1})/N$ per y. This remains a lower bound
when different groups share a pattern, by adding their
masses and charging the allowance only once per pattern.
There are $\gg_h N$ such y. This proves the necessity of
a diverging loss without using any analytic input.
