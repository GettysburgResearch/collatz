# One counterexample would force long solid runs in almost every short interval

**PROPOSED.** The observations here are on **ordinary positive integers in their usual order**. Use [Separated](SEPARATED.md), [Threshold](THRESHOLD.md) and their written dependencies for the upper side of the transition. The lower side uses [PR 242, Block][block]. Large simultaneous runs inside each interval additionally use [PR 242, Linear][linear]. No inverse routing to prescribed trits is needed.

## 1. Transition

Let $f$ be a Boolean mark of ordinary mean $p$, invariant under the shortcut map above some fixed bound. For instance it can indicate a first visit to 1 or to 5, or membership in an eventual-meeting component. Partition the integers in $[2^N,2^{N+1})$ into aligned blocks
$$
                  [2^k W,\,2^k(W+1)),\qquad k\le N,
$$
and draw one block uniformly. Equivalently $W$ is uniform on $[2^{N-k},2^{N-k+1})$. For $0<p<1$:

* If $k=o(\sqrt N)$ then the block is monochromatic with probability tending to one. Indeed all its launches have a common state and common odd count at a time before reaching any fixed cutoff, with that probability.
* If $k/\sqrt N\to\infty$, with probability tending to one there are **two solid subintervals**, one of each color, both of length at least $2^{\lfloor c_0 k\rfloor}$ for an absolute $c_0>0$. Within each subinterval all launches have the same state and grade by a single date before reaching any fixed cutoff. They have identical futures from that time. Any fixed finite collection of positive-density invariant labels or first targets can be required in the same block, one subinterval per request.
* For $k/\sqrt N\to a\in(0,\infty)$ the monochromatic probability stays strictly between zero and one, bounded away from the endpoints with constants allowed to depend on $a,p$. The split probability has lower limit at least
$$
                    2p(1-p)\operatorname{erf}(\sqrt\rho\,a),
                         \qquad \rho=1-(\log_2 3)/2.             \tag{1}
$$

In particular for $k=\lceil\sqrt N\log N\rceil$ a **positive limsup** of the proportion of blocks whose every member eventually visits 1 is equivalent to Collatz. No uniform $6N$ deadline on a full block follows from the argument. For a finite one-sided test see §5.

There is an unconditional example of the transition with $0<p<1$. Take visits to 5. The inputs reaching 85 and those reaching 5 are disjoint because $T(85)=128$, $T(5)=8$, and subsequent halvings reach the standard cycle without encountering the other target. Both sets have positive density by [PR 248, Renewal §7][renew]. For visits to 1 that same positivity argument gives $0<p<1$ if **any** positive counterexample exists. Thus the supercritical conclusion in that case would give both kinds of long runs within almost every single block, even if the exceptional component has arbitrarily small fixed positive density.

## 2. Sublinear ternary exponents

Here is the additional two-arm input for $k=o(N)$. With $W$ uniform on the octave at $n=N-k$, let
$$
                X_i=3^{a_i}W+b_i,\qquad
                a_i=o(n),\quad 0\le b_i\le C3^{a_i}.
$$
If $|a_1-a_0|/\sqrt n\to z\in[0,\infty]$, then
$$
          \Pr\{f(X_0)\ne f(X_1)\}
               \longrightarrow 2p(1-p)\operatorname{erf}(\sqrt\rho\,z).
                                                                    \tag{2}
$$
Here $\operatorname{erf}(\infty)=1$. The two marginal means tend to $p$. At infinite separation on this scale we only need pairwise independence.

For finite $z$ with both exponents $O(\sqrt n)$ this is [Order §2](ORDER.md) with the two initial grades instead of one and with the chosen mark in place of component membership. We specify the extension, since $a_i$ can greatly exceed $\sqrt n$ and the translations can be of the same order as $3^{a_i}$.

Use the long-tape comparison of [Reference][ref] as in Threshold §2. The centering for each grade is now its **own** $a_i+t/2$. On a positive-time short interval take the least adjusted grade among all prospective inputs for both arms and a spread $D$ covering both ranges. Then $D=o(n)$ and the base grade still has the form $t/2+o(n)$. The record for the integer part and the fractional part has resolution $2^h3^{D+\lceil\sqrt n\rceil}=2^{h+o(n)}$, where $h$ is the interval length. All the fixed-exponential-slack estimates in Reference §2 apply unchanged: the lower bound for a replaced summand in the Subspace Theorem argument changes by $2^{o(n)}$, the two-order ranges are unchanged, and the smoothing error on the phase grid is still exponentially small. Rounding covers both arms' floor operations. Initial offsets are $2^{o(n)}$, hence are exponentially suppressed at any fixed positive scaled first cut under the marginal fair estimate. Near-order and polynomial-family estimates are used separately in each arm's $O(\sqrt n)$ adjusted range. No simultaneous control over $3^D$ offsets is used. At time zero the first short pieces are read on common low bits, with the inward comparison as in Threshold §2. This proves the same path comparison, including mean localization up to a positive fraction before the arrival date.

On the long tape the difference of adjusted grades, when initially $O(\sqrt n)$, satisfies (6) of [Collisions](COLLISIONS.md) up to a tie, and is then negligible on the scaled axis. For the last assertion the initial relative shift has log size $o(n)$, so the tie displacement has log size $o(n)$ by the fair prefix bounds, and Pair (P) gives joining within $o_{\Pr}(n)$ steps. When the initial difference divided by $\sqrt n$ tends to infinity, tie probability through bounded multiples of $n$ tends to zero by the walk maximal inequality. The clock proof still works with initial difference $o(n)$: its only size bound was $\log(2+|D|+O(n))=O(\log n)$ in the progression sum. Thus unequal departures still occupy asymptotic fraction one half, giving independent Brownian increments by the two-queue argument of Rotation §2. For finite initial scaled separation the limiting positions coalesce as there.

At octave $B=\lfloor\kappa n\rfloor$ use the variable crossing of Rotation §3 now centered at time $(n+\gamma a_i-B)/\rho$ on arm $i$. The $o(n)$ changes in those dates are allowed by path tightness. The crossing grade is centered at $a_i+(n+\gamma a_i-B)/(2\rho)$ and its fluctuation is the centered cut count divided by $\rho$, up to $o_{\Pr}(\sqrt n)$. The common phase is that of $W$ since the initial shifts divided by their slopes are bounded. For finite $z$, equal limiting **adjusted** grades at the common scaled cut give the same crossing bin up to a vanishing edge cost. Indeed the deterministic shift of the crossing centers is $(a_1-a_0)/\rho$, precisely the initial grade difference divided by $\rho$. Use common adjusted bins in this case. For $z=\infty$ use separate bins about the two centers. The anchors in both cases have size $2^{B+O(\sqrt n)}$ and the cell argument is unchanged. Distinct positions have an absolutely continuous limiting law, and the independent interval averaging in [Single §4][single] gives independent marks on this part as $\kappa\downarrow0$. For infinite separation the normal density is in the two **separately centered** coordinates, and the starting points of the angular intervals may be arbitrary. This proves (2).

## 3. A deterministic device for assigning the grades

Fix $0<\delta<1/4$, put $s=\lfloor\delta N\rfloor$ and first assume $k\le s$. Fix one $k$-bit word $r$. The first $k$ steps from $2^k W+r$ have some grade $a$ and give exactly
$$
                         3^a W+T^k r .                            \tag{3}
$$
The offset is in $[0,2\cdot3^a)$ by the affine formula, since the additive intercept is at most $(3/2)^a-1$. The first $k$ steps stay above any fixed cutoff on the given octave for all large $N$. For every $a=0,\ldots,k$ there is such a word by the parity bijection.

We can make (3) hold on an entire subinterval for **every** $a$ in a common integer interval of length at least $k/2$. Take $H=\lfloor c k\rfloor$ with $c>0$ sufficiently small. By [Linear (2)][linear] there is a low-word center $r_0\bmod 2^l$ for $l=\lceil K H\rceil\le k/4$, $K$ an adequate absolute constant, such that every lift merges all offsets $0\le z<2^H$ by date $l$, including grades. We may prescribe $r_0\equiv0\bmod 2^H$ so the interval does not straddle the low-word boundary. Call the common grade $g$. The next $k-l$ steps, from
$$
                    3^g U+T^l r_0,\qquad U=\lfloor X/2^l\rfloor,
$$
can have **any specified parity word** by a unique choice of the remaining $k-l$ low bits of $X$. Indeed the slope is odd and the parity map is bijective. Choose one continuation for each grade. We get disjoint intervals $I_a$ of low words of length $2^H$, for $g\le a\le g+k-l$, with constant offsets $b_a$ independent of $W$. All conclusions also hold without Linear for singleton intervals using just the preceding paragraph.

The main point is that the intervals and offsets can be chosen **before** seeing the high part $W$, and are reused for every $W$. The free high part is identical across all grade tests.

## 4. Proof of the transition

In the supercritical case with $k\le s$, put one test $Z_a=f(3^a W+b_a)$ on each of the intervals just constructed. For any consecutive sublist of grades of length at least $\epsilon k$, fixed $\epsilon>0$,
$$
             \frac1{\#\text{list}}\sum_{a\text{ in list}} Z_a
                          \longrightarrow p\quad\text{in }L^2(W).  \tag{4}
$$
To verify this, discard a fraction $O(\eta/\epsilon)+o(1)$ of ordered pairs with difference less than $\eta k$. Along any remaining sequence take a subsequence with $k/N$ convergent. If positive, [Separated](SEPARATED.md) gives independent labels in the limit by passing to further subsequences for the exponents. If zero, (2) gives vanishing covariance because $\eta k/\sqrt n\to\infty$. Single means converge by the same arguments. Thus the estimates are uniform over the remaining pairs by compactness. Let $\eta$ decrease. This proves (4). A finite list of positive-density requests can use disjoint sublists. Each chosen hit or miss holds for the full corresponding interval by (3) and the fact that the mark is invariant until time $k$.

For $k>s$ partition into blocks of width $2^s$ and apply the conclusion to a uniform such subblock. Failure of the larger block to contain the requested intervals implies failure on every subblock. This gives the result also for $k$ near $N$, reducing the absolute $c_0$ if necessary. Even if a larger block is selected with certainty the argument applies. Here $\delta$ may for instance be fixed at $1/16$.

For $k=o(\sqrt N)$ apply [Block (3)][block] to the aligned block, viewed as an affine family centered at $2^k W$ with the first $k$ bits prescribed zero. By date $\lfloor N/2\rfloor$ the error is $O((1+k)/\sqrt N)$ and all launches are still above the cutoff. For $k/\sqrt N\to a>0$ use the two individual low words $0,2^k-1$ in (3) to get the lower bound (1) for splitting. For positive probability of monochromaticity use [Linear (2)][linear] at $H=k$ and date $\lfloor N/2\rfloor$ with the same prescribed zeros. The lower bound is a positive constant for each fixed $a$ since $H^2/N$ tends to $a^2$. This proves all assertions of §1.

## 5. A finite test and one-sided order

If the full conjecture holds, all **eventual** labels for visits to 1 equal one. For the finite experiment in this section take $k=\lfloor N/64\rfloor$, $M=6N$, and use the singleton version of (3), one word for every grade. Let $A_N$ be the proportion of the $k+1$ specified starts, sharing the random high word, that reach 1 through date $M$. Then
$$
                              A_N\to p\quad\text{in } L^2 .        \tag{5}
$$
Indeed [Separated §1][sep] gives the first-visit deadline uniformly, since $k+(N-k+\gamma k)/\rho<5.1N$ for large $N$ and the clock errors are $O_{\Pr}(\sqrt N)$. Apply (4). In particular a positive limsup probability that **all of this list** succeed by the deadline implies the conjecture, though the converse for this growing list is not shown. For an equivalence, $\limsup\Pr(A_N>1-\epsilon)>0$ for every fixed $\epsilon>0$ is necessary and sufficient.

[block]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/BLOCK.md
[linear]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md
[sep]: SEPARATED.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md
[single]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/SINGLE.md

For a completely explicit choice use
$$
           x_a=2^k(W+1)-2^{k-a},\qquad 0\le a\le k .
$$
The first $k-a$ departures are even and the next $a$ are odd, so $T^k x_a=3^a(W+1)-1$. Put $q_a=Q_{6N}(x_a)$ and test a **large reversal** in this list by the proportion
$$
       D_N={1\over {k+1\choose 2}}\sum_{a<b}
                 1_{\{q_a-q_b>N/25,\ q_b<3N+N/40\}} .
$$
Then
$$
                           D_N\to p(1-p)\quad\text{in } L^2.       \tag{6}
$$
In particular the vanishing of the lower limit of the expected proportion of large reversals, **even dropping the second inequality**, is equivalent to Collatz. There is no visit test in this last criterion.

Here are the details. Uniformly over the prescribed low words, apart from a fraction tending to zero in expectation over $W$, successes have $q_a=3N+a-k/2+o_{\Pr}(N)$ and failures have
$$
                   q_a\ \ge\ 3N+a-k/2+0.065N .
$$
Indeed by Separated a fixed finite set has been reached before $5.1N$ with as high a probability as desired, and the grade at that time is half the elapsed post-prefix time plus $a+O_{\Pr}(\sqrt N)$. For a successful member of that fixed set the remaining centered count is bounded. For a failing member it is at least $(1/\log_2(10/3)-1/2)\,0.9N-O(1)>0.065N$ for large $N$, by the proof of [Order (3)](ORDER.md). Send the finite-set error to zero. These bounds show the two-inequality test agrees with failure followed by success up to a negligible fraction of ordered pairs. In any fixed partition of the list into equal consecutive parts the proportions of successes converge in probability to $p$ in each part, by (4). Sum over pairs of different parts and then let the number of parts grow. This proves (6) by boundedness. If $p=1$ the first inequality alone has vanishing frequency by the same successful-grade estimate. If $p<1$ it occurs with positive limiting lower frequency by (6). All these conclusions work also on the selected list of solid intervals in §3. In that case whenever the test holds, it holds for **every pair of points** in the two selected intervals, since the prefix counts and states are fixed.

The proof does not settle (6) with zero right-hand side. Although sorted by their initial grades, the explicit starts need not stay ordered in later grade. The fact that they share their high word does not preserve the order after one of them has settled into a bounded cycle.
