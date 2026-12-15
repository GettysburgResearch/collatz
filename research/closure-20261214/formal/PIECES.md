# A pressure formula separating branching and individual paths

**PROPOSED written theorem.** Use the legal inverse unit paths of
[BOUNDED](BOUNDED.md), including the hard cap $K\ge6$ on every
gap. Group consecutive gaps into blocks of $b\ge1$ and give each
$u\in\{1,\ldots,K\}^b$ an arbitrary score $\ell(u)$.
Write $G(u)$ for its sum of gaps. All logarithms are natural
unless indicated otherwise.

A linear restriction on every prefix of the word changes the
**largest** partition sum. It does not change the **smallest**
sum on the exponential scale if a diverging sublinear allowance
is given. We compute both. At the critical tilt $p=1/3$
this gives an exact decay rate under a hard cap from every
nonexceptional ordinary unit, with an explicit exception at
$-1$. See §2.

## 1. The two rates

Fix $\beta\le\gamma=\log_2 3$ and $0\le B_N=o(N)$. Restrict
legal words of $N$ blocks from $y\in U=\mathbb Z_3^\times$ by
$$
 S_i=\sum_{j=1}^i\big(G(u_j)-b\beta\big)\ge -B_N
                            \qquad (1\le i\le N).
$$
Write $Z_N^\beta(y)$ for the sum of $\exp(\sum_j\ell(u_j))$
over these words. Define, over probability vectors on blocks,
$$
 \begin{aligned}
  P&=\max_{H(\rho)\ge b\log3}
         \big\{ H(\rho)-b\log3+\mathbb E_\rho\ell\big\},\\
  J&=\max_{\mathbb E_\rho G\ge b\beta}\mathbb E_\rho\ell .
 \end{aligned}
$$
The second optimization is linear. The conclusions are
$$
 \boxed{\begin{aligned}
 \lim_{N\to\infty}N^{-1}\log\sup_y Z_N^\beta(y)&=\max(P,J),\\
 \lim_{N\to\infty}N^{-1}\log\inf_y Z_N^\beta(y)&=P
                                    &&\text{if }B_N\to\infty .
 \end{aligned}}                                                   \tag{1}
$$
If $P>J$, then $P=\log\sum_u e^{\ell(u)}-b\log3$ and the
unique maximizing vector for $P$ is $\rho_*(u)\propto e^{\ell(u)}$.
Indeed every vector with $H(\rho)\ge b\log3$ has
$\mathbb E_\rho G>b\gamma$, by comparison with the product
law on $b$ letters proportional to $2^{-G}$ with this cap.
So equality in the entropy constraint would give at most
$J$. A maximum with slack is the unconstrained Gibbs maximum.

In this strict case, for any fixed finite pattern of consecutive
blocks and any positive tolerance, the total weight of words
whose empirical frequency differs by that tolerance from
the iid $\rho_*$ value is at most
$$
                          \exp\big(N(P-c)\big)                    \tag{2}
$$
for some $c>0$ and all large $N$, uniformly in $y$.
The result also holds for changing $B_N=o(N)$ along
subsequences. The upper proof uses the entropy identity of
[PR 231, ERGODIC (1)][E] and the integer count behind
[TILT §§2–4](../coordinator/TILT.md). We retain the actual
number of choices lost on long excursions, without specifying
any convergence rate for shorter ones.

## 2. The critical tree under a hard cap

Take $b=1$, $a=2/3$, $\ell(g)=(g-1)\log a$, $\beta=\log_2(12/5)$.
Then
$$
       P=\log(1-a^K),\qquad J=(\beta-1)\log a<P
                                                   \quad(K\ge6).
$$
Indeed $\sum_{g=1}^K e^{\ell(g)}=3(1-a^K)$, and
$a^{\beta-1}<1-a^6$. For instance $\beta>5/4$ by fourth
powers and $a^{1/4}<1-a^6$ by another fourth power.
The Gibbs law has entropy greater than $\log3$. One direct
check at $K=6$ uses its mean
$3-6a^6/(1-a^6)>2$, giving entropy
$\log(3(1-a^6))-(\mathbb E g-1)\log a>\log3$.
The entropy increases with $K$ since the new atom is smaller
than all the previous ones after renormalization, or use
the same formula with the increasing mean.

Let $y$ be any ordinary unit, positive or negative, except
$-1$. For $y>0$ the predecessor remains positive and
$I_g y\le 2^g y/3$. For $y=-m$ with $m\ge2$, every predecessor
has magnitude at least two, and
$$
           |I_g y|=(2^g m+1)/3\le 2^g m/(12/5).
$$
Thus all legal words satisfy $S_i\ge-\log_2|y|$.
Taking $B_N\ge\log_2|y|$ gives
$$
 \boxed{\quad
 \sum_{\substack{|w|=N,\ g_i\le K\\w\ \mathrm{legal\ from}\ y}}
       a^{\sum_i(g_i-1)}
                    =(1-a^K)^N\exp(o(N)).\quad}                  \tag{3}
$$
This is uniform for changing ordinary targets as long as
$\log |y|=o(N)$ and $y\ne-1$. Every fixed pattern concentrates
exponentially under the normalized weights at the probabilities
of independent geometric gaps of parameter $1/3$, conditioned
individually to be at most $K$. For $-1$ the all-one word
already contributes one. At $-2$, (3) shows that every fixed
cap gives a summable contribution to the series question of
[ATOMS](../global/ATOMS.md). Removing the cap requires a
uniform estimate in $K$ absent from (3).

## 3. Lower bounds

To obtain $J$, approximate its maximum using vectors with
$\mathbb E G>b\beta$ by mixing with the constant largest block.
Take integer counts converging in proportion to that vector
and order the blocks by decreasing $G$. The prefix restriction
holds with zero allowance for all large $N$. Every such word
is legal somewhere. Choose any terminal unit and apply the
forward affine maps in reverse word order to obtain the root.
The weight of this one word gives the lower bound.

For $P$, choose a positive policy in [BOUNDED §3](BOUNDED.md)
within $\epsilon$ of the optimum. Its mean $G$ is strictly
above $b\beta$ by the entropy inequality in §1. By the uniform
convergence in probability of BOUNDED §2, for some fixed
large $m$, from every root the $m$-block words with positive
total $S_m$ have weight sum at least $\exp(m(P-3\epsilon))$.
Indeed the score minus log probability per block is at least
$P-2\epsilon$ with probability tending to one. Concatenate
these choices and finish a remainder of fewer than $m$ blocks
by arbitrary legal gaps through six. The largest prefix deficit
is bounded in terms of $m,b,\beta$. This proves the uniform
lower bound with diverging $B_N$. For the supremum with zero
allowance, prepend a fixed number of maximum-gap blocks to
supply that buffer. Take any unit at their end and recover
a suitable initial root by the forward affine maps. In both
uses the loss vanishes as $\epsilon$ tends to zero. The upper
bound on the infimum follows on dropping the prefix condition
by BOUNDED (1).

## 4. Cutting at minima

Consider a word of $N$ blocks. Cut off its first portion ending
at a global minimum of $S_i$ including $S_0=0$, choosing the
last minimum. From any such cut before $N$ choose the next cut
at a minimum of the remaining nonempty prefix sums, choosing
the last again. Every later piece has nonnegative final
score $s$ relative to its beginning and all its nonempty
relative prefix scores are at least $s$. The first piece,
if present, has the same latter property and $s\ge-B_N$.

**Piece bound.** For any input trit unit and any length $r$
in blocks, the number of possible pieces with their nonempty
prefix scores at least the final one is $O_{K,b,\beta}((1+r)^2)$.
Indeed choose a positive odd integer representative $z$ of
the required input trits through $br+1$. All legal paths
have positive odd ordinary outputs and are reversals of
ordinary odd-map paths, with gaps equal to their exact
forward valuations. For raw gap totals $T_i$ and $h_i=T_i-\gamma i$,
the final output is
$$
                 2^{h_{br}}z-\tfrac13
                           \sum_{i=1}^{br}2^{h_{br}-h_i}.
$$
For $i$ a block boundary the difference in the exponent is
nonpositive because $\beta\le\gamma$. Between boundaries it
is bounded above by a fixed constant depending only on the
alphabet and $b,\beta$. Hence at fixed total there are
$O(1+r)$ possible integer outputs, each determining all
the gaps by forwarding. There are $O(1+r)$ totals.
This argument uses only a representative at the particular
entrance under consideration.

On each later piece of length $r$ its total score $\sum\ell$
is at most $rJ$ by the empirical single-block distribution.
For the initial piece the bound becomes $rJ+O(B_N)$.
Indeed add $O(B_N)+O(1)$ maximum blocks to compensate the
deficit, or use a fractional count of exactly the amount
required. Thus pieces too long to contribute as part of
a stationary description can be treated individually.


## 5. Keeping all bounded pieces in the limit

For each $N$ choose a root and any nonempty subfamily of retained
words, and give the subfamily probabilities proportional to its
weights. Write $W$ for the random word. The log of its family's
weight sum is $H(W)+\mathbb E\sum\ell$. We argue along any
subsequence approaching the desired upper limit.

Mark the initial piece for removal. For every fixed $r$ pass to a
common subsequence on which the expected fraction of dates in
later pieces of length $r$ has a limit $p_r$. Choose $L_N\to\infty$
sufficiently slowly that the expected fraction in later pieces
of lengths at most $L_N$ tends to
$\theta=\sum_{r\ge1}p_r$. This follows by diagonalizing the
partial sums. In particular the lengths seen at these retained
dates are tight when $\theta>0$. Remove all later pieces longer
than $L_N$.

Record the locations and ends of the removed pieces, calling
this information $R$. There are at most $1+N/L_N$ intervals,
so $H(R)=o(N)$ by the binomial estimate for the two boundary
sets. Apply the chain rule conditional on $R$, taking removed
pieces whole and retained blocks singly, always in chronological
order. Once the prefix is known, the next trit state is known.
By §4 the removed pieces have total conditional entropy
$o(N)$, since
$$
 \sum_{\text{removed }r}\log(2+r)
     \le \log(2+N)+N\sup_{r>L_N}\frac{\log(2+r)}r=o(N).
$$
Their expected score is at most $(1-\theta)NJ+o(N)$.

For $\theta>0$ consider the law seen at a retained date,
summing over all retained dates and dividing by their
expected count. Include the containing piece length and
position at every retained date, using a blank on removed
dates. Pad the underlying word in both directions, continuing
legally beyond the right end, and use blank marks outside.
Take a weak limit along a subsequence. The marks are tight
at the origin by construction and at any fixed offset by the
same estimate after a shift. The total variation discrepancy
from a unit shift is $o(1)$ by telescoping over retained
stretches, since there are $o(N)$ such stretches. The limit
is stationary, with every date assigned to a finite piece.
The rules on positions, lengths and nonnegative total $S$
on each piece pass to the limit, being local when the length
is fixed.

In every ergodic component of this marked limit, the mean
of $G$ is at least $b\beta$. To check this, for each $r$ shift
each position in an $r$-piece back to its start. By stationarity
the contribution of the $r$-pieces to the mean of $G-b\beta$
is the integral of the total increment on a piece times
the indicator of being at its start. This is nonnegative.
Sum over $r$ using bounded increments. Thus the constraint
persists component by component even if there are arbitrarily
long pieces in the limit.

## 6. Charging entropy to the retained dates

Write $\lambda$ for the unmarked stationary block law in §5.
The normalized entropy contribution of the retained dates
is at most
$$
           \theta H_\lambda(A_0\mid A_{j<0},Y_0),               \tag{5}
$$
where $Y_0$ is the trit series of the present and future
gaps. Indeed at finite $N$ the past in the chain rule,
including $R$ and the chosen date, determines the last $k$
blocks and the trit state to any depth $d$. The latter
equals the series of the future since the word is continued
legally. Dropping all conditioning except those $k$ blocks
and $d$ trits only increases entropy. Take the weak limit
on these finite alphabets and then let $k,d$ increase.
This is the argument of [PR 231, MAXIMUM §1][M] applied
after the deletion record.

For an ergodic block law of entropy rate $h$, the conditional
entropy in (5) without $\theta$ equals $(h-b\log3)_+$.
To apply [ERGODIC (1)][E], randomize the phase uniformly
among the $b$ positions to obtain a stationary ergodic raw gap
process of entropy rate $h/b$. Conditioning on the phase
does not alter the entropy of one raw gap given its full
past and trit state. In fact the chain rule on $n$ consecutive
gaps gives $n$ times the one-step difference, by stationarity
and invertible state updates for a known gap, whereas the
phase costs at most $\log b$ in total. Summing the conditional
raw entropies over all phases gives the block conditional
entropy by the same chain rule.

For general $\lambda$ this identity averages over ergodic
components. The component is measurable from the unmarked
past by backward frequencies of all finite words. The law
of these components can equivalently be obtained by projecting
the marked ergodic components, since the projection is a
factor. In particular almost every such component has the
mean constraint proved in §5.

On each component of entropy rate at most $b\log3$,
the conditional entropy contribution is zero and the
mean score is at most $J$. On the others, with one-block
marginal $\rho$, the sum of the two contributions is
$$
       h-b\log3+\mathbb E_\rho\ell
                    \le H(\rho)-b\log3+\mathbb E_\rho\ell\le P .
$$
Including the removed portion proves the upper bound in (1).
If $\theta=0$ the retained entropy and score are $o(N)$
by the finite alphabet and only the bound $J$ is needed.

Finally when $P>J$, equality forces $\theta=1$ and gives
an iid maximizing block process on almost every component,
since $h=H(\rho)$ and the Gibbs vector is unique. Thus the
unmarked limit must be the iid law $\rho_*$. This also holds
for any subfamily approaching pressure $P$. Restricting to
one sign of a fixed frequency deviation contradicts its
mean in this limit. The subsequence argument proves (2).

[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md
[M]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MAXIMUM.md
